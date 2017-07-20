## Here is a list of features we'd like to include in future versions of NIMBLE.

For more detailed ideas specifically on nimbleFunction programming and compilation, see [[here|What works in the DSL (nimbleFunction run functions), and ideas for changes and extensions]]

These range from small details to large revamps.  Please feel free to send us feedback on these ideas or suggestions for new ideas.

#### Ability to call external C or Fortran code from a nimbleFunction.

#### Ability to save and reload compiled nimbleFunctions and models.

#### Progress bar for model and algorithm building and compilation (we created a progress bar for MCMC progress).

#### Some nicer high-level interfaces for things like:

* One function to build, compile and run a default MCMC.
* Extraction of MCMC samples.
* Ability to include nimbleFunction methods for R execution only, such as for extracting samples.
* Easier ability to access member data of compiled nimbleFunctions.
* Easier ability to see what member data and methods are in a nimbleFunction (e.g., getMethods(Cmcmc) or getNimbleMethods(Cmcmc))

#### More core R functions. 

#### Support for dynamic indexing:

* [[Design doc|Planning-dynamic-indexing-implementation]] for stochastic indexing
* [[notes on BUGS declaration implementation|dynamic-indexing-BUGS-processing]] giving Chris' status as of 5/31/17.
* Some [[initial thoughts from Chris|stochastic indexing]], now mostly out-of-date 

#### Faster compilation, especially of MCMCs

There are  multiple reasons that MCMCs for large models can take a long time to compile, which really means the actual compilation and also the R and C++ object instantiation and population of member data.

We've made a lot of progress on efficiency of R processing steps, but there is still more room to improve it.

#### More linear algebra features, including support for sparse matrices

These would be implemented by taking advantage of what [Eigen](http://eigen.tuxfamily.org/) can do.

#### Use of optimization algorithms (like R's optim) within nimbleFunctions

See [design doc](https://github.com/nimble-dev/nimble/wiki/Design-Doc:-support-optim()-and-optimize()).

#### Automatic differentiation

We'd probably do this by generating code for [CppAD](http://www.coin-or.org/CppAD/).

#### Parallelization

We'd probably do this by generating code and compiler directives for one or more distributed computing protocols.

Might get use cases / optimized code examples from Marc Suchard.

#### Faster compiled execution.

There are some aspects of generated C++ that could be improved to achieve faster compiled execution.  One likely culprit for slow performance is nimCopy for lots of model or modelValues elements.

For simple uses of the NIMBLE compiler without a BUGS model, the copy operation can represent a substantial run-time cost and could be skipped by using R's allocated memory.

#### Allow improper distributions, including handling conjugacy as appropriate in such cases

Examples: 
```
dnorm(0, Inf)
dunif(0, Inf)
dinvgamma(-0.5, 0)  # for variances -- same as U(0,Inf) for std deviation
```
#### More general processing flow for MCMCsuite and compareMCMCs, include a class to hold MCMC samples and timing info together.

#### A debugging mode for C++ crashes.
These are almost all due to nimbleFunction programmer errors writing beyond the size of an object, but still it would be nice to provide a way to track down the problem.

#### Allow both x ~ ... and x <- ... in BUGS model code.
This would permit combinations of model nodes to be specified as following a particular distribution.  For example, perhaps we wish to say the sum of two model components follows a normal distribution.  One of these components is observed data, and the other is a latent model variable.  Yes, this simple example is otherwise tractable because of the normal distributions, but hopefully it makes the point:  
code <- nimbleCode({  
   x ~ dnorm(b0 + b1\*c1 + b2\*c2, sd = sigma_x)  
   y <- x + observedData  
   y ~ dnorm(mu, sd = sigma_y)  
})  

#### Options for round() / nimRound()
A new parameter option for round() in the DSL:
- "IEC standard 60559" (rounds n.5 to the nearest *even* integer, consistent with R),
- "round 0.5 up", or
- "round 0.5 down"

#### provide standard constants in DSL
- pi
- others?

#### more math functions
- in particular, besselK from Rmath would be useful for spatial Matern covariance

#### perhaps have a notion of 'generated quantities' like Stan - these are end nodes in the graph that can be sampled post hoc rather than as part of an MCMC or other algorithm; might be nice to automate this for user-friendliness
