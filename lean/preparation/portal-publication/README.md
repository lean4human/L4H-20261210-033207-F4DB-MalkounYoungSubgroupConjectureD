# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Malkoun’s Young subgroup inequality (Conjecture D)

## Original statement

    Let $n$ be a nonnegative integer and let $\sim_1,\sim_2$ be two equivalence relations on $[n]=\{1,\ldots,n\}$. For $j=1,2$, let $P_j$ be the group of all permutations $\sigma$ of $[n]$ such that $\sigma(i)\sim_j i$ for every $i\in[n]$. For a complex Hermitian positive semidefinite $n\times n$ matrix $H$, define
    
    $$f_{\sim_1,\sim_2}(H)=\sum_{\sigma_1\in P_1}\sum_{\sigma_2\in P_2}\prod_{i=1}^n H_{\sigma_1(i),\sigma_2(i)}.$$
    
    Does the following inequality hold for every such choice of data?
    
    $$\operatorname{Re}\bigl(f_{\sim_1,\sim_2}(H)\bigr)\ge |P_1\cap P_2|\prod_{i=1}^n H_{ii}.$$

## Source or original work

    Joseph Malkoun, Finite graphs and configurations of points, arXiv:2508.13472v3 (2026). §4, Conjecture D, printed p. 10 (PDF p. 10). The definition of the groups begins on p. 9.

## Definitions and assumptions

    The diagonal entries $H_{ii}$ are real by Hermitian symmetry. For $n=0$, the index set is empty, each group consists of the identity permutation, and each empty product equals $1$.
