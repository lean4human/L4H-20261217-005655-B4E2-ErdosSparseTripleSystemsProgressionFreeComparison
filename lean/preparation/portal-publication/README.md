# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős’s arithmetic progression comparison for the Brown–Erdős–Sós problem

## Original statement

    Does $\operatorname{ex}_3(n,\mathcal{F}_k)\asymp_k n\,r_{k-3}(n)$ hold as $n\to\infty$ for every $k\geq 6$? Equivalently, for each such $k$, determine whether there are constants $c_1,c_2>0$ and an integer $N$ for which the following inequalities hold for all $n\geq N$.
    
    $$c_1 n\,r_{k-3}(n)\leq \operatorname{ex}_3(n,\mathcal{F}_k)\leq c_2 n\,r_{k-3}(n)$$

## Source or original work

    Paul Erdős, Problems and results in combinatorial number theory (1975), Section I, page 300, equation (8). Also recorded under Erdős Problems 1178.

## Definitions and assumptions

    Fix an integer $k\geq 6$. Let $\mathcal{F}_k$ be the family of all simple three-uniform hypergraphs with exactly $k$ vertices and $k-3$ distinct edges. Isolated vertices are allowed. Write $\operatorname{ex}_3(n,\mathcal{F}_k)$ for the maximum number of edges in an $n$-vertex simple three-uniform hypergraph with no member of $\mathcal{F}_k$ as a subhypergraph. Let $r_\ell(n)$ be the largest size of a subset of $\{1,\ldots,n\}$ containing no $\ell$-term arithmetic progression with positive common difference.
