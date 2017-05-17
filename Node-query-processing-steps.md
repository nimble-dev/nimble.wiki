## Steps in processing various model queries about nodes.

Of particular interest are cases where a `LHSinferred` node name is provided in a `nodes` argument to a step where it might be parsed and evaluated in a `vars2...` environment.  Either `LHSinferred` names must be ensured safe or that processing path must be prevented.

### Model methods and relevance

Notes include which other major methods, or `modelDef` or `modelDef$maps` data or methods, are used.

#### [`isEndNode`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L56)

* Uses `expandNodeNames(...returnType = 'ids')` | `modelDef$maps$isEndNode_byGID`.

#### [`getNodeType`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L79)

* Uses `modelDef$nodeName2GraphIDs`

#### [`getDeclID`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L86)

* Uses `modelDef$nodeName2GraphIDs`

#### [`getDeclInfo`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L93)

#### [`getUnrolledIndicesList`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L99)

#### [`getDistribution`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#114)

* Uses `expandNodeNames` | `getDeclnfo`

#### [`getParamExpr`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L132)


#### [`getValueExpr`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#146)

#### [`isMultivariate`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L153)

* Uses `expandNodeNames` | `getDistribution`

#### [`isDiscrete`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L173)



#### [`isBinary`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L190)

* Uses `expandNodeNames` | `getDistribution`, `getParamExpr`


#### [`isStoch`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L216)

* Uses `expandNodeNames` | `getNodeType`

#### [`isDeterm`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L233)


#### [`isTruncated`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L246)

* Uses `expandNodeNames` | `getDeclnfo`

#### [`isUnivariate`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L263)

* Uses `expandNodeNames` | `getDistribution`

#### [`getDimension`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L282)

#### [`getVarNames`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L307)

#### [`getNodeFunctions`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L335)

* Uses `modelDef$nodeName2GraphIDs` | `modelDef$graphIDs2indexedNodeInfo`

#### [`getNodeNames`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L344)

* Uses `isDataFromGraphID(modelDef$maps$graphIDs)` twice (note this is on all `graphIDs`)

* Uses `expandNodeNames(modelDef$maps$graphID_2_nodeName[validValues],...)`

#### [`expandNodeNames`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L391)

* Uses `modelDef$nodeName2GraphIDs` | `modelDef$maps$elementNames[graphID]`,  `modelDef$maps$graphID_2_nodeName[graphID]`

#### [`topologicallySortNodes`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L425)

* Uses `expandNodeNames(..., returnType = 'ids') ` | `expandNodeNames`

#### [`getVarInfo`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L443)

#### `getSymbolTable`

#### `init_isDataEnv`

#### `resetData`

#### `setData`

#### `testDataFlags`

* Uses `getNodeNames()` | `eval(parse(...), envir = isDataEnv)`

#### `isData`

* Uses `modelDef$nodeName2GraphIDs` | `isDataFromGraphID`

#### `isDataFromGraphID`

* Uses `modelDef$maps$graphID_2_nodeName` | `eval(parse(...), envir = isDataEnv)`

#### `getDependenciesList`

* Uses `modelDef$maps$graphID_2_nodeName`

#### `getDependencyPathCountOneNode`

* Uses `modelDef$nodeName2GraphIDs` | `modelDef$maps$nimbleGraph$getDependencyPathCountOneNode`

#### `getDependencies`

* Uses `modelDef$nodeName2GraphIDs` | `modelDef$maps$elementID_2_vertexID` | `modelDef$maps$nimbleGraph$getDependencies` | `modelDef$maps$types`, `isDataFromGraphID`, `modelDef$nodeName2GraphIDs(modelDef$maps$graphID_2_nodeName[depIDs]`, `modelDef$maps$elementNames`, `modelDef$maps$nodeNames`

#### `getDownstream`

#### `setInits`

#### `checkConjugacy`

#### `checkBasics`

### Underlying `modelDef` methods and data used by above

#### `nodeName2GraphIDs` returns either graphIDs (nodeFunctions and RHSonly) (if `nodeFunctionID == TRUE`) or elementIDs.

This uses `parseEval...` steps so cannot take LHSinferred names.
