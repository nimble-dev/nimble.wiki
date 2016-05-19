To see the internal adaptation info from adaptive samplers:

    nimbleOptions(buildInterfacesForCompiledNestedNimbleFunctions=TRUE)
    Cmcmc$samplerFunctions$contentsList[[i]]$propCov