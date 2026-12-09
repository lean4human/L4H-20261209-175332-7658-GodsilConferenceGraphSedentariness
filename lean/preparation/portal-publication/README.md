# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Godsil’s conference-graph question on quantum-walk return probabilities

## Original statement

    Let $G$ be a conference graph on $n=4m+1$ vertices, where $m$ is a positive integer, and let $A$ be its adjacency matrix. For each vertex $u$, the continuous-time quantum walk has return probability
    $$
    p_u(t)=M(t)_{u,u}=\left|\bigl[\exp(itA)\bigr]_{u,u}\right|^2,\qquad t\in\mathbb R.
    $$
    Godsil asks whether these diagonal entries are bounded away from zero. Determine their sharp lower bounds by establishing the following classification for every such graph and vertex.
    
    - If $n$ is a perfect square, then $p_u(t)\ge 1/n^2$ for every real $t$, and equality holds at some $t>0$.
    - If $n$ is not a perfect square, then $p_u(t)\ge 0$ for every real $t$. For every real $\varepsilon>0$ there is a $t>0$ with $p_u(t)<\varepsilon$.
    
    For the bound across graph orders, show that for each real $c>0$ there is a natural number $N$ such that, for every such graph of order $n\ge N$ and every vertex $u$, some $t>0$ satisfies $p_u(t)<c$.

## Source or original work

    Chris Godsil, Sedentary Quantum Walks, arXiv:1710.11192v1 (2017). §13 “Questions?”, p. 20, opening paragraph. TeX source conemix.tex, lines 1037–1038.

## Definitions and assumptions

    A conference graph here is a finite simple graph with strongly regular parameters $(4m+1,2m,m-1,m)$ for $m\ge1$. It has $4m+1$ vertices and degree $2m$ at every vertex. Adjacent pairs have $m-1$ common neighbours, and distinct nonadjacent pairs have $m$.
