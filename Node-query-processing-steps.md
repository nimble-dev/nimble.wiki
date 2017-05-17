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

* Circuitous: `expandNodeNames`  goes to graphIDs and back to names.  `getDeclInfo` goes to `getDeclID` which goes back to graphIDs in order to declIDs

#### [`getParamExpr`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L132)



#### [`getValueExpr`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#146)

#### [`isMultivariate`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L153)

* Uses `expandNodeNames` | `getDistribution`

* This and several others are circuitous (back and forth between graphIDs and names multiple times)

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

* Previous: Uses `isDataFromGraphID(modelDef$maps$graphIDs)` twice (note this is on all `graphIDs`)

* Previous: Uses `expandNodeNames(modelDef$maps$graphID_2_nodeName[validValues],...)`

* New (fixIssue340): filters out `LHSinferred` types from the begining. Uses new `expandNodeNamesFromGraphIDs` to avoid ID -> name -> ID -> name where the middle "name -> ID" could break from a LHSinferred node.

#### [`expandNodeNames`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L391)

* Uses `modelDef$nodeName2GraphIDs` | `modelDef$maps$elementNames[graphID]`,  `modelDef$maps$graphID_2_nodeName[graphID]`

* Will not get vertexIDs, so will not return vertex names, hence will not return LHSinferred names.

#### [`topologicallySortNodes`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L425)

* Uses `expandNodeNames(..., returnType = 'ids') ` | `expandNodeNames` (not a typo)

#### [`getVarInfo`](https://github.com/nimble-dev/nimble/blob/ab11691f8906d7c93e1ac02267092baeeb9ffe66/packages/nimble/R/BUGS_model.R#L443)

#### `getSymbolTable`

#### `init_isDataEnv`

#### `resetData`

#### `setData`

#### `testDataFlags`

* Uses `getNodeNames()` | `eval(parse(...), envir = isDataEnv)`

#### `isData`

* Uses `modelDef$nodeName2GraphIDs` | `isDataFromGraphID`

* This is safe because no vertexIDs (hence no LHSinferred nodes) are passed to `isDataFromGraphID`

#### `isDataFromGraphID`

* Uses `modelDef$maps$graphID_2_nodeName` | `eval(parse(...), envir = isDataEnv)`, so cannot accept a vertex name such as a split LHSinferred name.

#### `getDependenciesList` provides access to `modelDef$maps$edgesFrom2To`, sorted and/or named ####

* Uses `modelDef$maps$graphID_2_nodeName`

* Should be safe.

* No longer used anywhere, so could be deprecated.

#### `getDependencyPathCountOneNode`

* Uses `modelDef$nodeName2GraphIDs` | `modelDef$maps$nimbleGraph$getDependencyPathCountOneNode`

* Should be safe because latter function dives into C++ `getDependencyPathCountOneNode`, which should handle any index.

* Used only from `conjugacyRelationshipsClass::checkConjugacy`

#### `getDependencies`

* Uses `modelDef$nodeName2GraphIDs` | `modelDef$maps$elementID_2_vertexID` | `modelDef$maps$nimbleGraph$getDependencies` | `modelDef$maps$types`, `isDataFromGraphID`, `modelDef$nodeName2GraphIDs(modelDef$maps$graphID_2_nodeName[depIDs]`, `modelDef$maps$elementNames`, `modelDef$maps$nodeNames`

#### `getDownstream`

#### `setInits`

#### `checkConjugacy`

#### `checkBasics`

### Underlying `modelDef` methods and data used by above

#### `nodeName2GraphIDs` returns either graphIDs (nodeFunctions and RHSonly) (if `nodeFunctionID == TRUE`) or elementIDs.

* Calls `parseEval...` steps so cannot take LHSinferred names as input.

* Uses `maps$vars2GraphID_functions_and_RHSonly` or `maps$vars2ID_elements`, so returns either graphIDs or elementIDs (not vertexIDs)
