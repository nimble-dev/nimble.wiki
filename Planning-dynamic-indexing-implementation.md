## Make run-time `getDependencies` work.

The idea here is to support run-time determination of descendant nodes but (at first) do so for a static graph.  This will allow benchmarking of the computational cost.  For dynamic dependencies, we will also need to do topological sorting at run-time, and we can add that step later.  If we get `getDependencies` working, I think little it will be simple to add a topological sorting step with perhaps just one additional function call.

### Some pointers to relevant code:

* **Seeing what goes into C++ getDependencies from R currently**: When we do `model$getDependencies` in R, the call to C++ comes from [here](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/R/BUGS_model.R#L673) which goes through [here](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/R/BUGS_nimbleGraph.R#L35).

* **Seeing the C++ `nimbleGraph` and `graphNode` classes**: In C++, the relevant classes are in [include/nimble/nimbleGraph.h](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/inst/include/nimble/nimbleGraph.h) and [include/CppCode/nimbleGraph.cpp](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/inst/CppCode/nimbleGraph.cpp)

* **Seeing where the `getDependencies` is called from inside C++ when called from R:** The SEXP entry point is [here](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/inst/CppCode/nimbleGraph.cpp#L103).  This unpacks a `nimbleGraph*` (passed in a SEXP external pointer) and calls its `getDependencies` method.  

* **Seeing the C++ representation of a "nodeFunctionVector:"** The C++ "nodeFunctionVector" class is [`NodeVectorClassNew`](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/inst/include/nimble/accessorClasses.h#L45).  (There is an old version lying around the code that should probably be cleaned up). 

* **Seeing how a `nodeVectorClassNew` object is used by `calculate()`:** A function like [`calculate`](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/inst/CppCode/accessorClasses.cpp#L45) iterates through the `vector<oneNodeUseInfo> useInfoVec`.  Each [`oneNodeUseInfo`](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/inst/include/nimble/accessorClasses.h#L35) has a `nodeFun*` and a [`useInfoForIndexedNodeInfo`](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/inst/include/nimble/nodeFun.h#L27).  This last class contains only a `vector<int>`, but it is set up as a class so it is easier to put additional content into it if we need to in the future.

* **Seeing where a `nodeFunctionVector` is created in R**.  This is normally done by `newSetupCode` generated from keyword processing of `calculate` or one of the other model methods.  The keyword processor uses the [`nodeFunctionVector_SetupTemplate`](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/R/nimbleFunction_keywordProcessing.R#L1170), which shows it will create a call to [`nimble:::nodeFunctionVector`](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/R/types_nodeFxnVector.R#L7).  If you want to actually see the `newSetupCode`, here is an example of how to do so:

```{r}
library(nimble)

m <- nimbleModel( nimbleCode({a ~ dnorm(0,1)}))

nf <- nimbleFunction(
    setup = function(model, node) {},
    run = function() {
        ans <- model$calculate(node)
        return(ans)
        returnType(double())
    }
)

nf1 <- nf(m, 'a')
compiled <- compileNimble(m, nf1)

getNimbleProject(compiled$nf1)$getNimbleFunctionNFproc(compiled$nf1)$newSetupCode
```

which shows this line of `newSetupCode`:
```{r}
model_node_nodeFxnVector_includeData_TRUE_SU <- nimble:::nodeFunctionVector(model = model, 
    nodeNames = node, excludeData = FALSE, sortUnique = TRUE, 
    errorContext = "calculate(model = model, nodes = node)")
```

* **Seeing where the contents of a C++ `nodeFunctionVectorNew` are populated from R during `compileNimble`**: This is done by [`populateNodeFxnVecNew`](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/R/cppInterfaces_otherTypes.R#L119) There are two places from which this is called, corresponding to our "full interfaces" and "multi-interfaces":[`copyFromRObjectViaActiveBindings`](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/R/cppInterfaces_nimbleFunctions.R#L765) (which for a `nodeFxnVec` does not actually use active bindings, despite the function name); and [copyFromRobject](https://github.com/nimble-dev/nimble/blob/dd75a5db2086ec8c9a93f2c4d1abc2fc2e9046d1/packages/nimble/R/cppInterfaces_nimbleFunctions.R#L891)

### Suggested plan

I'm sure this won't be all right, but here is a try at outlining the steps.

- [ ] Make a version of C++ `calculate(nodeFunctionVector)` or `calculate(nodeFunctionVector$getNodes())` or `calculate(getNodes(nodeFunctionVector))` that gets dependencies first.

- [ ] Draft an extension of `nodeFunctionVector` concept to somehow indicate that dependencies need to be calculated at run-time.

### Later steps

- [ ] Move C++ version of `topologicalSort` into working branch and get it called at run-time as well.
