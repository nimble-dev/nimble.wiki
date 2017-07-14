* reflective sampler (as of 0.6-2 with new getBounds functionality) dynamically checks bounds at every call even if bounds are static; could possibly check on whether it's static in setup

* Rob Weiss at UCLA biostats suggested allowing dpois and dbinom to compute density for non-integer values - apparently this is useful as a trick in certain circumstances for specifying a prior. However, since we are using Rmath for dpois() and dbinom(), not clear how easy this would be.

* detect conjugacy with dunif(0,1) prior and dbinom/dbern dependents; will need to deal with knowing 0 and 1 are constants.

* detect conjugacy for dcat/ddirch pair where dcat is a multinomial sample of size 1

* BUGS biops example wants to have ddirch(c(1,0,0,0)) and ddirch(c(1,1,0,0)). Our rdirch currently returns NaN if there are zeroes in the param vector.