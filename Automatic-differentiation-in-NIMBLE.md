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