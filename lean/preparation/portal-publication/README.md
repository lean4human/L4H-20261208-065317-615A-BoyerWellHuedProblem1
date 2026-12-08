# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Boyer, Kuenzel, Lyle and Pellico Problem 1 on well-hued graphs of intermediate order

## Original statement

    Let (G) be a finite connected simple graph on (n) vertices, and let (k) be a natural number with (2k+1<n<3k). For a positive integer (j), a set (S) is maximal for induced (j)-colorability if (G[S]) admits a proper coloring with at most (j) colors and every strict superset of (S) fails that test. Each test can choose its own coloring. The graph is well-hued if all such maximal sets have a common size for each (j).
    
    Prove that the following two conditions are equivalent.
    
    1. The chromatic number of (G) is (n-k). For each (1le jle n-k), every vertex set maximal for induced (j)-colorability has size (2j) when (jle k) and (j+k) when (j>k). The resulting sequence is ((2,4,ldots,2k,2k+1,ldots,n)).
    2. The complement (H) of (G) is triangle-free and its vertex set can be partitioned as (Asqcup B), where (|A|=k) and (B) is independent in (H). For every (k)-element subset (Ysubseteq B), there is a matching of (H) with one endpoint of each edge in (A) and the other in (Y) that covers all vertices of (Acup Y).

## Source or original work

    Geoffrey Boyer, Kirsti Kuenzel, Jeremy Lyle, Ryan Pellico, Well-hued graphs with first difference two, arXiv:2506.04993v1 (2025), DOI 10.48550/arXiv.2506.04993. §3, Problem 1, p. 16. Restated in §5, p. 23. Article license CC BY-NC-SA 4.0.

## Definitions and assumptions

    The graph is finite, simple and connected. The order (n=|V(G)|) lies strictly between (2k+1) and (3k), with (k) natural. Above the chromatic number the entire vertex set is the unique inclusion-maximal colorable set, so the sequence is recorded through the chromatic number.
