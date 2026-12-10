# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker and Zizka’s conjectures on Rule 13 ON-cell counts (OEIS A266285)

## Original statement

    Prove the following five formulas for the number of ON cells in the specified window.
    
    Colin Barker’s formulas are a closed form, a recurrence, and an ordinary generating function.
    
    $$
    \begin{aligned}
    a(n)&=\frac{(-1)^n(3-2n)+4n+1}{4} &&(n\in\mathbb N),\\
    a(n)&=2a(n-2)-a(n-4) &&(n\in\mathbb N,\ n>3),\\
    \sum_{n\ge 0}a(n)x^n&=\frac{1+x+2x^3}{(1-x)^2(1+x)^2}.
    \end{aligned}
    $$
    
    The closed form is an identity in $\mathbb Q$ and the recurrence is an identity in $\mathbb Z$. The ordinary generating function is interpreted in $\mathbb Z[[x]]$, where its denominator is invertible because its coefficient at degree zero is $1$.
    
    Ctibor O. Zizka’s formulas give the counts at even and odd times.
    
    $$
    a(2n)=n+1,\qquad a(2n+1)=3n+1\qquad(n\in\mathbb N).
    $$

## Source or original work

    Robert Price, The On-Line Encyclopedia of Integer Sequences, A266285 (entry created 26 December 2015). A266285, FORMULA, three formulas under “Conjectures from Colin Barker, Dec 28 2015 and Apr 14 2019” and two under “Conjecture from Ctibor O. Zizka, Mar 11 2025”. The title, OFFSET, and MATHEMATICA fields specify the single seed, the starting index, and the counting window.

## Definitions and assumptions

    Let $s_n(j)\in\{0,1\}$ be the state of site $j\in\mathbb Z$ at time $n\in\mathbb N=\{0,1,2,\ldots\}$, with $1$ denoting ON. Initially $s_0(0)=1$ and $s_0(j)=0$ for $j\ne 0$. Update every site simultaneously by Wolfram rule 13. For the neighbourhood $(L,C,R)=(s_n(j-1),s_n(j),s_n(j+1))$, the value $s_{n+1}(j)$ is bit $4L+2C+R$ of $13$, with the units bit indexed by $0$.
    
    Let $a(n)=\#\{j\in\mathbb Z:-n\le j\le n,\ s_n(j)=1\}$.
