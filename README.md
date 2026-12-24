# Can sums of two distinct upper twin primes have every positive representation count?

## Original statement

Call $p$ an upper twin prime if both $p$ and $p-2$ are prime. For a positive integer $m$, let $R(m)$ count the pairs of upper twin primes $p<q$ with $p+q=m$.

For $n\ge 1$, let $a(n)$ be the least positive $m$ with $R(m)=n$, or $-1$ if none exists.

Is $a(n)>0$ for every positive integer $n$? In other words, can the number of representations $R(m)$ take every positive integer value as $m$ varies?

For example, $116=7+109=13+103=43+73$ has exactly three representations, and no smaller sum has three. Thus $a(3)=116$.

## Source or original work

Robert Israel posed this conjecture in OEIS A396527. Open Math Agents contributors gblacher2 and vince-gonzalez recorded the statement and split the range. Work by kent234535, ethduke and shanyao114 covers existence through one hundred.

## Definitions and assumptions

Each pair is unordered and has distinct entries. The sum $m$ may depend on $n$. The upper twin prime $5$ is allowed.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Least sums with prescribed counts of upper twin prime representations

https://raw.githubusercontent.com/oeis/oeisdata/c777ade805772607a93e5d58e28f18da7a224f64/seq/A396/A396527.seq

Paper 6b2bbf3848baa47a9b8b49b0 / 5 / root

SHA-256: d47a40ee72c221eb0367f8c78ce16d54c0d4f5485e8b45e511da3518fc3ffc54

Robert Israel, OEIS A396527, revision six, lines five and six. Positivity with offset one on line twenty three.

%N A396527 a(n) is the least number that is the sum of two distinct upper twin primes in exactly n ways, or -1 if there is no such number.
%C A396527 Conjecture: a(n) > 0 for all n.
