# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Yu–Oh conjecture on the metric-adjusted skew information constant

## Original statement

    For every regular normalized symmetric operator monotone function $f$, define 
    
    $$F_f(x)=\frac{1}{2f(x)}\left(1+x-\frac{f(0)(1-x)^2}{2f(x)}\right)\quad (x\ge 0),\qquad \lambda_f=\min_{x\ge 0}F_f(x).$$
    
    Is it always true that $\lambda_f=\min\{1,1/(4f(0))\}$? Equivalently, is $\min\{1,1/(4f(0))\}$ the least element of $\{F_f(x):x\ge 0\}$ for every such $f$?

## Source or original work

    Sixia Yu and C. H. Oh, Robertson-Schrödinger Uncertainty Relation Refined by Skew Information, arXiv:1303.6404v1 (26 March 2013). Page 5, Appendix 2, Range of λ_f. Equation (A.5) defines F. The paragraph beginning “We note that” states the conjecture in the sentence beginning “Numerical evidences show”. The hypotheses are given on page 4 after Eq. (20).

## Definitions and assumptions

    Let $f:[0,\infty)\to[0,\infty)$. For complex Hermitian matrices $A,B$ of the same size, in every finite dimension, $0\le A\le B$ in the Loewner order implies $f(A)\le f(B)$, where $f(A)$ and $f(B)$ are defined by spectral functional calculus. Assume $xf(1/x)=f(x)$ for every $x>0$, $f(1)=1$, and $f(0)>0$.
