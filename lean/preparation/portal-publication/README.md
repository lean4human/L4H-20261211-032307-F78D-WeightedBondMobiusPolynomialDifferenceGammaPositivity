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

## Source attribution

Authors: Rafael S. González D’León, Michelle L. Wachs

Location: Page 26 of the first arXiv version, the second part of Conjecture 4.12.

González D’León and Wachs posed the general conjecture and proved the case of perfectly labeled chordal graphs in Corollary 4.7.

Previous manuscript commit: `e7138192230c17dceca5340e7bec3b80a0b9c33a`

## 中文题面

设 $G$ 是任意有 $n$ 个顶点、$k$ 个连通分量的有限简单图，$H$ 是 $G$ 的任意生成子图，也有 $k$ 个连通分量。令 $d=n-k$。猜想断言，存在实数 $\gamma_0,\ldots,\gamma_{\lfloor d/2\rfloor}$，使得
$$
(-1)^d\bigl(\mu_G(t)-\mu_H(t)\bigr)
=\sum_{j=0}^{\lfloor d/2\rfloor}\gamma_j\,t^j(1+t)^{d-2j},
\qquad \gamma_j\ge 0\quad (0\le j\le\lfloor d/2\rfloor).
$$

## Mathematical value

The conjecture asks whether every gamma coefficient of the sign-adjusted weighted bond Möbius polynomial is nondecreasing when edges are added without merging connected components.

## 中文价值说明

这项猜想询问，在不合并任何连通分量的前提下加边，经符号修正的加权键莫比乌斯多项式的每个伽马系数是否都不减。
