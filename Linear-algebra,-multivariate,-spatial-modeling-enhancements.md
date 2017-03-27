This page overviews potential enhancements to our linear algebra handling, multivariate distribution calculations and related spatial modeling capabilities. Chris is working on this spring 2017.

[[Pivoted Cholesky | Pivoted Cholesky]]
These notes provide an overview of how we might handle Cholesky decomposition for numerically singular matrices.

[[Multivariate normal conjugacy | Multivariate normal conjugacy]]
These notes provide an overview of some thoughts on improving efficiency of our dmnorm conjugacy handling for cases where we have dependencies like: Y~dmnorm(A*mu+b), Y~dmnorm(mu+b), Y~dmnorm(A*mu), Y~dmnorm(mu) 

