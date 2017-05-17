* work on Nimble's scoping; currently we mainly assume things will be in the global environment; in particular this needs to be addressed when we have other packages that depend on NIMBLE and will be using NIMBLE within their functions

* cleanup/systematize how we handle errors in C++ (Fritz has some thoughts on this)

* we were planning to look into using Eigen via RcppEigen per Dirk's suggestion