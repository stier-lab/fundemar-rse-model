# function for running orchard expansion simulations with different restoration parameter values
# growth_set = vector with growth of babies kept in lab or in orchard (proportion that transition from size class 1 to 2 after one year)
# surv_set = vector with survival rates in lab/after transplanting to reef
# out_par_type = either "lab_growth" (growing out babies in lab for a year) or "orch_trans" (transplanting corals from the orchard to the reef)
# dem_pars = set of demographic parameters to use
# par_set2 = values of the second parameter to iterate over
# par2_name = name of the second parameter to iterate over (NOTE: function currently only allows for parameters that are in rest_pars list or "lambda_R", "frag_pars.o", fec_pars.o, "surv_pars.o_1", and "surv_pars.r_1")
# dist = whether or not there is a disturbance regime (T or F)
lab_trans_fun1 <- function(dem_pars, growth_set, surv_set, out_par_type, par_set2 = NULL, par2_name = "none", dist = F, dist_yrs = NULL, dist_pars_list = NULL){

  out_list <- list()

# outer loop = demographic parameter values
# inner loop = proportion to outplant to the reef

L_outer <- ifelse(par2_name == "none", 1, length(par_set2))

for(i in 1:L_outer){ # for each parameter set

  # set up the parameters

  surv_pars.r <- dem_pars$surv_pars.r
  surv_pars.rc <- dem_pars$surv_pars.rc
  growth_pars.r <- dem_pars$growth_pars.r
  shrink_pars.r <- dem_pars$shrink_pars.r
  frag_pars.r <- dem_pars$frag_pars.r
  surv_pars.o <- dem_pars$surv_pars.o
  growth_pars.o <- dem_pars$growth_pars.o
  shrink_pars.o <- dem_pars$shrink_pars.o
  frag_pars.o <- dem_pars$frag_pars.o

 if(par2_name == "frag_pars.o"){
frag_pars.o[[1]][[1]][[4]] <- frag_pars.r[[1]][[1]][[4]]*par_set2[i]

frag_pars.o[[1]][[1]][[5]] <- frag_pars.r[[1]][[1]][[5]]*par_set2[i]

 }

  if(par2_name == "surv_pars.o_1"){
surv_pars.o[[1]][[1]][1] <- surv_pars.r[[1]][[1]][1]*par_set2[i]

  }

  if(par2_name == "surv_pars.r_1"){
#surv_pars.r[[1]][[1]][1] <- surv_pars.r[[1]][[1]][1]*par_set2[i]
#surv_pars.r[[1]][[2]][1] <- surv_pars.r[[1]][[1]][1]*par_set2[i]
#surv_pars.r[[1]][[3]][1] <- surv_pars.r[[1]][[1]][1]*par_set2[i]

surv_pars.r[[1]][[3]][1] <- min(surv_pars.r[[1]][[3]][1]*par_set2[i], 1)
surv_pars.r[[1]][[3]][2] <- min(surv_pars.r[[1]][[3]][2]*par_set2[i], 1)

surv_pars.rc[[1]][[3]][1] <- min(surv_pars.rc[[1]][[3]][1]*par_set2[i], 1)

  }

  if(par2_name == "fec_pars.o"){
    fec_pars.o <- list()
    fec_pars.o[[1]] <- list() # first treatment
    fec_pars.o[[1]][[1]] <- c(0, 0, rep(1255111/26, 3))*par_set2[i]
  }

  # set up disturbance
  if(dist == F){

    dist_yrs <- NA

  } else{
    # update with disturbance effects

# effects of disturbance on each reef subpop
dist_effects.r <- list()
dist_effects.r[[1]] <- list()
dist_effects.r[[1]][[1]] <- list() # effects of disturbances on corals from first source in first reef subpop
dist_effects.r[[1]][[1]] <- as.list(rep("survival", length(dist_yrs))) # effects of each disturbance on corals from first source in first reef subpop
dist_effects.r[[1]][[2]] <- list() # second source
dist_effects.r[[1]][[2]] <- as.list(rep("survival", length(dist_yrs)))
dist_effects.r[[1]][[3]] <- list() # third source
dist_effects.r[[1]][[3]] <- as.list(rep("survival", length(dist_yrs)))

# disturbance effects for each orchard subpop
dist_effects.o <- list()

dist_effects.o[[1]] <- list()
dist_effects.o[[1]][[1]] <- list() # effects of disturbances on corals from first source in first orchard treatment
dist_effects.o[[1]][[1]] <- as.list(rep("survival", length(dist_yrs)))
dist_effects.o[[1]][[2]] <- list() # second source
dist_effects.o[[1]][[2]] <- as.list(rep("survival", length(dist_yrs)))

surv_pars.r1 <- list(list(), list(), list()) # holding list for survival following disturbance events for each source to the reef
surv_pars.rc1 <- list(list(), list(), list()) # same for recruits
surv_pars.o1 <- list(list(), list()) # holding list for survival following disturbance events for each source to the orchard

for(jj in 1:length(dist_yrs)){ # for each year with a disturbance

  dist_pars_list$dist.r[[1]][jj,]

  # update the survival parameters
  surv_pars.r1[[1]][[jj]] <- surv_pars.r[[1]][[1]]*dist_pars_list$dist.r[[1]][jj,] # note this is the same as the proportional reduction in reference reef production
  surv_pars.r1[[2]][[jj]] <- surv_pars.r[[1]][[2]]*dist_pars_list$dist.r[[2]][jj,]
  surv_pars.r1[[3]][[jj]] <- surv_pars.r[[1]][[3]]*dist_pars_list$dist.r[[3]][jj,]

  surv_pars.rc1[[1]][[jj]] <- surv_pars.rc[[1]][[1]]*dist_pars_list$dist.rc[[1]][jj] # note this is the same as the proportional reduction in reference reef production
  surv_pars.rc1[[2]][[jj]] <- surv_pars.rc[[1]][[2]]*dist_pars_list$dist.rc[[2]][jj]
  surv_pars.rc1[[3]][[jj]] <- surv_pars.rc[[1]][[3]]*dist_pars_list$dist.rc[[3]][jj]

  surv_pars.o1[[1]][[jj]] <- surv_pars.o[[1]][[1]]*dist_pars_list$dist.o[[1]][jj,]
  surv_pars.o1[[2]][[jj]] <- surv_pars.o[[1]][[2]]*dist_pars_list$dist.o[[2]][jj,]

}

# disturbance parameters for each reef subpop (what happens to the population parameters at each disturbance event)
dist_pars.r <- list()
dist_pars.r[[1]] <- list()
dist_pars.r[[1]][[1]] <- dist_pars_fun(dist_yrs = dist_yrs, dist_effects.r[[1]][[1]], dist_surv0 = surv_pars.r1[[1]], dist_surv_rc0 = surv_pars.rc1[[1]], dist_Tmat0 = NULL, dist_Fmat0 = NULL, dist_fec0 = NULL)
dist_pars.r[[1]][[2]] <- dist_pars_fun(dist_yrs = dist_yrs, dist_effects.r[[1]][[2]], dist_surv0 = surv_pars.r1[[2]], dist_surv_rc0 = surv_pars.rc1[[2]], dist_Tmat0 = NULL, dist_Fmat0 = NULL, dist_fec0 = NULL)
dist_pars.r[[1]][[3]] <- dist_pars_fun(dist_yrs = dist_yrs, dist_effects.r[[1]][[3]], dist_surv0 = surv_pars.r1[[3]], dist_surv_rc0 = surv_pars.rc1[[3]], dist_Tmat0 = NULL, dist_Fmat0 = NULL, dist_fec0 = NULL)

# disturbance parameters for each orchard subpop
dist_pars.o <- list()
dist_pars.o[[1]] <- list()
dist_pars.o[[1]][[1]] <- dist_pars_fun(dist_yrs = dist_yrs, dist_effects.o[[1]][[1]], dist_surv0 = surv_pars.o1[[1]], dist_Tmat0 = NULL, dist_Fmat0 = NULL, dist_fec0 = NULL)
dist_pars.o[[1]][[2]] <- dist_pars_fun(dist_yrs = dist_yrs, dist_effects.o[[1]][[2]], dist_surv0 = surv_pars.o1[[2]], dist_Tmat0 = NULL, dist_Fmat0 = NULL, dist_fec0 = NULL)

  }

  # holding list for model simulations with this parameter set
  mod_list <- list()

  for(j in 1:length(growth_set)){ # for each growth rate

     mod_list_h <- list()

    for(h in 1:length(surv_set)){ # for each survival rate

    lab_pars_ij <- lab_pars
    rest_pars_ij <- rest_pars

    if(par2_name %in% names(rest_pars_ij)){
      rest_pars_ij[[which(names(rest_pars_ij) == par2_name)]] <- par_set2[i]
    }

    if(par2_name %in% names(lab_pars_ij)){
      lab_pars_ij[[which(names(lab_pars_ij) == par2_name)]] <- par_set2[i]
    }

    if(par2_name == "lambda_R"){
      lambda_R <- par_set2[i]
    }

    if(out_par_type == "lab_growth"){

    surv_pars.r_j <- surv_pars.r
    surv_pars.rc_j <- surv_pars.rc

   #LS_mat <- matrix(NA, nrow = length(LS_set), ncol = 2)
   #LS_mat[,2] <- LS_set # SC2 survival rates
   #LS_mat[,1] <- LS_set*surv_pars.r[[1]][[2]][1]/surv_pars.r[[1]][[2]][2]
   # #surv_pars.r_j[[1]][[3]][c(1,2)] <- LS_mat[h,]

   # SC1 survival rates: preserve same ratio between SC1 and SC2 survival as in field parameters
   # surv_pars.rc_j[[1]][[3]][1] <- LS_set[h]*surv_pars.rc[[1]][[2]][1]/surv_pars.r[[1]][[2]][2]
    # SC2 survival rates:
   # surv_pars.r_j[[1]][[3]][2] <- LS_set[h]

    lab_pars_ij$size_props1[2, ] <- c(1-growth_set[j], growth_set[j], 0, 0,0)

    lab_pars_ij$s1[,1] <- rep(LS_set[h], years)
    lab_pars_ij$s1[,2] <- lab_pars_ij$s1[,1]

    sim_ij <- rse_mod1(years, n, A_mids, surv_pars.rc_j, surv_pars.r_j, dens_pars.r, growth_pars.r, shrink_pars.r, frag_pars.r, fec_pars.r, surv_pars.o, dens_pars.o, growth_pars.o, shrink_pars.o, frag_pars.o, fec_pars.o, lambda, lambda_R, sigma_s, sigma_f, ext_rand, seeds, dist_yrs, dist_pars.r, dist_effects.r, dist_pars.o, dist_effects.o, orchard_treatments, reef_treatments, lab_treatments, lab_pars_ij, rest_pars_ij, N0.r, N0.o, N0.l)
    }

    if(out_par_type == "orch_trans"){

      growth_pars.o_j <- growth_pars.o
      growth_pars.o_j[[1]][[1]][[1]][1] <- growth_set[j]

      trans_surv_j <- rep(surv_set[h], 5)
      rest_pars_ij$trans_surv <- trans_surv_j

      sim_ij <- rse_mod1(years, n, A_mids, surv_pars.rc, surv_pars.r, dens_pars.r, growth_pars.r, shrink_pars.r, frag_pars.r, fec_pars.r, surv_pars.o, dens_pars.o, growth_pars.o_j, shrink_pars.o, frag_pars.o, fec_pars.o, lambda, lambda_R, sigma_s, sigma_f, ext_rand, seeds, dist_yrs, dist_pars.r, dist_effects.r, dist_pars.o, dist_effects.o, orchard_treatments, reef_treatments, lab_treatments, lab_pars_ij, rest_pars_ij, N0.r, N0.o, N0.l)
    }

    # save the output
    mod_list_h[[h]] <- sim_ij

  } # end of iterations over survival rates

     # save the output
    mod_list[[j]] <- mod_list_h

  } # end of iterations over growth rates

  out_list[[i]] <- mod_list

} # end of iterations over parameter sets

return(out_list)

}

# wrapper function for iterating over multiple demographic parameter sets
# dem_pars_all = list with all sets of demographic parameters
# n_pars = number of parameter sets in dem_pars_all

lab_trans_fun2 <- function(dem_pars_all, n_pars, growth_set, surv_set, out_par_type, par_set2 = NULL, par2_name = "none", dist = F, dist_yrs = NULL, dist_pars_list = NULL, SC2_lists = NULL){

  out_list2 <- list() # holding list

  for(i in 1:n_pars){

    dem_pars <- sapply(dem_pars_all, "[[", i) # select the i^th element from each component of the full list of demographic parameters

    dem_pars <- list(surv_pars.r = list(dem_pars$surv_pars_L.r), surv_pars.rc = list(dem_pars$surv_pars_L.rc), growth_pars.r = list(dem_pars$growth_pars_L.r), shrink_pars.r = list(dem_pars$shrink_pars_L.r), frag_pars.r = list(dem_pars$frag_pars_L.r), surv_pars.o = list(dem_pars$surv_pars_L.o), growth_pars.o = list(dem_pars$growth_pars_L.o), shrink_pars.o = list(dem_pars$shrink_pars_L.o), frag_pars.o = list(dem_pars$frag_pars_L.o))

    if(is.null(SC2_lists)==F){
     # rest_pars$trans_surv <- SC2_lists$trans_surv_list[[i]]
     # lab_pars$s1[,1] <- rep(SC2_lists$lab_surv1_list[[i]], years)
     # lab_pars$s1[,2] <- lab_pars$s1[,1]

     # lab_pars$size_props1[2,] <- c(1-SC2_lists$lab_growth1_list[[i]], SC2_lists$lab_growth1_list[[i]], 0, 0, 0)

      dem_pars$surv_pars.r[[1]][[3]][1] <- min(dem_pars$surv_pars.r[[1]][[3]][1]*SC2_lists$lab_out_surv1_list[[i]], 1)

      dem_pars$surv_pars.r[[1]][[3]][2] <- min(dem_pars$surv_pars.r[[1]][[3]][2]*SC2_lists$lab_out_surv1_list[[i]], 1)

      dem_pars$surv_pars.rc[[1]][[3]] <- min(dem_pars$surv_pars.rc[[1]][[3]]*SC2_lists$lab_out_surv1_list[[i]],1)

    }

    out_list2[[i]] <- lab_trans_fun1(dem_pars, growth_set, surv_set, out_par_type, par_set2, par2_name, dist, dist_yrs, dist_pars_list)

  }

  return(out_list2)

}

# second wrapper function for making the data frames
# wrapper function for combining data frames from multiple parameter sets
# sim_list = list with model simulation output for multiple parameters
# max_yr = end of time interval over which to calculate the metrics
# n_pars = number of demographic parameter sets used in sim_list
# prop_set = vector with proportions of substrates to outplant to orchard
# par_set2 = values of the second parameter to iterate over
# par2_name = name of the second parameter iterated over in sim_list
full_dt_fun2 <- function(sim_list, max_yr, n_pars, growth_set, surv_set, out_par_type, par_set2, par2_name, annual_costs = F){

  costs_list <- list()

  for(i in 1:n_pars){
    costs_list_i <- list()

  for(j in 1:length(par_set2)){

    costs_list_j <- list()

    for(k in 1:length(growth_set)){

      costs_list_k <- list()

      for(h in 1:length(surv_set)){

        if(n_pars == 1){
          sim_ijk <- sim_list[[j]][[k]][[h]]
        } else{
          sim_ijk <- sim_list[[i]][[j]][[k]][[h]]
        }

        if(annual_costs == F){
          dt_ijk <- metrics_dt_fun(sim_ijk, max_yr , annual_costs)
        } else{
          metrics_ijk <- metrics_dt_fun(sim_ijk, max_yr, annual_costs)

        dt_ijk <- metrics_ijk$dt_i

        costs_list_k[[h]] <- metrics_ijk$tot_costs_yr
        }

      dt_ijk$par_rep <- i
      dt_ijk$growth_par <- growth_set[k]
      dt_ijk$surv_par <- surv_set[h]
      dt_ijk$par2 <- par_set2[j]

        if(h == 1){
        dt_h <- dt_ijk
      } else{
        dt_h <- rbind(dt_h, dt_ijk)
      }

      } # end of h loop

      costs_list_j[[k]] <- costs_list_k

      if(k == 1){
        dt_k <- dt_h
      } else{
        dt_k <- rbind(dt_k, dt_h)
      }
    } # end of k loop

    costs_list_i[[j]] <- costs_list_j

    if(j == 1){
      dt_j <- dt_k
    } else{
      dt_j <- rbind(dt_j, dt_k)
    }

  } # end of j loop

  if(i == 1){
    dt_i <- dt_j
  } else{
    dt_i <- rbind(dt_i, dt_j)
  }

    costs_list[[i]] <- costs_list_i

  } # end of i loop

  dt_i$par_name2 <- par2_name
  dt_i$out_par_type <- out_par_type

  if(annual_costs == F){
    return(dt_i)
  } else{
    return(list(dt_i = dt_i, costs_list = costs_list))
  }

  return(dt_i)
}
