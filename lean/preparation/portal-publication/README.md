# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nathanson’s Problem 2 on sumset intersections for nonmaximal nonbases

## Original statement

    Let $S$ be an infinite abelian semigroup written additively, let $h\ge 1$ be an integer, and let $A\subseteq S$ be a nonbasis of order $h$ that is not maximal. Must there exist an asymptotically strictly decreasing sequence $(A_q)_{q\ge 1}$ of subsets of $S$ such that
    $$
    A=\bigcap_{q\ge 1} A_q
    \qquad\text{and}\qquad
    hA=\bigcap_{q\ge 1} hA_q?
    $$
    In particular, does this hold when $S=\mathbb Z$?

## Source or original work

    Melvyn B. Nathanson, Intersections of sumsets in additive number theory, arXiv:2512.23574v3 (2026). §2, Problem 2, p. 6.

## Definitions and assumptions

    The $h$-fold sumset $hB$ of a set $B\subseteq S$ consists of the sums of exactly $h$ elements of $B$, with repetitions allowed. A set $B$ is a basis of order $h$ if $hB=S$, and a nonbasis of order $h$ otherwise. It is a maximal nonbasis of order $h$ if it is a nonbasis and every proper superset in $S$ is a basis of order $h$.
    
    The sequence is asymptotically strictly decreasing if $A_{q+1}\subseteq A_q$ for every $q\ge 1$ and $A_{q+1}\ne A_q$ for infinitely many $q$.
