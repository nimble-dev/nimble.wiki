Basic idea is to have a way for a user to see the methods and Rmethods of a nf. (I raised this on Monday.)

As seen here, there is no obvious way for a user to realize that $run exists.

Perry suggests creation of
getMethods(Cmcmc) or getNimbleMethods(Cmcmc)

==== Example ==============================================================================

> Cmcmc
Derived CnimbleFunctionBase object created by buildNimbleFxnInterface for nimbleFunction with class nfRefClass_nimble32
> ls(Cmcmc)
 [1] "compiledNodeFun"                "cppCopyTypes"                  
 [3] "cppNames"                       "dll"                           
 [5] "initFields"                     "initialize"                    
 [7] "initialize#CnimbleFunctionBase" "lookupSymbol"                  
 [9] "mvSamples"                      "mvSamples2"                    
[11] "mvSaved"                        "my_initializeModel"            
[13] "neededObjects"                  "nimbleProject"                 
[15] "Robject"                        "samplerFunctions"              
[17] "setRobject"                     "show"                          
[19] "thin"                           "thin2"                         
> Cmcmc$run
Class method definition for method run()
function (niter, reset = TRUE, simulateAll = FALSE) 
{
    ans <- .Call("CALL_nfRefClass_nimble32_operator_oP_cP", niter, 
        reset, simulateAll, .basePtr)
    ans <- invisible(NULL)
    ans
}
<environment: 0x68762a8>