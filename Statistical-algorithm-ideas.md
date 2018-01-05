## Statistical algorithm ideas

This page is a placeholder.  We have a lot of ideas to fill in here.  Please tell us your ideas too.

### MCMC samplers

* Reflected samplers (in v. 0.5-1)
* Better samplers for integer random variables
* The other type of slice sampler.
* [[Automated factor slice sampler|http://www.tandfonline.com/doi/full/10.1080/10618600.2013.791193#abstract]].
* Samplers in transformed coordinates such as centered and non-centered (e.g. [[interweaving|http://www.tandfonline.com/doi/abs/10.1198/jcgs.2011.203main]]).
* Reversible jump MCMC
  - RJMCMC by using model-specific MCMC output - TAS 2013(3)
* Approximation of non-normal likelihoods by Normal to get approximate conjugate samplers when latent process is Normal - see Gamerman 1997 and JRSSC paper 64:569 Aug15 (may want to wait for AD)
* consider generalized multi-set sampler (MacEachern in JCGS 2015(4))
* Christen t-walk Christen and Fox (2010) Bay. Anal. 5:263-282
* Langevin MCMC (need gradients); discussed with Ben Shaby as part of SSI grant proposal
* MCMC with parameter expansion: Gelman et al 2008 JCGS 17:95, Gelman 2004 JASA 99:537, Liu and Wu 1999 JASA 94 1264
* multiplicative beta proposal - see JCGS 2014 23:129 for an example use
* improve block sampling when start from bad starting value - CP to talk to DT
* Lots more

### Normalizing constants
* Importance sampling (already there)
  - adaptive importance sampling? Cappe et al. 2008: Stats and Computing 18:447
  -  two-stage imp sampling with mixture proposals - Li et al JASA 2014(4) 108:1350
* [[Bridge sampling and extensions|http://amstat.tandfonline.com/doi/abs/10.1198/106186008X320258]]

### Methods that raise the likelihood to a power
* Think about how to enable in NIMBLE
* This allows reweighting in model-based analyses of sample survey data (e.g., Finucane et al. (2015) Journal of the American Statistical Association 110: 889-901)
* This allows combination of partial posteriors from subsets of data (Li et al. (2017) Biometrika 104:665)
* This allows analyses such as recent thread of work from Chris Holmes when not treating the likelihood as the truth (e.g., Biometrika either March or Sept. 2017)
* Use of power priors, e.g., to weight historical information (e.g., Pan et al. JRSSC (2017) 66:979)

### Sequential Monte Carlo (aka Particle Filtering)

* Other methods to investigate:
  - Gilks & Berzuini 2001: JRSSB 63:127: use MCMC to get SMC proposals
  - SMC^2 - Chopin et al. 2013 JRSSB 75:397 - SMC on hyperparameters with embedded PF on latent states to get marginal likelihood
  - Alexandre Chorin's implicit sampler

### Maximum likelihood

* Data cloning: Lele et al. (2010) JASA 105:1617-1625
* Simulated annealing

### MCEM
* stopping criterion: Cong Xu/Baines JCGS 2015 issue #3

