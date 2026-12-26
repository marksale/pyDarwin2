library(nlmixr2)
estOptions ="saem"
# 1. Define the model
model <- function() {
  ini({
    # Fixed effects (population typical values on log scale)
    tka <- 0.45    # Log absorption rate constant (Ka)
    tcl <- 1.00    # Log clearance (Cl)
    tv  <- 3.45    # Log volume of distribution (V)
    
    # Random effects (between-subject variability variances)
    eta.ka ~ 0.6
    eta.cl ~ 0.3
    eta.v  ~ 0.1
    
    # Residual error
    add.sd <- 0.7
  })
  
  model({
    # Individual parameter definitions (must be mu-referenced for SAEM)
    ka <- exp(tka + eta.ka)
    cl <- exp(tcl + eta.cl)
    v  <- exp(tv + eta.v)
    
    # ODE system
    d/dt(depot)  <- -ka * depot
    d/dt(center) <- ka * depot - (cl / v) * center
    
    # Concentration and error model
    cp <- center / v
    cp ~ add(add.sd)
  })
}
 
fit <- nlmixr2(
  object  = model,
  data    = theo_sd,
  est     = estOptions,
  control = saemControl(
    seed  = 99,     # Ensures reproducibility for stochastic MCMC steps
    nBurn = 250,    # Burn-in iterations (exploratory phase)
    nEm   = 350,    # EM iterations (convergence phase)
    print = 50      # Print progress every 50 iterations
  )
)



if(estOptions == "saem"){
  fit <- nlmixr2(object  = fit, data  = data,  est     = "agq",   control = impControl(nIter = 0) ) # Evaluates IS likelihood at SAEM estimates)
}


ui <- nlmixr(model)
nsigma <- nrow(ui$iniDf |> filter(!is.na(err) & !fix))
nomega <- nrow(ui$iniDf |> filter(!is.na(neta1) & !fix))
ntheta <- nrow(ui$iniDf |> filter(is.na(neta1) & is.na(err) & !fix))

corr <- fit$cor
diag(corr) <- 0
corr <- abs(corr)
condNum <- fit$conditionNumberCor
messages <- fit$runInfo 
messages <- str_remove_all(messages, fixed('"'))
json <- list(GOF = fit$objDf,
             ntheta = ntheta,
             nomega = nomega,
             nsigma = nsigma,
             maxCorr = max(corr),
             condNum = condNum,
             messages = messages)
clean_path <- normalizePath(getwd(), winslash = "/", mustWork = FALSE)
path <- unlist(strsplit(clean_path, "/"))
outFileName <- paste0("NLMXR_",paste0( tail(path,2),collapse = "_"),".JSON")
EnvFileName <- paste0("NLMXR_",paste0( tail(path,2),collapse = "_"),".Rdata")
Out <- jsonlite::toJSON(json)
writeLines(Out, con = outFileName)
save.image(file = EnvFileName)




fitagq_objf <- nlmixr2(
  object  = fit_saem,
  data    = theo_sd,
  est     = "agq",
  control = impControl(nIter = 0) # Evaluates IS likelihood at SAEM estimates
)

# View the importance-sampling OBJF, AIC, and BIC
fit_imp_objf$objf
AIC(fit_imp_objf)

