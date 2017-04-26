Steps in processing an "RCfunction", which is a simple nimbleFunction (no setup code) or a method of a nimbleFunction class.

These steps are in the [process](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/RCfunction_compile.R#L135) method of `RCfunProcessing`.

* [`matchKeywords`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/RCfunction_compile.R#L293) ("Keyword processing step 1"): fills and order arguments.  
  
    * [`matchKeywords_recurse`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/nimbleFunction_keywordProcessing.R#L1635) walks the parse tree.

    * [`matchFunctions`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/nimbleFunction_keywordProcessing.R#L898) contains the prototypes for matching.

    * Note: For a nimbleFunction class, keyword processing is invoked in a separate step. 

* [`processKeywords`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/RCfunction_compile.R#L290) ("Keyword processing step 2"): Creates new setup code and setup outputs, and optionally modifies a call.  

    * [`processKeywords_recurse`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/nimbleFunction_keywordProcessing.R#L1048) walks the parse tree.

    * [`keywordList`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/nimbleFunction_keywordProcessing.R#L834) maps keywords to instances of [`keywordInfoClass`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/nimbleFunction_keywordProcessing.R#L8).

* [`setupSymbolTables`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/RCfunction_compile.R#L47): Initialize local symbol table from arguments and set up `returnSymbol`.

* [convert](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/RCfunction_compile.R#L167) the body (code) to [`exprClass`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/genCpp_exprClass.R#L12) objects (bidirectional syntax tree for later processing)

Most of the following steps have a dedicated "genCpp_XYZ.R" file.

* [`exprClasses_processSpecificCalls`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/genCpp_processSpecificCalls.R#L54): (mostly) lightweight processing based on call names, such as changing the name.

    * [`specificHandlers`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/genCpp_processSpecificCalls.R#L32) is a list of R function names (to process the call) indexed by DSL function name.

* [`exprClasses_buildInterms`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/genCpp_buildIntermediates.R#L16) : Vestigial step to insert intermediates (temporaries).  

* [`exprClasses_initSizes`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/genCpp_initSizes.R#L83) initialize `typeEnv` with types from arguments and return type.

* [`exprClasses_setSizes`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/genCpp_sizeProcessing.R#L103) ("size processing"): 

    * annotate syntax tree with dimensionality, type, and eigenizability (["yes"|"no"|"maybe"]).
    * generate intermediates and run-time checks (asserts) for later insertion
    * populates symbol table (`newLocalSymbolTable`) with local variables.  

* [`exprClasses_insertAssertions`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/genCpp_insertAssertions.R#L14) Adds "assertions" (misnamed) collected during size processing to AST.

* [`exprClasses_labelForEigenization`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/genCpp_eigenization.R#L23) Inserts an `eigenize(x)` node in the AST around each node (line) `x` to be eigenized.
 
* [`exprClasses_eigenize`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/genCpp_eigenization.R#L211) ("eigenization") Add `Eigen::Map<>`s, initialization code, and AST changes for Eigen.

* [`exprClasses_liftMaps`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/genCpp_liftMaps.R#L7) Handle maps (slices) that will be implement in C++ `NimArr<>`s, not Eigen.

Note: C++ generation is done from some kind of ["cppDef"](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/cppDefs_core.R#L8) object, which contains the AST, using [`nimGenerateCpp`](https://github.com/nimble-dev/nimble/blob/07a4206c26e674e2f3bb97cf53ed9c41461409fc/packages/nimble/R/genCpp_generateCpp.R#L82).
