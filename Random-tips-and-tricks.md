To see the internal adaptation info from adaptive samplers:

    nimbleOptions(buildInterfacesForCompiledNestedNimbleFunctions=TRUE)
    Cmcmc$samplerFunctions$contentsList[[i]]$propCov

To build & install developmental version from github:

    remove.packages('nimble')
    library(devtools)
    install_github('nimble-dev/nimble', ref = 'devel', subdir = 'packages/nimble')
    library(nimble)

When package build fails around release, possibly with error `library not found for -lgfortran`, in `src/Makevars.in`, comment out FLIBS to read: `#$(FLIBS)`



