# function for running orchard expansion simulations with different restoration parameter values
# prop_set = vector with proportions of substrates to outplant to orchard
# dem_pars = set of demographic parameters to use
# par_set2 = values of the second parameter to iterate over
# par2_name = name of the second parameter to iterate over (NOTE: function currently only allows for parameters that are in rest_pars list, lab_pars list, or "lambda_R", "frag_pars.o", fec_pars.o, "surv_pars.o_1", and "surv_pars.r_12")
# dist = whether or not there is a disturbance regime (T or F)
orch_exp_fun1 <- function(dem_pars, prop_set, par_set2 = NULL, par2_name = "none", dist = F, dist_yrs = NULL, dist_pars_list = NULL){

  out_list <- list()

# outer loop = demographic parameter values
# inner loop = proportion to outplant to the reef

  dens_pars.r_def <- dens_pars.r
  dens_pars.o_def <- dens_pars.o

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

 if(par2_name == "dens_pars.r"){

dens_pars.r[[1]][[1]] <- dens_pars.r_def[[1]][[1]]*par_set2[i]
dens_pars.r[[1]][[2]] <- dens_pars.r_def[[1]][[2]]*par_set2[i]
dens_pars.r[[1]][[3]] <- dens_pars.r_def[[1]][[3]]*par_set2[i]

 }

  if(par2_name == "dens_pars.o"){
dens_pars.o[[1]][[1]] <- dens_pars.o_def[[1]][[1]]*par_set2[i]
dens_pars.o[[1]][[2]] <- dens_pars.o_def[[1]][[2]]*par_set2[i]

 }

  if(par2_name == "surv_pars.o_1"){
# surv_pars.o[[1]][[1]][1] <- surv_pars.r[[1]][[1]][1]*par_set2[i]

    # change survival of first class of corals in the orchard to be a multiple of the survival rate of outplants to the reef
surv_pars.o[[1]][[1]][1] <- surv_pars.rc[[1]][[1]]*par_set2[i]

  }

  if(par2_name == "surv_pars.r_12"){ # survival of 1-yr lab outplants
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
surv_pars.rc1 <- list(list(), list(), list()) # same for recruit survival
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

  for(j in 1:length(prop_set)){ # for each proportion outplanted to reef

    lab_pars_ij <- lab_pars
    rest_pars_ij <- rest_pars

    rest_pars_ij$reef_prop <- c(prop_set[j], 1) # proportion of tiles outplanted to reef for each treatment

    if(par2_name %in% names(rest_pars_ij)[c(2:4, 9:13)]){ # all restoration parameters that are just a single parameter
      rest_pars_ij[[which(names(rest_pars_ij) == par2_name)]] <- par_set2[i]
    }

    # if(par2_name %in% names(lab_pars_ij)){
    #   lab_pars_ij[[which(names(lab_pars_ij) == par2_name)]] <- par_set2[i]
    # }

    if(par2_name == "m0"){
      lab_pars_ij$m0 <- lab_pars_ij$m0*par_set2[i]
    }

    # m0, s0, sett_props

    if(par2_name == "s0"){
      lab_pars_ij$s0 <- lab_pars_ij$s0*par_set2[i]
    }

    if(par2_name == "sett_props"){
      lab_pars_ij$sett_props$T1 <- lab_pars_ij$sett_props$T1*par_set2[i]
    }

    if(par2_name == "lambda_R"){
      lambda_R <- par_set2[i]
    }

    # run the model
    sim_ij <- rse_mod1(years, n, A_mids, surv_pars.rc, surv_pars.r, dens_pars.r, growth_pars.r, shrink_pars.r, frag_pars.r, fec_pars.r, surv_pars.o, dens_pars.o, growth_pars.o, shrink_pars.o, frag_pars.o, fec_pars.o, lambda, lambda_R, sigma_s, sigma_f, ext_rand, seeds, dist_yrs, dist_pars.r, dist_effects.r, dist_pars.o, dist_effects.o, orchard_treatments, reef_treatments, lab_treatments, lab_pars_ij, rest_pars_ij, N0.r, N0.o, N0.l)

    # save the output
    mod_list[[j]] <- sim_ij

  } # end of iterations over outplanting proportions

  out_list[[i]] <- mod_list

} # end of iterations over parameter sets

return(out_list)

}

# wrapper function for iterating over multiple demographic parameter sets
# dem_pars_all = list with all sets of demographic parameters
# n_pars = number of parameter sets in dem_pars_all
# SC2_lists = randomly generated parameter lists for the uncertain parameters related to SC2 scenarios (transplanting and lab grow out). Default is null; otherwise includes transplant survival (for orchard transplanting scenario), annual growth rates in lab, annual survival in lab, and outplant survival post-year in lab (all for lab grow out scenario)

orch_exp_fun2 <- function(dem_pars_all, n_pars, prop_set, par_set2 = NULL, par2_name = "none", dist = F, dist_yrs = NULL, dist_pars_list = NULL, SC2_lists = NULL){

  out_list2 <- list() # holding list

  for(i in 1:n_pars){

    dem_pars <- sapply(dem_pars_all, "[[", i) # select the i^th element from each component of the full list of demographic parameters

    dem_pars <- list(surv_pars.r = list(dem_pars$surv_pars_L.r), surv_pars.rc = list(dem_pars$surv_pars_L.rc), growth_pars.r = list(dem_pars$growth_pars_L.r), shrink_pars.r = list(dem_pars$shrink_pars_L.r), frag_pars.r = list(dem_pars$frag_pars_L.r), surv_pars.o = list(dem_pars$surv_pars_L.o), growth_pars.o = list(dem_pars$growth_pars_L.o), shrink_pars.o = list(dem_pars$shrink_pars_L.o), frag_pars.o = list(dem_pars$frag_pars_L.o))

    if(is.null(SC2_lists)==F){
      rest_pars$trans_surv <- SC2_lists$trans_surv_list[[i]]
      lab_pars$s1[,1] <- rep(SC2_lists$lab_surv1_list[[i]], years)
      lab_pars$s1[,2] <- lab_pars$s1[,1]

      lab_pars$size_props1[2,] <- c(1-SC2_lists$lab_growth1_list[[i]], SC2_lists$lab_growth1_list[[i]], 0, 0, 0)

      dem_pars$surv_pars.r[[1]][[3]][1] <- min(dem_pars$surv_pars.r[[1]][[3]][1]*SC2_lists$lab_out_surv1_list[[i]], 1)

      dem_pars$surv_pars.r[[1]][[3]][2] <- min(dem_pars$surv_pars.r[[1]][[3]][2]*SC2_lists$lab_out_surv1_list[[i]], 1)

      dem_pars$surv_pars.rc[[1]][[3]] <- min(dem_pars$surv_pars.rc[[1]][[3]]*SC2_lists$lab_out_surv1_list[[i]],1)

    }

    out_list2[[i]] <- orch_exp_fun1(dem_pars, prop_set, par_set2, par2_name, dist, dist_yrs, dist_pars_list)

  }

  return(out_list2)

}
