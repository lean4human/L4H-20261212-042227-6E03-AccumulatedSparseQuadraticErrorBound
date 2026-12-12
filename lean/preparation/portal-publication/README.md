# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Accumulated sparse quadratic approximation errors for positive semidefinite contractions

## Original statement

    For each $1\leq d\leq m-1$, define
    $$\tau_d(K,x)^2=\min_{\substack{z\in\mathbb R^m\\|\operatorname{supp}(z)|\leq d}}(x-z)^\top K(x-z).$$
    The minimum is attained over vectors with at most $d$ nonzero coordinates and arbitrary real coefficients. Does the following bound hold for every pair $(K,x)$ satisfying the assumptions?
    $$\sum_{d=1}^{m-1}\tau_d(K,x)^2\leq 1$$
    The sum is empty when $m=1$.

## Source or original work

    Ekene E., A bound on accumulated PSD contractions, MathOverflow question 509794, revision 2, 2026. CC BY-SA 4.0.

## Definitions and assumptions

    Let $m$ be a positive integer. Let $K$ be a real symmetric positive semidefinite matrix on $\mathbb R^m$ satisfying $\|Ky\|_2\leq\|y\|_2$ for every $y\in\mathbb R^m$. Let $x\in\mathbb R^m$ satisfy $x_i\geq 0$, $\|x\|_2=1$, and $K_{ii}\leq x_i^2$ for every coordinate $i$.
