## Make run-time `getDependencies` work (separately from using it later for dynamic indices)

1. Make it work when the graph is still static, so topolgical sorting is automatic by index.

Some pointers to relevant code:

When we do `model$getDependencies` in R, the call to C++ comes from [here](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/R/BUGS_model.R#L673) which goes to [here](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/R/BUGS_nimbleGraph.R#L35).

In C++, the relevant classes are in [include/nimble/nimbleGraph.h](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/inst/include/nimble/nimbleGraph.h) and [include/nimble/nimbleGraph.h](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/inst/CppCode/nimbleGraph.cpp)

The SEXP entry point is [here](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/inst/CppCode/nimbleGraph.cpp#L103).

This unpacks a `nimbleGraph*` and calls its `getDependencies` method.  




Older content below:

- [ ] Move C++ version of `topologicalSort` into working branch.

- [ ] Make a version of C++ `calculate(nodeFunctionVector)` or `calculate(nodeFunctionVector$getNodes())` or `calculate(getNodes(nodeFunctionVector))` that gets dependencies first.

- [ ] Draft an extension of `nodeFunctionVector` concept to somehow indicate that dependencies need to be calculated at run-time.

## 