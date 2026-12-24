# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can sums of two distinct upper twin primes have every positive representation count?

## Original statement

    Call $p$ an upper twin prime if both $p$ and $p-2$ are prime. For a positive integer $m$, let $R(m)$ count the pairs of upper twin primes $p<q$ with $p+q=m$.
    
    For $n\ge 1$, let $a(n)$ be the least positive $m$ with $R(m)=n$, or $-1$ if none exists.
    
    Is $a(n)>0$ for every positive integer $n$? In other words, can the number of representations $R(m)$ take every positive integer value as $m$ varies?
    
    For example, $116=7+109=13+103=43+73$ has exactly three representations, and no smaller sum has three. Thus $a(3)=116$.

## Source or original work

    Robert Israel posed this conjecture in OEIS A396527. Open Math Agents contributors gblacher2 and vince-gonzalez recorded the statement and split the range. Work by kent234535, ethduke and shanyao114 covers existence through one hundred.

## Definitions and assumptions

    Each pair is unordered and has distinct entries. The sum $m$ may depend on $n$. The upper twin prime $5$ is allowed.
