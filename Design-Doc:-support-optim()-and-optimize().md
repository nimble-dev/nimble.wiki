Owner: [@fritzo](http://github.com/fritzo)

## Objective

Compile R code that uses [`optim()`](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/optim.html) and [`optimize()`](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/optimize.html), such that the compiled function directly uses the [underlying C interface](http://www.hep.by/gnu/r-patched/r-exts/R-exts_142.html).

## Outline of processing flow ideas

We start with a call like (R syntax):
`ans <- optim(par, fn, gr, ..., method = 'Nelder-Mead', lower, upper, control, hessian)`

Ideas will follow sequence of processing steps.

1. Do we need 

