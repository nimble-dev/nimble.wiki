We have a rough first version of generating C++ to use CppAD to obtain automatic derivatives from nimbleFunctions. 

Here is how to try it:

Install NIMBLE from the AD branch.

You need to install CppAD on your own.  It's not in our repo yet.  To do so:

1. Download CppAD from https://www.coin-or.org/CppAD/Doc/install.htm
2. Unpack using "tar -xvzf [downloaded file name]"
3. Go into the unpacked directory and "mkdir build". 
4. Go into build: "cd build"
5. Make sure you have cmake installed.  On OS X I installed via homebrew (which you can install using the shell line provided at their web site) and then "brew install cmake"
6. From the build directory, do "cmake .."
You do not need to do the "make install" step, although I guess you could.

In NIMBLE, you will need to do
nimbleOptions(CppAD_directory = PATH_TO_CPPAD)
where PATH_TO_CPPAD should be a fully pathed character string to the directory that contains the cppad directory (typically cppad-2017XXXX) where XXXX is the date you downloaded it.

Then try this example:

```{r}
nf <- nimbleFunction(
    name = 'ADtestFunction',
    setup = function(){},
    run = function(x = double(0), z = double(1, 3)) {
        y <- 3.5 * x + 1 + 0.5 * sum(z[1:2])
        w <- z + 1
        returnType(double())
        return(y)
    },
    enableDerivs = TRUE
)

nf1 <- nf()
cnf1 <- compileNimble(nf1)
x <- 1.5
z <- 0.5 + 1:3
cnf1$run(x, z)
cnf1$run_gradient(x, z)
```

## Discussion of eventual usage(s)

### How do we want derivatives to be called from R or nimbleFunctions?

Some initial ideas:

First issue is how to ask for different (multiple) orders of derivatives

```{r}
y <- foo(x, derivs = c(0, 1, 2)) ## return a nimbleList of 0th, 1st, and 2nd order derivatives
                                 ## This implies a deriv-enabled nimbleFunction automatically gets a "derivs" argument
## Potential confusion:
y[[1]] ## would be 0th order derivs
y[[2]] ## would be 1st order derivs
## but could be named
y[['value']]
y[['gradient']]
y[['hessian']] ## or other naming ideas

y <- derivs(foo(x), order = c(0, 1, 2)) ## This adds a call layer to the syntax but doesn't mess with foo's arguments
## similar issues/ideas on using y as above
```

Another set of issues is about naming which arguments one wants derivatives with respect to.

```{r}
y <- derivs(foo(x, a, b), order = c(0, 2), args = c('x', 'a[2]'))
## I'm assuming x is scalar but a is vector.  This raises all our familiar issues: writing a[2] as code, or character, and converting the meaning of 'a[2]' to a[2].
```

### What about from model$calculate?

Similar issues to above will come up for model$calculate:

```{r}
logProb <- model$calculate(nodes, derivs = c(1, 2))
## but now information variables should established in setup code
logProb <- model$calculate(nodes, derivs = c(1), args = subsetOfNodes)
```

Or if we go with the extra call layer above, then should it be:
```{r}
logProb <- derivs(model$calculate(nodes), order = c(1, 2), args = subsetOfNodes)
```