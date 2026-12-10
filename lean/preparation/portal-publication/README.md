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

## Source attribution

Authors: M. A. Reyes, C. Dalfó, M. A. Fiol

Location: §3, Conjecture 3.3, printed and PDF p. 9. The k-spectral radius is defined in Definition 3.1 on p. 8.

Reyes, Dalfó, and Fiol posed the monotonicity conjecture in 2023. The fixed TrureTuring formalization gives a complete refutation using the connected four-vertex star. Its archive credits Dongsheng Wei for the star and two-token cycle spectral ingredients.

Previous manuscript commit: `abae46f84f057f75db439507f76c7dc96571eb9b`

## 中文题面

设 $G$ 是有 $n$ 个顶点的有限无向简单图，记 $F_j(G)$ 为它的 $j$-代币图。其顶点是 $V(G)$ 的所有 $j$ 元子集。若能将一个代币沿 $G$ 的一条边移到空顶点，使一个子集变成另一个，则这两个子集相邻。特别地，$F_0(G)$ 的唯一顶点是空集。

记 $\operatorname{Sp}_j(G)$ 为 $F_j(G)$ 的实拉普拉斯矩阵 $D-A$ 的特征值多重集，其中 $D$ 是度对角矩阵，$A$ 是邻接矩阵。对每个 $1\le j\le\lfloor n/2\rfloor$，令
$$
\Delta_j(G)=\operatorname{Sp}_j(G)-\operatorname{Sp}_{j-1}(G),\qquad
\rho_j(G)=\max\Delta_j(G).
$$
这里的差按每个特征值的重数相减。在上述范围内，每个 $\Delta_j(G)$ 都非空。

对每个这样的 $G$ 和每个满足 $1\le k<\lfloor n/2\rfloor$ 的整数 $k$，是否都有
$$
\rho_k(G)\le\rho_{k+1}(G)?
$$
