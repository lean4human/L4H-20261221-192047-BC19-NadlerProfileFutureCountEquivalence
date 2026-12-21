# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Future-count equivalence of Nadler’s active profiles

## Original statement

    For every positive integer adjacency radius $m$, are two realizable active profiles $\omega,\eta\in\Omega_m$ equal whenever they have the same number of legal insertion walks of every length? Equivalently, writing $W_m(t,\omega)$ for the number of length-$t$ walks from $\omega$, does
    $$
    \bigl(\forall t\in\mathbb Z_{\ge 0},\ W_m(t,\omega)=W_m(t,\eta)\bigr)
    \quad\Longleftrightarrow\quad \omega=\eta
    $$
    hold for every $\omega,\eta\in\Omega_m$?

## Source or original work

    Nathaniel Nadler, 123-Avoiding Permutations with an Adjacency Constraint, arXiv:2610.02526v1, 1 October 2026. DOI 10.48550/arXiv.2610.02526. Section Nine, subsection One, second paragraph on page forty-seven, and Remark One on page fifteen.

## Definitions and assumptions

    Nadler considers permutations that avoid $123$ and satisfy $|\pi_{i+1}-\pi_i|\le m$ at every adjacent pair. The active profile records the deficits $n-\pi_i$ of the initial entries corresponding to sites where a new maximum can legally be inserted. By Theorem 2 and Definition 6, $\Omega_m$ contains the dead state $\dagger$ (represented by the empty list) and the nonempty profiles $\omega=(d_1,\ldots,d_\ell)$ with each $d_i\in\{0,\ldots,m-1\}$ that satisfy one of the following conditions.
    
    - The entire list is strictly increasing.
    - The length $\ell$ is at least $2$, the first $\ell-1$ entries are strictly increasing, and $d_\ell<d_{\ell-1}$ with $d_\ell=\operatorname{mex}\{d_1,\ldots,d_{\ell-1}\}$. Here $\operatorname{mex}$ is the least nonnegative integer absent from the set.
    
    A nonempty profile of length $\ell$ has legal insertion sites indexed by $0\le j<\ell$. At $j=0$, prepend $0$ to the list obtained by adding $1$ to every deficit. At $j>0$, add $1$ to the first $j$ deficits and append $0$ to that list. In each case, discard the first entry equal to $m$ and every entry after it, if such an entry occurs. The resulting list is the child profile. The dead state has no legal sites.
    
    Each sequence of legal insertion sites contributes one walk. There is exactly one length-zero walk from each profile, including the dead state.
