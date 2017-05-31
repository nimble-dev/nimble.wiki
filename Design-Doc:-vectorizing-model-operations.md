## Objective

Allow vectorization of `model$calculate()` invocations in compiled inference code.

## Overview

We can vectorize operations on models by simply supporting block indexing in the code that compiles models down to nimble DSL code; then model vectorization can leverage our larger effort to vectorize nimble compilation.
The larger effort can start with pure Eigen vectorization, before we decide on GPU framework.

## Detailed Design

### The easy part: block indexing in `model$calculate()`

Node functions already inherit from a base class `nodeFun`.
To allow vectorized overrides of these functions (when vecorization is possible),
we can mark virtual the base class methods `nodeFun::*Block()`.

### The hard part: vectorizing arbitrary DSL code



## Tasks

- [ ] [PR](https://github.com/nimble-dev/nimble/pull/384) Mark `nodeFun::*Block()` methods as virtual to allow vectorized overrides.

- [ ] Add vectorized versions of `nodeFun::*Block()` methods during `nndf_createMethodList()` in [`nimbleFunction_nodeFunctionNew.R`](https://github.com/nimble-dev/nimble/blob/devel/packages/nimble/R/nimbleFunction_nodeFunctionNew.R).

    - [ ] `nodeFun::calculateBlock()`
    - [ ] `nodeFun::calculateDiffBlock()`
    - [ ] `nodeFun::getLogProbBlock()`
    - [ ] `nodeFun::simulateBlock()`

...much more...