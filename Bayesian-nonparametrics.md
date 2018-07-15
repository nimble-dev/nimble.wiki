[Overview document](https://github.com/nimble-dev/nimble/blob/BNP/notes/bnp_ModelsAndSamplers.pdf) describing various BNP models and samplers.


[Overview document tex](https://github.com/nimble-dev/nimble/blob/BNP/notes/ModelsAndSamplers.tex) .tex file for document describing various BNP models and samplers.


Todo items for DP-related work:

* [ ] finish nonconjugate dCRP sampler 
  -  [x] need MCMC configuration to recognize this case and assign sampler (Chris)
  -  [x] finalize sampler (Claudia)
  -  [x] allow zero intermediate nodes (Claudia / Chris)
  -  [x] what BUGS code could a user write that would make the sampler illegitimate (Claudia)
  -  [x] allow upper bound on number of components
  -  [x] discuss inefficiency of sampling all tilde variables even though most have no observations
  -  [ ] only compute curLogProb for unique thetas (Claudia, I think this is the same as next bullet, right?)
  -  [ ] (HIGH) add new (more efficient?) sampler for CRP that iterates over unique labels instead of n labels.
  -  [ ] discuss 'links' version of CRP - see Johnson and Sinclair - Environmetrics. 2017;28:e2440 "Modeling joint abundance of multiple species using Dirichlet process mixtures"
  -  [ ] (HIGH) identify conjugacy for variance in a model with non-deterministic nodes (Claudia, could you check if this is working now and if so, just remove this bullet? I forget exactly what this refers to)
* [ ] initial conjugate dCRP sampler (i.e., marginalized with respect to new component)
  -  [x] determine conjugacy in setup code, including for zero intermediate nodes (Chris)
  -  [ ] determine conjugacy for normal-inverse gamma prior in normal model (Claudia, with Chris possibly writing the bivariate distribution as a nimble distribution)
  -  [ ] any other bivariate priors that are commonly used that we should determine conjugacy for?
  -  [x] use conjugacy determination to develop conjugate sampler run code - all common univariate cases are now handled (Claudia). List of examples:
  -  [x] immediately sample new component parameters when create new component (Claudia)
  -  [x] try to reuse setup code and run code so we don't duplicate code (Chris)
  -  [ ] ask Perry if using model[ something ][i]  or model$values(something) makes a difference in efficiency
  -  [ ] (HIGH) add non-identity-link conjugacy - will likely need variations on 'offset' and 'coeff' from our conjugate sampler setup to allow us to handle things like `y~dnorm(c*thetatilde[xi[i]] + x[i]*beta, 1)` and correctly account for 'c' and `x[i]*beta` (Chris to help get this started)
* [x] stickbreaking approach
  -  [x] determine syntax for stickbreaking and write stickbreaking function (Claudia)
     -  [x] determine possible NaN situations
  -  [x] detect conjugacy in this setting (Chris)
  -  [x] clean up conjugacy for this setting (Chris)
* [ ] (HIGH) compare speed and mixing of Nimble BNP to one or two other popular BNP (e.g., DPpackage)
packages; do this after we change CRP sampler to not iterate through all observations (Claudia)
* [ ] (HIGH) blog post on BNP functionality - Chris/Abel decided the Avanda GLMM example would be good (Chris/Claudia)
* [ ] (HIGH) testing
  -  [ ] compare results from stick-breaking and CRP on same model (or ideally a couple models) (Claudia, is this already basically done in the testing (Claudia)
  -  [ ] we might also think of good test cases where we know the right answer (perhaps models Abel has fit previously using his own code)
* [ ] Generalized Dirichlet
  -  [ ] write GenDirichlet distributions (Claudia)
  -  [ ] add GenDirichlet conjugacy (Chris, but he needs reminder of the details of the model)
  -  [ ] add Pitman-Yor (i.e., Beta(1-alpha, beta+k*alpha)) with modified sampler (do I have terminology right that Pitman-Yor is within generalized Dirichlet?)
  -  [ ] other NRMs that allow Poly urn scheme?
* [x] CRP distribution
  -  [x] determine possible NaN situations (Claudia)
  -  [x] write help (Claudia)
* [x] standardized output for G when using dCRP (input posterior modelValues and augment with columns for weights and atoms). (Claudia / Nick / Chris)
  -  [x] figure out how a user will call this (current rough plan is to have an R function that user calls with that R function using a stand-alone nimbleFunction that sets number of columns in a matrix (not a modelValues)) (Chris / Claudia / Abel / other nimble-devs)
  -  [x] handle multivariate clusters - e.g. mixtures of dmnorm components
* [x] write help for BNP sampler with some examples.
* [x] write a quasi conjugate sampler for the "conc" parameter when a gamma distribution is assumed
  -  [x] write the sampler (Claudia) 
  -  [x] write help with some examples (Claudia)
  -  [x] automatically assign this sampler (Claudia / Chris)
* [ ] fully marginalized dCRP sampler for conjugate models
  -  [ ] write sampler
  -  [ ] write help
  -  [ ] add sampling for tilde variables only every 'thin' iterations if monitoring for them requested
  -  [ ] determine conjugacy for normal-inverse gamma prior in normal model
* [ ] more complicated cases (partial list of possibly high priority - Claudia/Abel, please add to as you think about this)
  -  [ ] HDP
  -  [ ] (possibly) NRMs with slice sampler (Italian school); Abel is checking with researchers about whether they have C/C++ code we might use or at least learn from
  -  [ ] ... Chris is not sure where DDP and other structures fit in this list ...
* [ ] work on rich examples in NIMBLE, perhaps by Masters students (Abel suggested the spatial cluster model and there is the Kevin Quinn case we could also revisit)
* [ ] revisit our overall framework for basic DP models only after we get user feedback