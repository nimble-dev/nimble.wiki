This page overviews potential enhancements to our linear algebra handling, multivariate distribution calculations and related spatial modeling capabilities. Chris is working on this spring 2017.

* [[Pivoted Cholesky | Pivoted Cholesky]]
These notes provide an overview of how we might handle Cholesky decomposition for numerically singular matrices.

* [[Multivariate normal conjugacy | Multivariate normal conjugacy]]
These notes provide an overview of some thoughts on improving efficiency of our dmnorm conjugacy handling for cases where we have dependencies like: `Y~dmnorm(A*mu+b)`, `Y~dmnorm(mu+b)`, `Y~dmnorm(A*mu)`, `Y~dmnorm(mu)`

* [[geoNimble | geoNimble]] These notes discuss how we might handle core features in geoBUGS.

* Sparse matrix handling: Eigen provides a sparse matrix type that defaults to column major standard sparse matrix storage with vector of values, vector of row indices, and vector of column starts. We need handling to create such matrices from said vectors or from dense matrix and then to properly translate matrix operations on such matrices to calls to Eigen functions such as SimplicialLDLT that work on sparse matrices. Difficulty is that for full support we need something like a sparse nimArray. An ad hoc approach might be to have sparse matrices be nimbleLists and allow a limited series of operations on them in the DSL, with those operations mapping the nimbleList to the Eigen sparse matrix structure, reusing memory. 

* allow variants on dmnorm such as mvnorm_scaledMatrix, mvnorm_diagonalMatrix and mvnorm_scaledIdentity that are handled efficiently in calculate, simulate, and conjugacy calculations. These could be particularly useful for conjugate dmnorm updates in spatial and related circumstances where the matrix depends only in a simple way on parameters.

* consider possibility of allowing shallow copies with values(), getParam(), etc.

* provide matern function in DSL by mimicing new besselK.

* implement crossproduct(): looks like this should be done analogous to EIGEN_CHOL but with 4 cases (xtx, xty, xxt, xyt), simply as x.transpose()*x and the like using Eigen.

* think about Kronecker product calculations

==========
Completed:

* fix overwrite of inputs in dmnorm_chol, {r,d}wish_chol, perhaps with argument to allow overwrite for cases where copy is made elsewhere (calling from R, nodeFunctions; need to clarify where is is that nodeFunctions do a copy)

* Provide inverse-Wishart distribution and conjugacy handling

* provide besselK function so we can provide matern covariance - drafted in besselK2 branch using new recyclingRule functionality. Could also probably be done without recycling via Eigen array().unaryExpr(), but that would require some work to use unaryExpr with additional arguments. (this is still in a PR)

* provide dflat and dhalfflat (perhaps named differently) for improper priors that are handled by conjugacy system (including for dhalfflat recognizing that dhalfflat on std deviation parameter is IG(-0.5, 0) on variance and therefore conjugate); also check and probably allow `N(0,prec=0)`, `N(0,var=Inf)`, `N(0,sd=Inf)`





