# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Reyes–Dalfó–Fiol Conjecture 3.3 on Successive Laplacian Layer Maxima of Token Graphs

## Original statement

    For a finite simple undirected graph $G$ on $n$ vertices, let $F_j(G)$ be its $j$-token graph. Its vertices are the $j$-element subsets of $V(G)$. Two subsets are adjacent if one is obtained from the other by moving a token along an edge of $G$ to an unoccupied vertex. In particular, $F_0(G)$ has one vertex, the empty subset.
    
    Let $\operatorname{Sp}_j(G)$ be the eigenvalue multiset of the real Laplacian $D-A$ of $F_j(G)$, where $D$ is its diagonal degree matrix and $A$ its adjacency matrix. For each $1\le j\le\lfloor n/2\rfloor$, set
    $$
    \Delta_j(G)=\operatorname{Sp}_j(G)-\operatorname{Sp}_{j-1}(G),\qquad
    \rho_j(G)=\max\Delta_j(G).
    $$
    The difference subtracts the multiplicities of each eigenvalue. Each $\Delta_j(G)$ is nonempty in this range.
    
    Is it true that for every such $G$ and every integer $k$ with $1\le k<\lfloor n/2\rfloor$,
    $$
    \rho_k(G)\le\rho_{k+1}(G)?
    $$

## Source or original work

    M. A. Reyes, C. Dalfó, and M. A. Fiol, On the spectra and spectral radii of token graphs, arXiv:2310.16929v1 (25 October 2023). §3, Conjecture 3.3, printed and PDF p. 9. The k-spectral radius is defined in Definition 3.1 on p. 8.

## Definitions and assumptions

    $G$ is a finite simple undirected graph on $n$ vertices. The successive comparison is taken at every integer $k$ with $1\le k<\lfloor n/2\rfloor$.
