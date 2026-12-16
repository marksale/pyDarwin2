count_sigma_params <- function(mod) {
  err_fns <- c(
    "add", "prop", "pow", "lnorm",
    "logitNorm", "probitNorm", "dnorm", "dt", "pois", "binom"
  )

  find_block <- function(expr, block_name) {
    if (!is.call(expr)) return(NULL)
    if (identical(expr[[1]], as.name(block_name))) return(expr)
    for (i in seq_along(expr)) {
      hit <- find_block(expr[[i]], block_name)
      if (!is.null(hit)) return(hit)
    }
    NULL
  }

  get_stmts <- function(block_call) {
    if (is.null(block_call) || length(block_call) < 2) return(list())
    blk <- block_call[[2]]
    if (is.call(blk) && identical(blk[[1]], as.name("{"))) {
      as.list(blk)[-1]
    } else {
      list(blk)
    }
  }

  has_err_fn <- function(expr) {
    if (!is.call(expr)) return(FALSE)
    if (as.character(expr[[1]]) %in% err_fns) return(TRUE)
    any(vapply(as.list(expr)[-1], has_err_fn, logical(1)))
  }

  has_fix <- function(expr) {
    if (!is.call(expr)) return(FALSE)
    if (identical(expr[[1]], as.name("fix"))) return(TRUE)
    any(vapply(as.list(expr)[-1], has_fix, logical(1)))
  }

  extract_symbols <- function(expr) {
    if (is.name(expr)) return(as.character(expr))
    if (!is.call(expr)) return(character(0))
    if (identical(expr[[1]], as.name("fix"))) return(character(0))
    unlist(lapply(as.list(expr)[-1], extract_symbols), use.names = FALSE)
  }

  ini_call <- find_block(body(mod), "ini")
  if (is.null(ini_call)) {
    stop("No ini({...}) block found in `mod`.")
  }
  model_call <- find_block(body(mod), "model")

  ini_stmts <- get_stmts(ini_call)
  all_stmts <- c(ini_stmts, get_stmts(model_call))

  tilde_calls <- Filter(
    function(x) is.call(x) && identical(x[[1]], as.name("~")),
    all_stmts
  )
  sigma_calls <- Filter(function(x) has_err_fn(x[[3]]), tilde_calls)

  rhs_syms <- unique(unlist(
    lapply(sigma_calls, function(x) extract_symbols(x[[3]])),
    use.names = FALSE
  ))

  assign_calls <- Filter(
    function(x) {
      is.call(x) &&
        as.character(x[[1]]) %in% c("<-", "=") &&
        is.name(x[[2]])
    },
    ini_stmts
  )

  defined_params <- vapply(
    assign_calls,
    function(x) as.character(x[[2]]),
    character(1)
  )

  fixed_params <- vapply(
    Filter(function(x) has_fix(x[[3]]), assign_calls),
    function(x) as.character(x[[2]]),
    character(1)
  )

  sigma_params <- setdiff(intersect(rhs_syms, defined_params), fixed_params)

  list(
    count = length(sigma_params),
    params = sigma_params,
    excluded_fixed = intersect(defined_params, fixed_params),
    lines = vapply(sigma_calls, deparse1, character(1))
  )
}

# Example: error specs in model({...}), one fixed sigma excluded
mod <- function() {
  ini({
    tka <- 0.45
    tcl <- log(c(0, 2.7, 100))
    eta.cl ~ 0.1
    add.sd <- fix(0.2)
    prop.sd <- 0.1
    cp ~ add(add.sd) + prop(prop.sd)
  })
  model({
    ka <- exp(tka)
    cl <- exp(tcl + eta.cl)
    cp <- linCmt() 
  })
}

res <- count_sigma_params(mod)
res$count
#> [1] 1
res$params
