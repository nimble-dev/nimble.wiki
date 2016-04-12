## Here is a list of features we'd like to include in future versions of NIMBLE.

These range from small details to large revamps.  Please feel free to send us feedback on these ideas or suggestions for new ideas.

### Ability to call external C or Fortran code from a nimbleFunction.

### Ability to save and reload compiled nimbleFunctions and models.

### Some nicer high-level interfaces for things like:

* One function to build, compile and run a default MCMC.
* Extraction of MCMC samples.

### A new implementation of the nimbleFunctions for nodes defined in BUGS code

This would reduce the memory use and model-building time and support the next idea:

### Support for dynamic indexing, such as stochastic indexing

### Faster compilation, especially of MCMCs

There are  multiple reasons that MCMCs for large models can take a long time to compile, which really means the actual compilation and also the R and C++ object instantiation and population of member data.

### More linear algebra features, including support for sparse matrices

These would be implemented by taking advantage of what [Eigen](http://eigen.tuxfamily.org/) can do.

### Use of optimization algorithms (like R's optim) within nimbleFunctions

### Automatic differentiation

We'd probably do this by generating code for [CppAD](http://www.coin-or.org/CppAD/).

### Parallelization

We'd probably do this by generating code and compiler directives for one or more distributed computing protocols.

### Faster compiled execution.

There are some aspects of generated C++ that could be improved to achieve faster compiled execution.  One likely culprit for slow performance is nimCopy for lots of model or modelValues elements.

For simple uses of the NIMBLE compiler without a BUGS model, the copy operation can represent a substantial run-time cost and could be skipped by using R's allocated memory.

### Some core features of the NIMBLE DSL (domain-specific language):

* Use of nodes[i], such as model$calculate(nodes[i])
* Use of R-like boolean vectors, such as x > 5
* Indexing via integer or boolean vectors, such as x[x > 5]
* Basic composition of objects using c(), rep(), cbind(), rbind(), etc.
* More core numeric operations such as diff, cumsum, rowSums, colSums, etc.
* Refreshed support for numericLists (lists of same-type numeric objects, such as lists of matrices)
* Access to type-guaranteed cases of other R objects, such as lists or data frames.
* Recording system times

### More general processing flow for MCMCsuite and compareMCMCs, include a class to hold MCMC samples and timing info together.
