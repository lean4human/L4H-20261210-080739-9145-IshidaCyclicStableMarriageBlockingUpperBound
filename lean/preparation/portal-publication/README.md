# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ishida’s Arc-Lemma Upper Bound for Cyclic Stable Marriage

## Original statement

    For every positive integer $n$ and every complete matching $\mu$ in the cyclic Hollow-Shell preference profile $C_n$, is the number of blocking pairs bounded by
    
    $$B_{C_n}(\mu)\le \left\lfloor\frac{(n-1)^2}{4}\right\rfloor\,?$$

## Source or original work

    Yoshiteru Ishida, *A Quadratic Lower Bound for the Shield Number of the Stable Marriage Problem: Rearrangement, Extremal Construction, and Biclique Realizability*, arXiv:2609.17418v1. [§7.1, p. 8](https://arxiv.org/pdf/2609.17418v1#page=8) · [§8, p. 10](https://arxiv.org/pdf/2609.17418v1#page=10)

## Definitions and assumptions

    Label the $n$ men and the $n$ women on each side by $0,\ldots,n-1$. In $C_n$ the ranks are given by
    
    $$r_M(g,h)=((h-g)\bmod n)+1,\qquad r_W(h,g)=n-((h-g)\bmod n).$$
    
    The residue lies in $\{0,\ldots,n-1\}$, and smaller ranks are preferred. A complete matching $\mu$ is a bijection from men to women. The count $B_{C_n}(\mu)$ includes exactly the ordered pairs $(g,h)$ for which
    
    $$r_M(g,h)<r_M(g,\mu(g))\qquad\text{and}\qquad r_W(h,g)<r_W(h,\mu^{-1}(h)).$$
