* Incorrect object passed to compileNimble.
* Problems in size processing such as when nDim is not filled in.
* Problems during graph construction due to errors in BUGS code, leading to problems in fromEdges and to Edges.
* Reusing a variable name with a different type in the DSL.
* Multiple declarations of the same node name in BUGS code

* Use of a 1x1 matrix in a scalar math operation. This fails with an inscrutable compilation error in compileNimble:
```
    dmnorm_mdr <- nimbleFunction(
      run = function( x = double(1), mn = double(1), Q = double(2), 
                  Qevecs = double(2), Qevals = double(1),
                  tausq = double(0, default = 1),
                  log = integer(0, default = 0)) {
    
      returnType(double(0))
    
      N <- length(Qevals)
      logDet <- -0.5*(N-1)*log(tausq) + 0.5*sum(log(Qevals[1:(N-1)]))
      logExp <- -0.5*(1/tausq)*t(x - mn)%*%Q%*%(x - mn)  #### 1x1 MATRIX RESULT
    #### NEED TO USE logExp[1,1] IN NEXT TWO LINES #####
      if(log){ return( -0.5*(N-1)*log(2*3.141593) + logDet + logExp) }
      else{ return(exp( -0.5*(N-1)*log(2*3.141593) + logDet + logExp)) }
     }
    )
```

* if statements not allowed within for loops
```
code <- nimbleCode({
  for(t in 1:T) {  
      omega[t] ~ dexp(lambda[t]*lambda[t]/2)
      if(t < 4) {  
          lambda[t]~dgamma(1,1)
      } else  lambda[t] ~ dgamma(1, rate = sigma) 
  }
})
m = nimbleModel(code)
Error in t < 4 : 
  comparison (3) is possible only for atomic and list types
```

* missing {} brackets for loop body result in an indexed expression outside a loop, and the error msg does not highlight the line on which the problem occurs.

```
schoolsCode <- nimbleCode({
    tau ~ dunif(0, 50)
    for(i in 1:K) 
        y[i] ~ dnorm(mu + theta[i], sd = sigma[i])
    theta[i] ~ dnorm(0, sd = tau)
    mu ~ dflat()
})

schoolsModel <- nimbleModel(schoolsCode, constants = list(K=8))
```

* misplaced use of an index:
```
code <- nimbleCode({
  for(i in 1:n) {
     y[i] ~ dnorm(mu[i], 1)
  } 
  for(j in 1:n) {
     mu[i] ~ dnorm(0,1)
  }
})
```
gives error like this:
```
running calculate on model (any error reports that follow may simply reflect missing values in model variables) ... Error in envRefInferField(x, what, getClass(class(x)), selfEnv) : 
  ‘i’ is not a valid field or method name for reference class “code_modelClass_UID_3_UID_4”

checking model sizes and dimensions...Error in envRefInferField(x, what, getClass(class(x)), selfEnv) : 
  ‘i’ is not a valid field or method name for reference class “code_modelClass_UID_3_UID_4”
```

* use of a user-defined distribution that doesn't start with 'd' gives this:

```
> m = nimbleModel(code1)
defining model...
Registering the following user-provided distributions: myexp .
Error in FUN(X[[i]], ...) : 
  checkDistributionFunctions: expecting 'n' as the first argument for the simulation function for myexp.
```

* incorrect/unknown node names used:

```
code = nimbleCode({
    for(i in 1:5)
        y[i] ~ dnorm(0,1)
})

m = nimbleModel(code, inits=list(y=1:5))
cm = compileNimble(m)
fg = nimbleFunction(
    setup = function(model, node){},
    run = function(i = double(0)) {
        returnType(double(0))
        out = model[['y']][i]  # should be 'y[1:5]' so compilation fails
        model[['y']][i] <<- 7
        return(out)
    })

f= fg(m, 'y')

cf=compileNimble(f, project = m)
```

* Forgetting to compile model:
```
nf = nimbleFunction(
    setup = function(model, node) {},
    run = function() {
        returnType(double(0))
        return(model[[node]])
    })

c1 = nimbleCode({
    x ~ dnorm(0,1)
})

m1 = nimbleModel(c1)

rnf = nf(m1, 'x')
cnf = compileNimble(rnf)

# compiling... this may take a minute. Use 'showCompilerOutput = TRUE'
to see C++ compiler details.
# Error in Cmodel$.basePtr : $ operator not defined for this S4 class
```