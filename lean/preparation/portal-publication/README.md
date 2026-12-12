# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimum support size for uniform average mixing on the eight-vertex path

## Original statement

    Determine the exact minimum number of distinct observation times in a finitely supported probability law that gives uniform average mixing on the eight-vertex path $P_8$. Uniform average mixing requires the same law to satisfy
    
    $$\forall u,v\in\{0,\ldots,7\},\qquad \sum_{t\in S} w(t)M(t)_{uv}=\frac{1}{8}.$$
    
    Give a concrete integer $m$ and prove that an admissible law satisfying these equations has $|S|=m$. Prove that every admissible law satisfying the equations has $|S|\ge m$.

## Source or original work

    Shourya Viren (2026). Uniform Average Mixing on Paths: Computer-Assisted Certificates and Classification up to 63 Vertices. arXiv preprint, version two. Section Seven, second item, the question asking for the minimum support size, page twelve. The definitions are in Section One, subsection One.

## Definitions and assumptions

    The path $P_8$ has vertex set $\{0,\ldots,7\}$ and an edge exactly between consecutive vertices. Let $A$ be its adjacency matrix. At real time $t$, the mixing matrix is defined entrywise by
    
    $$M(t)_{uv}=\left|\bigl(\exp(\mathrm{i}tA)\bigr)_{uv}\right|^2.$$
    
    An admissible law has a nonempty finite support $S\subset\mathbb{R}$. Each $t\in S$ has weight $w(t)>0$ and $\sum_{t\in S}w(t)=1$. Thus $\mu=\sum_{t\in S}w(t)\,\delta_t$, where $\delta_t$ is the unit point mass at $t$.
