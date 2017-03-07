ldlt() in Eigen produces an object that has the following methods:

- ldlt().matrixL(): returns lower triangular factor
- ldlt().matrixU(): upper
- ldlt().vectorD(): diagonal elements (see below)
- ldlt().transpositionsP(): vector that implements permutation matrix P

$$ \Sigma = P^\top L D U P $$