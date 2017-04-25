A list of ideas raised by users or the development team:

* Allow an external package developer to write an RC function and have that be compiled into the binary for that package at binary package build time so a user can use the package without compiler tools installed (suggested by John Fox at useR 2016).
* Allow a user to not save any MCMC iterations during a burn-in phase (suggested at ISEC 2016)
* Allow user to run multiple MCMC chains in parallel by copying the MCMC algorithm object (Bob O'Hara at ISEC 2016)
* Allow user-defined link functions
* Create some system for setting values for lifted nodes based on LHS link (e.g. log(x) <- foo(y) )
* Handling of NA / NaN?
* Automatically handle <- vs. <<- issues?
* Make a proper scoping system for nimbleFunctions
* Progress bar for building models or other steps
* Initialize CmodelValues with NA_real?
* [Pivoted Cholesky]
* getPositions and/or getParents
* nicer interface to varInfo?
* special case conjugate samplers: exp is gamma, unif is everything, chisq is gamma, etc. scalar N with mv N descendants is conj (might be hard)
* distributions to add: pareto, double exponential/laplace, inverse wishart, inverse gamma, generalized gamma, multivariate t
* revise BUGS dist parameter names (e.g. prec instead of tau)
* make distributionsInputList for R default parameterizations
* improve NamedObjects implementation
* improve R interface to modelValues by variable
* support scalar arguments to vector functions? (e.g. sum(scalar))
* passing of length-1 vector arg to a nimbleFunction in BUGS code is confusing
* carefully dig for Eigen aliasing issues
* variable name that happens to be a replaced keyword gets replaced
* provide solve(x) as synonym for inverse(x) for compatibility with R