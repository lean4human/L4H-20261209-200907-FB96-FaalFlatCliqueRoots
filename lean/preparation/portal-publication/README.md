# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Clique roots of 2-connected flat graphs (Teimoori Faal, Conjecture 1)

## Original statement

    For every finite simple undirected graph $G$ that is 2-connected, $K_5$-free, flat, and has no isolated triangles, is every complex zero of its clique polynomial $C(G,x)$ real, with $-1$ a root of multiplicity exactly two?

## Source or original work

    Hossein Teimoori Faal, On Clique Roots of Flat Graphs, arXiv:2112.09721v1 (17 December 2021), DOI 10.48550/arXiv.2112.09721. Section 4, Conjecture 1, p. 6. See Equation (1) on p. 1, Definition 2.2 on p. 4, and Definition 4.1 on p. 6.

## Definitions and assumptions

    A graph is 2-connected if it has at least three vertices, is connected, and remains connected after deletion of any one vertex. It is $K_5$-free if it contains no clique of size five. It is flat if each edge belongs to at most two triangles. A triangle is isolated if its three vertices have no common neighbor.
    
    For each $k$, let $c_k(G)$ be the number of $k$-vertex cliques, with $c_0(G)=1$ for the empty clique. Write $\omega(G)$ for the clique number. The clique polynomial is
    $$C(G,x)=\sum_{k=0}^{\omega(G)} c_k(G)x^k.$$
