Here is a list of what works in the NIMBLE language, also known as NIMBLE's domain-specific language, also known as nimbleFunction run code:

See below for a list of ideas of what we'd like to have work in the future.

### What works now (incomplete):

* math, including vectorized arithmetic and linear algebra and scalar use of distribution functions

* calculate/simulate/getLogProb/calculateDiff in two syntaxes:
    * model$calculate(nodes)
    * calculate(model, nodes)

* Use of nodes[i], such as model$calculate(nodes[i])

* values(model, nodes), on LHS or RHS

* copy(...) (aka nimCopy)

* creation of new numeric objects via numeric, matrix, and array

   * These will eventually deprecate use of declare(X, double(2)) or declare(X, double(2, size1, size2)) or declare(X, double(2, c(size1, size2))) and setSize(X, size1, size2) or setSize(X, c(size1, size2))

* dim(X)[1]
    * this is awkwardly limited right now because dim(X) can't be used in general as an integer vector

* model variable and node access

* Recording system times

### Ideas for what we'd want to work in the future

* General vector/array creation and manipulation functions:
    * c(), cbind(), rbind(), rep(), seq(), diag(), append(), as.integer() etc.

* More complete handling of assignments with dimension mixes, particularly assignment from a scalar into an array range
    * M[ 1:10, 1:10 ] <- scalar

* Some simple calculations that are missing

** diff(), rev(), cumsum(), rowsum(), colsum()

* Use of R-like boolean vectors, such as x > 5

* Indexing via integer or boolean vectors, such as x[x > 5] or x[ c(1, 3, 4, 10), ]

* We are working on a general new nimbleList feature that subsumes these two items:
    * Refreshed support for numericLists (lists of same-type numeric objects, such as lists of matrices).  We are working on this as a more general new nimbleList feature.
    * Access to type-guaranteed cases of other R objects, such as lists or data frames.

* is.na() [I thought this was supported but CP says not], is.finite(), others?

#### Options for round() / nimRound()
A new parameter option for round() in the DSL:
- "IEC standard 60559" (rounds n.5 to the nearest *even* integer, consistent with R),
- "round 0.5 up", or
- "round 0.5 down"

#### provide standard constants in DSL
- pi
- others?

#### more math functions
- in particular, besselK from Rmath would be useful for spatial Matern covariance

### More consistent type declaration and object creation system.  See separate page on this topic.

* Modify how we specify nf argument types/dims and returnValue types/dims so more consistent with new use of numeric(), matrix(), integer(), array() and so more clear that the information is parsed and not evaluated as function calls. E.g., below is a confusing mix:

```
    rDynamicOccupancy <- nimbleFunction(
      run = function(n = integer(),
        nrep = integer(),
        psi1 = double(),
        phi = double(1),
        gamma = double(1),
        p = double(1),
        log = integer(0, default = 0)) {
        nyear <- length(p)
        ans <- matrix()   # a user naturally had written this:  ans <- double(2)
          # also note that old DSL would have had:  declare(ans, double(2))
        setSize(ans, nrep, nyear)
        ## could populate ans here, but I'm just doing this as a placeholder
        returnType(double(2))
        return(ans)
      }
      )
```


 