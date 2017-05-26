## Objective

Allow vectorization of `model$calculate()` invocations in compiled inference code.

## Tasks:

- [ ] [PR](https://github.com/nimble-dev/nimble/pull/384) Mark `nodeFun::*Block()` methods as virtual to allow vectorized overrides.

- [ ] Add vectorized versions of `nodeFun::*Block()` methods during `nndf_createMethodList()` in [`nimbleFunction_nodeFunctionNew.R`](https://github.com/nimble-dev/nimble/blob/devel/packages/nimble/R/nimbleFunction_nodeFunctionNew.R).

    - [ ] `nodeFun::calculateBlock()`
    - [ ] `nodeFun::calculateDiffBlock()`
    - [ ] `nodeFun::getLogProbBlock()`
    - [ ] `nodeFun::simulateBlock()`