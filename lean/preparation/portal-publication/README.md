# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fokkink–Joshi’s Beatty sequence conjecture for positive continued-fraction tails

## Original statement

    Let $u$ be a positive integer and $v$ a real number. Define the metallic mean $\alpha$ and offset $\beta$ by
    
    $$
    \alpha=\frac{u+\sqrt{u^2+4}}{2},\qquad
    \beta=\frac{v\alpha^2-\alpha}{\alpha^2+1}.
    $$
    
    Suppose $(s_n)_{n\ge 1}$ is a sequence of positive real numbers satisfying the tail recurrence of Equation (14)
    
    $$
    s_n=nu+v+\frac{n^2}{s_{n+1}}\qquad(n\ge 1)
    $$
    
    and that $s_n=\alpha n+\beta+O(1/n)$ as $n\to\infty$. For every such choice of $u$, $v$ and $(s_n)$, do the floors give the Beatty sequence with slope $\alpha$ and offset $\beta$? The proposed identity is
    
    $$
    \lfloor s_n\rfloor=\lfloor\alpha n+\beta\rfloor\qquad(n\ge 1).
    $$

## Source or original work

    Robbert Fokkink and Gandhar Joshi, On Cloitre’s hiccup sequences, arXiv:2507.16956v4 (9 September 2025). Journal DOI 10.1007/s11139-025-01305-1. §4, “Iterated function sequences”, p. 19, Equation (14) and the paragraph beginning “The generalization of Conjecture 20 then says”.

## Definitions and assumptions

    The target models tails by positivity and the recurrence at every integer index $n\ge 1$. For each fixed $u$, $v$ and $(s_n)$, the error hypothesis can be written as the existence of one real $C$ such that $|s_n-(\alpha n+\beta)|\le C/n$ for every $n\ge 1$. A bound that holds eventually extends to this form by enlarging $C$ for the finitely many earlier indices. The floor takes values in $\mathbb{Z}$.
