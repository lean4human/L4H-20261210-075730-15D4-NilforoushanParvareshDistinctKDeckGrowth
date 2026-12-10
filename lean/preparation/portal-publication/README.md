# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nilforoushan–Parvaresh Conjecture 8.1 on the growth of distinct k-decks

## Original statement

    Let $A$ be a finite totally ordered alphabet with $q=|A|\ge 2$, and fix an integer $k\ge 1$. For $X\in A^n$ and $u=u_1\cdots u_k\in A^k$, let $X_u$ be the number of index tuples $1\le i_1<\cdots<i_k\le n$ with $X_{i_s}=u_s$ for each $s=1,\ldots,k$. The $k$-deck of $X$ is the vector $(X_u)_{u\in A^k}$. Let $D_{q,k}(n)$ be the number of distinct such vectors attained as $X$ ranges over $A^n$.
    
    For $j\ge 1$, let $L_q(j)$ be the number of Lyndon words of length $j$ over $A$. A Lyndon word is nonempty and lexicographically strictly smaller than each of its nontrivial cyclic rotations. Set
    $$
    E_q(k)=\sum_{j=1}^{k} j\,L_q(j)-1.
    $$
    Prove or disprove that for every fixed $q\ge 2$ and $k\ge 1$,
    $$
    D_{q,k}(n)=\Theta\!\left(n^{E_q(k)}\right)
    \qquad\text{as }n\to\infty.
    $$

## Source or original work

    Arman Nilforoushan and Farzad Parvaresh, Improved upper bound on the number of distinct k-decks for any k and alphabet size by counting the independent parameters, arXiv:2609.23106v1 (19 September 2026). DOI 10.48550/arXiv.2609.23106. §8, Conjecture 8.1, printed p. 20 (PDF p. 20).

## Definitions and assumptions

    The alphabet $A$ is finite and totally ordered, $q=|A|\ge 2$, and $k\ge 1$ is an integer. The source length $n$ tends to infinity through the nonnegative integers. The constants in $\Theta$ may depend on $q$ and $k$.
