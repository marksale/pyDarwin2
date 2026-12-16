library(nlmixr2)
library(PKNCA)
library(dplyr)
tryCatch({
  
file <- list.files('.', pattern = "\\.Rdata$")
load(file)
suppressMessages(sims <- simulate(fit, nsim = 100, seed = 1234))
Obs <- fit |> filter(TIME < 24) |> 
  dplyr::select(ID, DV)  |> 
  group_by(ID) |> 
  summarise(Cmax = max(DV)) |> 
  summarise(MeanCmax = mean(Cmax)) 
suppressMessages(sims <- sims|> filter(time < 24) |> 
  dplyr::select(sim.id, id, ipredSim)  |> 
  group_by(sim.id, id) |>  
  summarise(Cmax = max(ipredSim)) |>  
  summarise(MeanCmax = mean(Cmax))  |> 
  summarise(MeanCmax = mean(MeanCmax)))
Penalty <- as.numeric(abs(Obs-sims)/Obs * 20 )
message <- paste0("Obs Cmax = ", round(Obs,3),", Sim Cmax = ", round(sims, 3))
},
error = function(e){
  Penalty = 9999
  message = "Error in R code"
})
c(Penalty, message)
