# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gamma positivity of differences of weighted bond Möbius polynomials

## Original statement

    Let $G$ be any finite simple graph with $n$ vertices and $k$ connected components, and let $H$ be any spanning subgraph of $G$ with $k$ connected components. Set $d=n-k$. The conjecture asserts that there are real numbers $\gamma_0,\ldots,\gamma_{\lfloor d/2\rfloor}$ such that
    $$
    (-1)^d\bigl(\mu_G(t)-\mu_H(t)\bigr)
    =\sum_{j=0}^{\lfloor d/2\rfloor}\gamma_j\,t^j(1+t)^{d-2j},
    \qquad \gamma_j\ge 0\ \text{for all }j.
    $$

## Source or original work

    Rafael S. González D’León and Michelle L. Wachs, Weighted Bond Posets and a New Chromatic Symmetric Function, arXiv version one, page 26, the second part of Conjecture 4.12.

## Definitions and assumptions

    For $J=G$ or $H$, the weighted bond poset $P_J$ consists of partitions of the vertex set of $J$ into blocks that induce connected subgraphs, with an integer weight $w_B$ between $0$ and $|B|-1$ on each block $B$. A weighted partition lies below another if its underlying partition refines the other one, and whenever an upper block $B$ is the union of $\ell$ lower blocks $A_1,\ldots,A_\ell$, the difference $w_B-\sum_{i=1}^{\ell}w_{A_i}$ lies in $\{0,\ldots,\ell-1\}$. The minimum $\hat{0}$ consists of singletons of weight zero. The maximal elements are the allowed weightings of the connected-component partition.
    
    For a finite poset $P$ with minimum $\hat{0}$, write $\mu_P$ for its Möbius function, determined on lower intervals by
    $$
    \mu_P(\hat{0},\hat{0})=1,\qquad
    \mu_P(\hat{0},\pi)=-\sum_{\hat{0}\le\rho<\pi}\mu_P(\hat{0},\rho)
    \quad(\pi>\hat{0}).
    $$
    
    The graph polynomial is
    $$
    \mu_J(t)=\sum_{\pi\in\operatorname{Max}(P_J)}
     \mu_{P_J}(\hat{0},\pi)\,t^{w(\pi)},
    \qquad w(\pi)=\sum_{B\in\pi}w_B .
    $$
    
    The edge inclusion may be equality, in which case all the displayed gamma coefficients can be zero. The graphs may be disconnected.
