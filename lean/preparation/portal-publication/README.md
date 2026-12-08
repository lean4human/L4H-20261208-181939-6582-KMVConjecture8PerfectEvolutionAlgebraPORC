# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kaygorodov–Martín González–Viruel Conjecture 8 on PORC counting of perfect evolution algebras

## Original statement

    For each dimension $n$ and each prime power $q=p^e$ with $e\ge 1$, let $N_n(q)$ be the number of $\mathbb F_q$-algebra isomorphism classes of perfect $n$-dimensional evolution algebras. Is $N_n(q)$ polynomial on residue classes of $q$ for every $n$? More precisely, for each $n$ do there exist a positive integer $M$ and polynomials $P_0,\ldots,P_{M-1}\in\mathbb Q[X]$ such that
    $$
    N_n(q)=P_{q\bmod M}(q)
    $$
    for every prime power $q$? The modulus $M$ and the polynomials may depend on $n$.

## Source or original work

    Ivan Kaygorodov, Cándido Martín González and Antonio Viruel, Evolution algebras: a survey of results and a list of open problems, arXiv:2610.22248v1 (15 October 2026). §2.3, Conjecture 8 (PORC counting), pp. 28–29.

## Definitions and assumptions

    An evolution algebra over $\mathbb F_q$ is a vector space with a bilinear multiplication and a natural basis $e_1,\ldots,e_n$ satisfying $e_i e_j=0$ for $i\ne j$. Write $e_i^2=\sum_j a_{ij}e_j$. Perfection means $A^2=A$, where $A^2$ is the linear span of all products. Equivalently, the structure matrix $(a_{ij})$ is invertible. Isomorphisms are $\mathbb F_q$-linear bijections preserving multiplication.
