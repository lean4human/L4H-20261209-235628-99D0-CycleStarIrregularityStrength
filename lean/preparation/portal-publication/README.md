# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Salma–Nagesh–Narahari Conjecture 3.1 on the edge irregularity strength of cycle-star graphs

## Original statement

    Let $k,n$ be natural numbers with $k\ge 8$ and $n-k\ge 1$. Let $CS_{k,n-k}$ be the graph on $n$ vertices obtained by attaching $n-k$ leaves to a single vertex of a cycle of length $k$.
    
    For a graph $G$, a labeling with bound $K$ is a map $\phi\colon V(G)\to\{1,\ldots,K\}$, where $K$ is a positive integer. It is edge-irregular if the weights $\phi(u)+\phi(v)$ of distinct edges $\{u,v\}$ are pairwise distinct. The edge irregularity strength $\operatorname{es}(G)$ is the least positive $K$ for which such a labeling exists.
    
    Prove that for every such $k,n$,
    $$
    \operatorname{es}(CS_{k,n-k})=
    \begin{cases}
    \left\lceil\dfrac{n+1}{2}\right\rceil & \text{if}\ k+1\le n\le 2k-4,\\
    n-k+2 & \text{if}\ n\ge 2k-3.
    \end{cases}
    $$

## Source or original work

    Umme Salma, H. M. Nagesh, and Narahari N., On edge irregularity strength of cycle-star graphs, arXiv:2405.12263v1 (20 May 2024). Section 3, Conjecture 3.1, p. 12 (PDF p. 12). The graph and labeling are defined in Section 1, p. 2.

## Definitions and assumptions

    The graph is simple and undirected. Edges are unordered pairs of vertices, and vertex labels may repeat.
