library(nlmixr2) 
#dataFile  <- "c:/pydarwin/examples/nlmxr/user/1_2Cmt_Inits/data.csv"
dataFile = "C:/pyDarwin2/examples/nlmxr/user/closed_form/EX_1_2Cmt_Covs/data.csv"
estOptions <- "focei"

model <- function() {
  ini({
    ## You may label each parameter with a comment
    tka <- log(1.1) # Log Ka
    tcl <- log(0.5) # Log Cl
    ## This works with interactive models
    ## You may also label the preceding line with label("label text")
    tv <- 3.45; label("log V")
	tq  <- log(2)     # Log intercompartmental clearance 
       tvp <- log(40)    # Log peripheral volume
	dWTdV <- 0.5
	dWTdCl <- 0.5
    ## the label("Label name") works with all models
    eta.ka ~ 0.6
    eta.cl ~ 0.3
    eta.v ~ 0.1
    prop.sd <- 0.1
  })
  model({
    ka <- exp(tka + dWTdV * (WT/70)  + eta.ka)
    cl <- exp(tcl + dWTdCl * (WT/70)  + eta.cl)
    v <- exp(tv + eta.v)
	q  <- exp(tq) 
 vp <- exp(tvp)
    linCmt() ~ prop(prop.sd)
  })
}
 
data <- read.csv(dataFile) # data file to be defined by user in template or tokens.json
# as dataFile = path_to_data (literal)
fit <- nlmixr2(model, data, est = estOptions) # model MUST be alled model
library(jsonlite)
library(stringr)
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
# Phenotype: ([('V~WT', 1), ('CL~WT', 1), ('CMT', 1)])
# Genotype: [1, 1, 1]
# Num non-influential tokens: 0
