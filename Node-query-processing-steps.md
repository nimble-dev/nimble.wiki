## Steps in processing various model queries about nodes.

Of particular interest are cases where a `LHSinferred` node name is provided in a `nodes` argument to a step where it might be parsed and evaluated in a `vars2...` environment.  Either `LHSinferred` names must be ensured safe or that processing path must be prevented.

### Model methods and relevance

* [`isEndNode`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L56)

Uses `expandNodeNames` and `modelDef$maps$isEndNode_byGID`.

Used once in MCMC\_configuration.

* [`getNodeType`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L79)

* [`getDeclID`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L86)

* [`getDeclInfo`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L93)

* [`getUnrolledIndicesList`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L99)

* [`getDistribution`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#114)

* [`getParamExpr`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L132)

* [`getValueExpr`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#146)

* [`isMultivariate`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L153)

* [`isDiscrete`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L173)

* [`isBinary`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L190)

* [`isStoch`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L216)

* [`isDeterm`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L233)

* [`isTruncated`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L246)

* [`isUnivariate`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L263)

* [`getDimension`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L282)

* [`getVarNames`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L307)

* [`getNodeFunctions`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L335)

* [`getNodeNames`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L344)

* [`expandNodeNames`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L391)

* [`topologicallySortNodes`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L425)

* [`getVarInfo`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L443)

* `getSymbolTable`

* `init_isDataEnv`

* `resetData`

* `setData`

* `testDataFlags`

* `isData`

* `isDataFromGraphID`

* `getDependenciesList`

* `getDependencyPathCountOneNode`

* `getDependencies`

* `getDownstream`

* `setInits`

* `checkConjugacy`

* `checkBasics`

### 
