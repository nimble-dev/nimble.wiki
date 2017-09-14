# 0.6-7
User-facing features:
* macros
* improved initialization for RW_block using AFSS
   * turn on reflective sampler by default for positive-valued params?
* cross-validation
* cppp (calibrated posterior predictive p-values)
* CAR proper models (need stats-y text from CP in manual)
* basic AD (for RCfunctions only?, experimental?)?
* stoch indexing turned on by default
* update licensing (C++ code under GPL)
* $run and $new
* type declaration system
* parallel chains
* initial Dirichlet process models
* fix to WAIC for mv nodes

# 0.6-6

User-facing features:
* WAIC
* CAR (proper) models using one-by-one MCMC
* nimOptim
* allow external calls (possibly)
* stochastic indexing (off by default)
* miscellaneous issues/bugs (PdV putting in NEWS)

Developer stuff:
* clean up testing system
* clean README in package tarball (CP)
* updated Eigen (or use of RcppEigen LinkingTo) (Fritz looking into)

# some possible fall goals to discuss at August 2017 planning meeting
* saving/reloading
* efficiency of multivariate conjugate sampling (see previous discussions/Chris notes)
* sparse matrices and pivoted Cholesky
* speed of building/compiling models and algorithms / scalability
* updates to testing system
* user experience for programmers, error trapping
* investigate cases (e.g., GLM setting) where JAGS mixing is better