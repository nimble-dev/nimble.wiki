This note provides design ideas for adding some data structures to the DSL.

### Needs

A fully flexible R-like list class is not envisioned.  The nimble compiler needs static types and avoids run-time named element lookups.

There are two distinct needs:

1. A data structure with statically typed, fixed-name elements. This would be like a list with guaranteed elements 'a' that is a matrix and 'b' that is a vector.  Potentially element types could be other such data structures, nimbleFunctions, or modelValues.  Potentially element definitions could be inherited, like class member data declarations.

2. A data structure of dynamic size but elements all of the same type. Types could be as flexible as above.  This would be a generalization of the non-updated numericLists, where one could have a list of arbitrary length with every element the same numeric type (e.g. double matrix).

Tentatively I am calling idea 1 a "nimbleList" and idea 2 a "nimbleSameList", although that name is terrible.  "nimbleVector" sounds too much like a numeric vector.  "nimbleStruct" could make sense for either one, as could "nimbleList".  The first idea seems more generally R-list-like, so I leaned towards nimbleList for that.  Any ideas for the second one?

1. "nimbleStruct", and 2. "nimbleList" seems to make sense to me.  -DT

### Semantics

Here is a start on design of the nimbleList idea.  Many aspects of the nimbleSameList idea would be the same.

 * A definition would be like `myListType <- nimbleList(a = double(2), b = double(1))`.  As for modelValues, this could be done in R's global environment or in setup code of a nimbleFunction.
 * Perhaps we should revisit, and revamp, our syntax for type declarations, in function returnType(), runtime argument types, and modelValues specifications, before tackling this? -DT
 * Creating an object would be like `myList <- myListType$new()` or `myList <- myListType$new(a = myExistingMatrix)`
 * Unlike nimbleFunctions, nimbleLists could be dynamically created in run code and handled as arguments or return values from nimbleFunctions.
 * Only *instances* of nimbleLists (and nimbleStructs) could be dynamically created, and passed around, right?  The definition, `myListType <- nimbleList(...)` would still have to exist in setup, right? -DT
 * Access to elements would be R-list-like, `myList$a` or `myList[['a']]`, although the latter is a bit unnecessary since the element name could not be dynamic.  i.e. `myList[[ elementName ]]` would not be allowed.
 * In C++ all passing would be by reference.  Copying would be explicit, e.g. `myList2 <- myListType$new(myList)` and/or `myList2 <- myList$copy()`.
 * nimble compiler processing would be a lot like that for nimbleFunctions.  In some cases steps for nimbleFunctions can be abstracted to work for both, and in other cases there would be similar processing flows with different details.
 * In C++ a major difference from nimbleFunctions is that objects would only be created by `new`, with memory managed by a lightweight smart pointer system.  When nothing points to an object, it will be deleted from memory.  We avoid this with nimbleFunctions because currently there is always one unique place where a nimbleFunction is originally and permanently owned.  That would not be the case with nimbleLists.
 * For needs like return objects from optim() or eigen(), we would predefine some nimbleList types.