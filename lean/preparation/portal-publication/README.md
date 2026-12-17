# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Prime-power sums and coprime maxima at natural density one (Erdős problem 878)

## Original statement

    For each positive integer $n$, let $f(n)$ be the sum obtained by taking, for each distinct prime divisor $p$ of $n$, the largest power of $p$ at most $n$.
    
    $$
    f(n)=\sum_{\substack{p\mid n\\p\ \text{prime}}} p^{\lfloor\log_p n\rfloor}.
    $$
    
    Let $\mathcal{S}_n$ consist of the finite sets $S$ of pairwise coprime integers $a$ with $2\le a\le n$ such that every prime divisor of each $a$ divides $n$. The empty set is allowed. Define
    
    $$
    F(n)=\max_{S\in\mathcal{S}_n}\sum_{a\in S}a.
    $$
    
    Prove that there are a set $A$ of positive integers of natural density one and a constant $c>0$ such that both estimates below hold on $A$. Natural density one means that, as $x$ tends to infinity through the positive integers,
    
    $$
    \lim_{x\to\infty}\frac{|A\cap\{1,\ldots,x\}|}{x}=1.
    $$
    
    Both estimates below hold for some positive integer $N$.
    
    $$
    \lim_{\substack{n\to\infty\\ n\in A}}\frac{f(n)}{n\log\log n}=0,
    \qquad
    F(n)>c\,n\log\log n\quad(n\in A,\ n\ge N).
    $$

## Source or original work

    Paul Erdős. On two unconventional number theoretic functions and on some related problems. Calcutta Mathematical Society, Diamond-cum-Platinum Jubilee Commemoration Volume, Part I (1984), pp. 113–121. Printed p. 113 (PDF p. 1), equation (2) and the preceding phrase “and perhaps even for almost all n”. The arithmetic functions are defined on the same page. The author archive dates the publication to 1984. The printed heading gives 1983, and the paper records receipt on 20 November 1983.

## Definitions and assumptions

    The empty sum is zero, so $f(1)=F(1)=0$. The logarithm $\log$ is natural. The scale $n\log\log n$ is positive for all sufficiently large $n$, and the ratio is taken on that tail.
