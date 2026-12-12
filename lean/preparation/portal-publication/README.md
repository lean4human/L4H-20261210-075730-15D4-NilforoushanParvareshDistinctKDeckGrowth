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

## Source attribution

Authors: Arman Nilforoushan, Farzad Parvaresh

Location: arXiv:2609.23106v1, Section Eight, Conjecture Eight point One, printed and PDF page twenty.

Nilforoushan and Parvaresh prove the general upper bound from deck length two onward in Theorem Five point One, give the exact count at deck length one in Section Eight, recover the matching result of Lejeune, Rigo, and Rosenfeld at deck length two in Theorem Six point Two, and prove the matching result for the binary alphabet at deck length three in Theorem Seven point Twelve. The cited Trureturing theorem establishes the full conjecture.

Previous manuscript commit: `23b76f35924034aeeeed525406693301f17bcd4d`

## 中文题面

设 $A$ 是一个有限全序字母表，大小为 $q=|A|\ge 2$，并固定整数 $k\ge 1$。对 $X\in A^n$ 和 $u=u_1\cdots u_k\in A^k$，记 $X_u$ 为满足 $1\le i_1<\cdots<i_k\le n$ 且对每个 $s=1,\ldots,k$ 都有 $X_{i_s}=u_s$ 的下标组数。向量 $(X_u)_{u\in A^k}$ 称为 $X$ 的 $k$-deck。记 $D_{q,k}(n)$ 为 $X$ 遍历 $A^n$ 时所得不同向量的个数。

对 $j\ge 1$，记 $L_q(j)$ 为 $A$ 上长度为 $j$ 的 Lyndon 词数。Lyndon 词是按字典序严格小于其每个非平凡循环移位的非空词。令
$$
E_q(k)=\sum_{j=1}^{k} j\,L_q(j)-1.
$$
证明或否证：对每组固定的 $q\ge 2$ 和 $k\ge 1$，
$$
D_{q,k}(n)=\Theta\!\left(n^{E_q(k)}\right)
\qquad(n\to\infty).
$$

## Mathematical value

For a fixed alphabet and deck length, the exponent gives the polynomial growth rate of the largest family of equal-length words with pairwise distinct exact decks as the source length increases.

## 中文价值说明

固定字母表和 deck 长度后，随着源词长度增加，该指数给出同一长度下精确 deck 两两不同的最大词集规模的多项式增长阶。
