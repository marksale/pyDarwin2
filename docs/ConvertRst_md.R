setwd("c:/pydarwin/docs")
output_dir <- "c:/pydarwin/docs/mddocs"
input_files <- list.files(".",'\\.rst$')


rst_to_md <- function(input_files,
                      output_dir = NULL,
                      titles = NULL) {
  
  # Check Pandoc
  pandoc <- rmarkdown::pandoc_exec()
  
  # Check input files
  missing <- input_files[!file.exists(input_files)]
  
  if (length(missing) > 0) {
    warning("Files not found: ",
            paste(missing, collapse = ", "))
  }
  
  input_files <- input_files[file.exists(input_files)]
  
  if (length(input_files) == 0) {
    stop("No valid input files.")
  }
  
  # Output directory
  if (is.null(output_dir)) {
    output_dir <- dirname(input_files[1])
  }
  
  if (!dir.exists(output_dir)) {
    dir.create(output_dir, recursive = TRUE)
  }
  
  # Convert each file
  output_files <- character()
  i = 1
  for (i in seq_along(input_files)) {
    
    input_file <- input_files[i]
    
    # Output filename
    output_file <- file.path(
      output_dir,
      sub("\\.rst$", ".md",
          basename(input_file),
          ignore.case = TRUE)
    )
    
    # Generate title
    if (is.null(titles) || length(titles) < i ||
        is.na(titles[i]) || titles[i] == "") {
      
      title <- tools::file_path_sans_ext(
        basename(input_file)
      )
      
      title <- gsub("[-_]", " ", title)
      
    } else {
      title <- titles[i]
    }
    
    # Convert RST to GitHub Flavored Markdown
    status <- system2(
      pandoc,
      args = c(
        "--from=rst",
        "--to=gfm",
        "--wrap=none",
        shQuote(input_file),
        "-o",
        shQuote(output_file)
      )
    )
    
    if (status != 0) {
      warning("Conversion failed: ", input_file)
      next
    }
    
    # Read converted Markdown
    md <- readLines(output_file, warn = FALSE)
    
    # YAML header
    yaml <- c(
      "---",
      paste0("title: ", encodeString(title, quote = '"')),
      "---",
      ""
    )
    
    # Add visible title and content
    writeLines(
      c(yaml, paste0("# ", title), "", md),
      output_file,
      useBytes = TRUE
    )
    
    output_files <- c(output_files, output_file)
    w
    
    message("Created: ", output_file)
  }
  
  invisible(output_files)
}
