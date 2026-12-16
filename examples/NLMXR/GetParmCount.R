library(nlmixr2)
setwd("C:/pyDarwin/examples/NLMXR/user/closed_form/EX_1_2Cmt_Res/run/0/1")
dataFile = "C:/pyDarwin/examples/nlmxr/user/closed_form/EX_1_2Cmt_Res/data.csv"
estOptions <- "focei"

model <- function() {
  ini({
    ## You may label each parameter with a comment
    tka <- fix(log(1.1)) # Log Ka
    tcl <- log(0.5) # Log Cl
    ## This works with interactive models
    ## You may also label the preceding line with label("label text")
    tv <- 3.45; label("log V")
	
	proprr.sd <- fix(0.1)
    ## the label("Label name") works with all models
    eta.ta ~ fix(0.6)
    eta.cl + eta.v ~ c(0.3,0.1,0.3)
#    eta.v ~ 0.1
  })
  model({
    ka <- exp(tka + eta.ta)
    cl <- exp(tcl + eta.cl)
    v <- exp(tv + eta.v)
	
    linCmt() ~ prop(proprr.sd) 
  })
}
  

data <- read.csv(dataFile) # data file to be defined by user in template or tokens.json
# as dataFile = path_to_data (literal)
fit <- nlmixr2(model, data, est = estOptions) # model MUST be alled model
ui <- nlmixr(model)
nsigma <- nrow(ui$iniDf |> filter(!is.na(err) & !fix))
nomega <- nrow(ui$iniDf |> filter(!is.na(neta1) & !fix))
ntheta <- nrow(ui$iniDf |> filter(is.na(neta1) & is.na(err) & !fix))
