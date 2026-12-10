# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s fibbinary parity conjecture for OEIS A380708

## Original statement

    The generating equation of OEIS A380708 is
    $$
    A(x)=1+x\bigl(\operatorname{Abs}(A(x)^{-1})\bigr)^2.
    $$
    
    Show that this equation has a solution with $A(0)=1$ and that, for every such solution and every positive integer $n$, the coefficient $a(n)$ is odd if and only if $n=2f+1$ for some fibbinary integer $f$.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A380708. The AUTHOR field is dated February 8, 2025. The parity conjecture is the first paragraph of COMMENTS.

## Definitions and assumptions

    Use formal power series $A(x)=\sum_{n\ge 0} a(n)x^n$ in $\mathbb{Z}[[x]]$ with $A(0)=1$. The reciprocal $A(x)^{-1}$ is a formal power series, and $\operatorname{Abs}$ takes the absolute value of each coefficient of that reciprocal before the resulting series is squared. A fibbinary integer is a nonnegative integer whose binary expansion has no adjacent ones. These are exactly the values $A003714(k)$ for $k\ge 0$, including $0$.
