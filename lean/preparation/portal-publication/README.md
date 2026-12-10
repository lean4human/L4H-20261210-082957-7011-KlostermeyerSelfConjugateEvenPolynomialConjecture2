# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Klostermeyer's Conjecture 2 on self-conjugate even polynomials

## Original statement

    Let $p\in\mathbb{F}_2[X]$. Call $p$ self-conjugate if $p(X+1)=p(X)$ as formal polynomials. Conjecture 2 asserts that, for an even polynomial $p$, self-conjugacy is equivalent to an expression
    $$p(X)=\sum_{i=1}^{m}X^{2^{k_i}},$$
    where $m$ is odd when $[X^0]p\ne 0$ and even when $[X^0]p=0$.
    
    The source leaves “even polynomial” undefined and its prose mentions a constant term absent from the displayed expression. To formalize the conjecture across these readings, fix one of the following six domain conditions $D(p)$:
    
    - Every exponent with nonzero coefficient is even.
    - The natural degree of $p$ is even.
    - The number of nonzero coefficients is even.
    - $[X^0]p=0$.
    - $X\mid p$.
    - $p(-X)=p(X)$.
    
    For that fixed domain condition, ask whether at least one of the following full equivalences holds for every $p$ satisfying $D(p)$:
    
    - $p(X+1)=p(X)$ if and only if there exist $m,k_1,\ldots,k_m$ with the displayed representation and the stated parity of $m$.
    - $p(X+1)=p(X)$ if and only if there exist $c\in\mathbb{F}_2$ and $m,k_1,\ldots,k_m$ with $p(X)=c+\sum_{i=1}^{m}X^{2^{k_i}}$ and the same parity of $m$.
    
    Is there a choice of the domain condition for which either complete equivalence is true?

## Source or original work

    William F. Klostermeyer, Prime Nullspace Matrices and Even Dominating Sets, arXiv:2610.31475v1 (22 October 2026), Section 2, Conjecture 2, p. 4.

## Definitions and assumptions

    All polynomial equalities are in $\mathbb{F}_2[X]$. The indices $m$ and $k_i$ are natural numbers, including zero, and the $k_i$ may repeat. The empty sum is allowed. The natural degree is taken to be zero for the zero polynomial, as in Lean. The parity requirement is evaluated using the actual coefficient $[X^0]p$ in both variants. The six choices are conventional interpretations of the undefined adjective in the source.
