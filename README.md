# CuBatch

## Introduction

CuBatch is a graphical user interface based on the Matlab environment that can be employed for the analysis and the handling of the most disparate types of data. 

It includes various methods and algorithms for both multi-way and classical data analysis in different domains: curve resolution, exploratory analysis and regression. In CuBatch, 10 different models are available (namely: PCA, OPA, IV-PCA, PLS, OPA3D, nPLS, PARAFAC, PARAFAC2, Tucker, and IV-Tucker) and various types of analysis and validation are accessible: cross-validation, test-set validation, jack-knifing and bootstrapping. 

Moreover, it is intuitive and provides results as graphical outputs with numerous options and possibilities. CuBatch is not meant to be exhaustive with respect to the methods but implements an open architecture allowing custom extensions.

Several reference data sets suitable for learning and familiarizing with this interface and an extensive help (for the user and for the programmer) in html format are also part of the package.

CuBatch may be seen as a general tool, the use of which can be fruitful for both academic and industrial purposes.

> **Associated paper**

> Gourvénec, S.; Tomasi, G.; Durvillec, C.; Di Crescenzo, E.; Saby, C.A.; Massarta, D.L.; Bro, R.; Oppenheim, G. CuBatch, a MATLAB<sup>®</sup> interface for n-mode data analysis. *Chemometrics and Intelligent Laboratory Systems* 2005, *77* (1-2), 122-130. DOI: <https://doi.org/10.1016/j.chemolab.2004.01.027>
>
> Please cite our work if you use this tool.

> [!IMPORTANT]
> 
> Minimum software requirements:
> - MatLab 5.3
> - N-way toolbox 2.01  (included in CuBatch)
> - Netscape 4.7/IE 5.0 (for the help)
    

## Release notes

### V 2_01

Suggested configuration:
   - MatLab 6.5
   - NetScape 6.1/IE 6.0

Known problems:
- When using NetScape 7.0 as default browser and MatLab 6.5, the help menus may not work adequately. The problem is connected to the interface between MatLab and NetScape
- If one uses NetScape 4.7 some figures may be misplaced in the user-help
      
### V 2_1
- Release including several minor changes and fixes for Matlab 7.12 (R2011a)' By Assaf B. Spanier