# function for extracting performance metrics from the simulations
# sim = model simulation output
# max_yr = end of time interval over which to calculate the metrics
# annual costs = whether or not to also return vector with total costs each year from year 2 to max_yr
metrics_dt_fun <- function(sim, max_yr, annual_costs = F){

  if(max_yr == 1){
    yr_seq <- 1
  } else{
    yr_seq <- c(2:max_yr)
  }

      r_inf <- 0.056 # inflation rate

      # fixed costs
      c_RS <- 84.6*rest_pars$orchard_size/30 + 1200 # reef stars (cost of reef stars plus cost of boat rental for installation); no inflation because assume this is only an initial cost

      # fixed costs that are per year (need to account for inflation)
      # c_perm <- 400*length(2:max_yr)
      c_perm <- sum(400*(1 + r_inf)^(yr_seq)) # permits for collecting babies (400 per year)
      c_boat <- sum(1200*4*(1 + r_inf)^(yr_seq)) # boat maintenance (1200 every 3 months/4x per year)
      c_log <- sum(500*12*(1 + r_inf)^(yr_seq)) # logistics/personnel (500 per month/12x per year)

      c_fixed <- c_RS + c_perm + c_boat + c_log

    # make the holding data frame
      L1 <- 1
    dt_i <- data.frame(
  reef_cover_mean = rep(NA, L1), # m2 of coral cover on reef (mean over years 1 to max_yr)
  reef_function_mean = rep(NA, L1), # avg area covered by large/reproductive (size classes 3-5) corals on reef
  reef_tiles_out_tot = rep(NA, L1), # total number of tiles outplanted to reef
  reef_area_out_tot = rep(NA, L1), # total area of reef over which tiles were outplanted
  reef_recruits_out_tot = rep(NA, L1), # total recruits outplanted to reef
  reef_ROI_mean = rep(NA, L1), # average coral cover on reef per dollar spent, averaged over max_yr years
  reefI_ROI_mean = rep(NA, L1), # average number of corals on reef per dollar spent, averaged over max_yr years
  tot_ROI_mean = rep(NA, L1), # average total ROI (total area covered by corals on reef and orchard per dollar spent)
  totI_ROI_mean = rep(NA, L1), # average total ROI in terms of individuals (total number of corals on reef and orchard per dollar spent)
  orch_function_mean = rep(NA, L1), # avg area covered by large/reproductive (size classes 3-5) corals in orchard
 tot_costs = rep(NA, L1), # total amount spent over length of simulation
 c_fixed = rep(NA, L1), # fixed costs
 c_subs = rep(NA, L1), # costs of substrates
 c_out = rep(NA, L1), # outplanting costs
 c_maint = rep(NA, L1), # orchard maintenance costs
 c_lab = rep(NA, L1), # lab costs
 c_spawn = rep(NA, L1), # costs of collecting spawn
 c_trans = rep(NA, L1) # costs of transplanting corals
)

  j <- 1

      sim_ij <- sim

      # reef cover
      reef_cover_ij <- model_summ(model_sim = sim_ij, location = "reef", metric = "area_m2", n_reef = length(reef_treatments), n_orchard = length(orchard_treatments), n_lab = length(lab_treatments))

      # reef individuals
      reef_ind_ij <- model_summ(model_sim = sim_ij, location = "reef", metric = "ind", n_reef = length(reef_treatments), n_orchard = length(orchard_treatments), n_lab = length(lab_treatments))

      # reef function
      reef_fun_ij <- model_summ(model_sim = sim_ij, location = "reef", metric = "area_m2", n_reef = length(reef_treatments), n_orchard = length(orchard_treatments), n_lab = length(lab_treatments), size_classes = c(3, 4, 5))

      # orchard rep
#orch_rep_ij <- model_summ(model_sim = sim_ij, location = "orchard", metric = "production", n_reef = length(reef_treatments), n_orchard = length(orchard_treatments), n_lab = length(lab_treatments))

      # orchard cover
    orch_cover_ij <- model_summ(model_sim = sim_ij, location = "orchard", metric = "area_m2", n_reef = length(reef_treatments), n_orchard = length(orchard_treatments), n_lab = length(lab_treatments))

    # orchard individuals
    orch_ind_ij <- model_summ(model_sim = sim_ij, location = "orchard", metric = "ind", n_reef = length(reef_treatments), n_orchard = length(orchard_treatments), n_lab = length(lab_treatments))

      # orchard function
orch_fun_ij <- model_summ(model_sim = sim_ij, location = "orchard", metric = "area_m2", n_reef = length(reef_treatments), n_orchard = length(orchard_treatments), n_lab = length(lab_treatments), size_classes = c(3, 4, 5))

      dt_i$reef_cover_mean[j] <- mean(reef_cover_ij[yr_seq], na.rm = T)
      dt_i$reef_function_mean[j] <- mean(reef_fun_ij[yr_seq], na.rm = T)
      dt_i$reef_tiles_out_tot[j] <- sum(sim_ij$reef_tiles_out[yr_seq], na.rm = T)
      dt_i$reef_area_out_tot[j] <- dt_i$reef_tiles_out_tot[j]*5
      dt_i$reef_recruits_out_tot[j] <- sum(sim_ij$reef_out[[1]][[2]][yr_seq], na.rm = T)
      dt_i$orch_function_mean[j] <- mean(orch_fun_ij[yr_seq], na.rm = T)

       # variable costs
      # substrate costs
      c_subs_yr <- (sim_ij$reef_tiles_out[yr_seq] + sim_ij$orchard_tiles_out[yr_seq]) *(0.5*1 + 0.5*7)*(1 + r_inf)^(yr_seq) # substrate costs each year
      c_subs <- sum((sim_ij$reef_tiles_out[yr_seq] + sim_ij$orchard_tiles_out[yr_seq]) *(0.5*1 + 0.5*7)*(1 + r_inf)^(yr_seq)) # total substrate costs over time interval

    # outplanting and orchard maintenance costs
      c_reef <- rep(NA, length(yr_seq)) # reef
      c_orch <- rep(NA, length(yr_seq)) # orchard
      c_maint <- rep(NA, length(yr_seq)) # orchard maintenance

      # transplanting costs (ESTIMATED)
      c_trans <- rep(NA, length(yr_seq)) # transplanting from orchard to reef

      for(ii in yr_seq){
        #print(ii)

 # outplanting costs (assuming you can outplant ~1,250 substrates per day to the reef and 800 per day to the orchard)
        c_reef[ii-1] <- 300*ceiling(sim_ij$reef_tiles_out[ii]/1250) + 200*sim_ij$reef_tiles_out[ii]/1250 + 380/2000*sim_ij$reef_tiles_out[ii]

        c_reef[ii-1] <- c_reef[ii-1]*(1 + r_inf)^(ii)

       c_orch[ii-1] <- 300*ceiling(sim_ij$orchard_tiles_out[ii]/800) + 200*sim_ij$orchard_tiles_out[ii]/800 + 250/2000 * sim_ij$orchard_tiles_out[ii]

       c_orch[ii-1] <- c_orch[ii-1]*(1 + r_inf)^(ii)

        # currently occupied reef stars in the orchard:
        RS_ii <- rep(NA, length(orchard_treatments))
        for(kk in 1:length(orchard_treatments)){ # in case there's more than one orchard
          RS_ii[kk] <- sim_ij$orchard_tiles[[kk]][ii]/30 # 30 tiles per reef star
        }

        RS_ii <- sum(RS_ii) # filled reef stars in orchard this year

        c_maint[ii-1] <- ifelse(RS_ii == 0, 0, (1.5*530-530)/(2*123-123)*RS_ii + 265)
        c_maint[ii-1] <- c_maint[ii-1]*2*(1 + r_inf)^(ii) # assume maintenance is performed 2x per year, also add inflation

        # transplanting costs (ESTIMATED: assume you can collect 1000 corals from the orchard per day and outplant that many to the reef in one more day)
        # trans_colonies_tot
        c_trans[ii-1] <- (300*ceiling(sim_ij$trans_colonies_tot[ii]/1000) + 200*sim_ij$trans_colonies_tot[ii]/1000)*2 # boat costs + diver costs, x2 for collecting from orchard and then outplanting on reef

      } # end of loop over 2:max_yr

      c_out_yr <- c_reef + c_orch
      c_maint_yr <- c_maint
      c_trans_yr <-  c_trans

      c_out <- sum(c_reef) + sum(c_orch)
      c_maint <- sum(c_maint)
      c_trans <-  sum(c_trans)

      # lab costs
     # c_lab <- (432*7 + 200*7)*length(2:max_yr) # assume all tiles are only kept in the lab for two weeks

      if(rest_pars$lab_retain_max[1] == 0){ # if all tiles are only kept in the lab for two weeks
      c_lab <- sum((432*7 + 200*7)*(1 + r_inf)^(yr_seq))
      c_lab_yr <- (432*7 + 200*7)*(1 + r_inf)^(yr_seq)

      } else{
      c_lab2w <- (432*7 + 200*7)*(1 + r_inf)^(yr_seq) # cost of initial two weeks for all substrates
      c_lab1yr <- (200*(12*30 - 14))*(1 + r_inf)^(yr_seq)# cost of keeping substrates for 12 months in the lab (subtract the first 2 weeks = 14 days from length of time in lab)
      c_lab <- sum(c_lab2w) + sum(c_lab1yr)
      c_lab_yr <- c_lab2w + c_lab1yr

      }

      # spawning costs
      c_spawn <- rep(NA, length(yr_seq))
      for(ii in yr_seq){
        c_spawn[ii-1] <- ifelse(sim_ij$reef_babies_used[ii] > 0, 6500, 0) + ifelse(sim_ij$orchard_babies_used[ii] > 0, 3250, 0)
        c_spawn[ii-1] <- c_spawn[ii-1]*(1 + r_inf)^(ii)

      }

      c_spawn_yr <- c_spawn
      c_spawn <- sum(c_spawn)

      # total costs over length of specified time interval
     tot_costs <- c_fixed + c_subs + c_out + c_maint + c_lab + c_spawn + c_trans
     # total costs each year:
     tot_costs_yr <- rep(c_fixed, length(yr_seq)) + c_subs_yr + c_out_yr + c_maint_yr + c_lab_yr + c_spawn_yr + c_trans_yr

     dt_i$c_fixed[j] <- c_fixed
     dt_i$c_subs[j] <- c_subs
     dt_i$c_out[j] <- c_out
     dt_i$c_maint[j] <- c_maint
     dt_i$c_lab[j] <- c_lab
     dt_i$c_spawn[j] <- c_spawn
     dt_i$c_trans[j] <- c_trans
     dt_i$tot_costs[j] <- tot_costs

     dt_i$reef_ROI_mean[j] <- mean(reef_cover_ij[yr_seq]/tot_costs_yr)

      # invert ROI
     # dt_i$reef_ROI_mean[j] <- mean(tot_costs_yr/reef_cover_ij[yr_seq])

     dt_i$tot_ROI_mean[j] <- mean((reef_cover_ij[yr_seq] + orch_cover_ij[yr_seq])/tot_costs_yr)

     # dt_i$tot_ROI_mean[j] <- mean(tot_costs_yr/(reef_cover_ij[yr_seq] + orch_cover_ij[yr_seq]))

     dt_i$reefI_ROI_mean[j] <- mean(reef_ind_ij[yr_seq]/tot_costs_yr)

     # dt_i$reefI_ROI_mean[j] <- mean(tot_costs_yr/reef_ind_ij[yr_seq])

      dt_i$totI_ROI_mean[j] <- mean((reef_ind_ij[yr_seq] + orch_ind_ij[yr_seq])/tot_costs_yr)

     # dt_i$totI_ROI_mean[j] <- mean(tot_costs_yr/(reef_ind_ij[yr_seq] + orch_ind_ij[yr_seq]))

  if(annual_costs == F){
    return(dt_i) # return the data frame
  } else{
    return(list(dt_i = dt_i, tot_costs_yr = tot_costs_yr))
  }

}

# function that returns mean and error bars for coral cover and orchard function at each time point across demographic parameters
# sim_list = full list of simulations across demographic parameters, orchard outplanting proportions, and an optional second parameter
ts_fun <- function(sim_list, n_pars, max_yr, prop_choice, par2_choice = 1){

  # holding matrix for total coral cover at each timepoint (row) and parameter combination (columns)
  reef_cover <- matrix(NA, nrow = max_yr, ncol = n_pars)

  # repeat for orchard function
  orch_fun <- matrix(NA, nrow = max_yr, ncol = n_pars)

  for(i in 1:n_pars){

    sim_i <- sim_list[[i]][[par2_choice]][[prop_choice]]

    reef_cover[,i] <- model_summ(model_sim = sim_i, location = "reef", metric = "area_m2", n_reef = length(reef_treatments), n_orchard = length(orchard_treatments), n_lab = length(lab_treatments))[1:max_yr]

    orch_fun[,i] <- model_summ(model_sim = sim_i, location = "orchard", metric = "area_m2", n_reef = length(reef_treatments), n_orchard = length(orchard_treatments), n_lab = length(lab_treatments), size_classes = c(3, 4, 5))

  }

  # now calculate the mean, 95%, and 5% quantiles, and standard deviations  across parameter values at each time point
  reef_cover_mn <- apply(reef_cover, 1, function(x) mean(x, na.rm = T))
  reef_cover_low <- apply(reef_cover, 1, function(x) quantile(x, 0.05, na.rm = T))
  reef_cover_up <- apply(reef_cover, 1, function(x) quantile(x, 0.95, na.rm = T))

  reef_cover_sd <- apply(reef_cover, 1, function(x) sd(x, na.rm = T))

  orch_fun_mn <- apply(orch_fun, 1, function(x) mean(x, na.rm = T))
  orch_fun_low <- apply(orch_fun, 1, function(x) quantile(x, 0.05, na.rm = T))
  orch_fun_up <- apply(orch_fun, 1, function(x) quantile(x, 0.95, na.rm = T))
  orch_fun_sd <- apply(orch_fun, 1, function(x) sd(x, na.rm = T))

  # return mean, 75% quantile, 25% quantile, and full matrixes for each metric

  return(list(reef_cover_mn = reef_cover_mn, reef_cover_low = reef_cover_low, reef_cover_up = reef_cover_up, reef_cover_sd = reef_cover_sd, orch_fun_mn = orch_fun_mn, orch_fun_low = orch_fun_low, orch_fun_up = orch_fun_up, orch_fun_sd = orch_fun_sd, reef_cover_all = reef_cover, orch_fun_all = orch_fun))

}

# wrapper function for combining data frames from multiple parameter sets
# sim_list = list with model simulation output for multiple parameters
# max_yr = end of time interval over which to calculate the metrics
# n_pars = number of demographic parameter sets used in sim_list
# prop_set = vector with proportions of substrates to outplant to orchard
# par_set2 = values of the second parameter to iterate over
# par2_name = name of the second parameter iterated over in sim_list
full_dt_fun <- function(sim_list, max_yr, n_pars, prop_set, par_set2, par2_name, annual_costs = F){

  costs_list <- list()

  for(i in 1:n_pars){

    costs_list_i <- list()

  for(j in 1:length(par_set2)){

    costs_list_j <- list()

    for(k in 1:length(prop_set)){

      if(n_pars == 1){
        sim_ijk <- sim_list[[j]][[k]]
      } else{
        sim_ijk <- sim_list[[i]][[j]][[k]]
      }

      if(annual_costs == F){
        dt_ijk <- metrics_dt_fun(sim_ijk, max_yr, annual_costs)

      } else{

        metrics_ijk <- metrics_dt_fun(sim_ijk, max_yr, annual_costs)

        dt_ijk <- metrics_ijk$dt_i

        costs_list_j[[k]] <- metrics_ijk$tot_costs_yr

      }

      dt_ijk$par_rep <- i
      dt_ijk$prop_out <- prop_set[k]
      dt_ijk$par2 <- par_set2[j]

      if(k == 1){
        dt_k <- dt_ijk
      } else{
        dt_k <- rbind(dt_k, dt_ijk)
      }
    }

    costs_list_i[[j]] <- costs_list_j

    if(j == 1){
      dt_j <- dt_k
    } else{
      dt_j <- rbind(dt_j, dt_k)
    }

  }

  if(i == 1){
    dt_i <- dt_j
  } else{
    dt_i <- rbind(dt_i, dt_j)
  }

    costs_list[[i]] <- costs_list_i
  }

  dt_i$par_name2 <- par2_name

  if(annual_costs == F){
    return(dt_i)
  } else{
    return(list(dt_i = dt_i, costs_list = costs_list))
  }

}
