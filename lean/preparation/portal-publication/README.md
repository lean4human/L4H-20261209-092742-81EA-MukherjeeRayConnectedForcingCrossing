# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mukherjee–Ray Problem 5.3 on ordered coefficient crossing for connected zero forcing polynomials of trees

## Original statement

    Given an ordered pair of trees $T_1\in\mathfrak{T}_{n,p_1}$ and $T_2\in\mathfrak{T}_{n,p_2}$, is there always an integer $\ell$ with $1\le \ell\le n$ such that $Z_C(T_1,i)\le Z_C(T_2,i)$ for every integer $i$ with $1\le i\le \ell$, and $Z_C(T_1,i)\ge Z_C(T_2,i)$ for every integer $i$ with $\ell+1\le i\le n$?

## Source or original work

    Sanjay Mukherjee and Papi Ray pose Problem 5.3 in §5, printed p. 21, of On the connected zero forcing polynomial of finite trees, arXiv:2611.10985v1 (2026). The first paragraph of §4, printed p. 7, gives the connected zero forcing polynomials of the four-vertex path and star.

## Definitions and assumptions

    Here $\mathfrak{T}_{n,p}$ consists of finite simple trees with $n$ vertices and exactly $p$ degree-one vertices. The leaf counts $p_1,p_2$ may be equal or different, and the order of the trees is fixed before choosing $\ell$. The coefficient $Z_C(T,i)$ counts the $i$-element vertex subsets $S$ that induce a connected subgraph and from which every vertex can be colored. Initially only the vertices in $S$ are colored. At each step a colored vertex may color its unique uncolored neighbor.
