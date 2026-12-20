library(nlmixr2) 
dataFile  <- "{data_dir}/data.csv"
estOptions <- "focei"

model <- function() {
  ini({
    ## You may label each parameter with a comment
    tka <- log({Ka_Init[1]}) # Log Ka
    tcl <- log({Cl_Init[1]}) # Log Cl
    {CMT[1]}
    ## This works with interactive models
    ## You may also label the preceding line with label("label text")
    tv <- 3.45; label("log V")
    ## the label("Label name") works with all models
    eta.ka ~ 0.6
    eta.cl ~ 0.3
    eta.v ~ 0.1
    add.sd <- 1
    prop.sd <- 0.1
  })
  model({
    ka <- exp(tka + eta.ka)
    cl <- exp(tcl + eta.cl)
    v <- exp(tv + eta.v)
    {CMT[2]}
    linCmt() ~ prop(prop.sd)  + add(add.sd) 
  })
}
data <-   read.csv(dataFile)
fit <- nlmixr(model, data,estOptions)
