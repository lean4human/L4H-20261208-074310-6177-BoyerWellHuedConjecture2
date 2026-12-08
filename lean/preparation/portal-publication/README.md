# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Boyer, Kuenzel, Lyle and Pellico Conjecture 2 on well-hued graphs and balanced multipartite hosts

## Original statement

    Is the following equivalence true for every finite simple graph $G$ with $\alpha(G)>0$ and every integer $k\ge 1$?
    
    1. The graph $G$ is connected and well-hued, has sequence $(\alpha(G),2\alpha(G),\ldots,k\alpha(G))$, and has chromatic number $k$.
    2. The graph $G$ is a spanning subgraph of the complete $k$-partite graph $K_{\alpha(G),\ldots,\alpha(G)}$, with each part of size $\alpha(G)$. For every $u\in V(G)$, the graph induced by $V(G)\setminus N_G[u]$ contains no independent set of size $\alpha(G)$.

## Source or original work

    Geoffrey Boyer, Kirsti Kuenzel, Jeremy Lyle and Ryan Pellico, Well-hued graphs with first difference two, arXiv:2506.04993v1 (2025), DOI 10.48550/arXiv.2506.04993. §3, Conjecture 2, p. 10.

## Definitions and assumptions

    Write $\alpha(G)$ for the maximum size of an independent set of $G$, and $N_G[u]$ for $u$ together with its neighbors. For a vertex set $S\subseteq V(G)$, call $S$ maximal for induced $j$-colorability when $G[S]$ admits a proper coloring with at most $j$ colors and no strict superset has this property. Each superset may choose its own coloring. The graph is well-hued if, for every $j\ge 1$, all such maximal sets have the same size. The sequence in the first condition requires that size to be $j\alpha(G)$ for each $1\le j\le k$.
