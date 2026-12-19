# Summary

This repository contains all the data and code needed to reproduce the
figures of the GChron manuscript entitled "A physics-based algorithm for geochronology by LA-ICP-MS".

## Repository structure

1. [`manuscript`](manuscript): LaTeX source code for the manuscript

2. [`code`](code): Julia and R scripts to reproduce the figures

3. [`figures`](figures): The output of `code`

4. [`data`](data): Raw mass spectrometer data needed to reproduce figures 7 and 8 of the manuscript

## Prerequisites

1. [LaTeX](https://www.latex-project.org)

2. [Julia](https://julialang.org)

3. [R](https://www.r-project.org)

4. [KJ](https://github.com/pvermees/KJ.jl) version 0.9.0.

5. [IsoplotR](https://CRAN.R-project.org/package=IsoplotR) version 7.2 or higher.

## Instructions

1. At the Julia REPL:

```
using KJ
include("code/main.jl")
```

2. At the R console:

```
library(IsoplotR)
source("code/main.R")
```

3. Using LaTeX:

```
cd manuscript
pdflatex manuscript.tex
cd ..
```