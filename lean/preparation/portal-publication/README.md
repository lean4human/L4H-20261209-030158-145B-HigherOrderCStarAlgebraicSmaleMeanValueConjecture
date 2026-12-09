# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Higher-Order C*-Algebraic Smale Mean Value Conjecture

## Original statement

    Let $A$ be a commutative C*-algebra, let $n\ge 2$, and take $a_1,\ldots,a_n\in A$. Put $P(t)=\prod_{j=1}^n(t-a_j)$. The conjecture asks whether, for every $z\in A$ with $P'(z)\ne 0$, there is a single critical point $w\in A$ with $P'(w)=0$ satisfying the following inequalities.
    
    $$
    \frac{\|P^{(k)}(z)\|}{k!}\,\frac{\|P(z)-P(w)\|^{k-1}}{\|P'(z)\|^k}\le 4^{k-1},\qquad 2\le k\le n
    $$

## Source or original work

    K. Mahesh Krishna posed this conjecture in arXiv:2206.08154v1, §2, p. 6, Conjecture 2.5 (2022). Theorem 2.6 in that version proves the degree-two case.

## Definitions and assumptions

    The Lean target uses unital complex commutative C*-algebras in $\mathrm{Type}\,0$. The polynomial is monic and split, with the $n$ factors counted with multiplicity. The first derivative is the sum of products with one factor omitted, and $P^{(k)}$ is the $k$-fold formal derivative. The condition $P'(z)\ne 0$ makes its norm strictly positive. All quotients in the bound are real.
