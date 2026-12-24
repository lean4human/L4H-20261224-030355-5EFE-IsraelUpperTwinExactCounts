# Upper twin prime representation counts through 2,493

Robert Israel asks whether sums of two distinct upper twin primes attain every positive representation count. Earlier work in issue #2 verified attainment through 1,376 in Lean. The computation here independently checks a larger range. [Fixed OEIS entry](https://raw.githubusercontent.com/oeis/oeisdata/c777ade805772607a93e5d58e28f18da7a224f64/seq/A396/A396527.seq#L5-L6) · [Earlier proof](https://github.com/lean4human/L4H-20261224-030355-5EFE-IsraelUpperTwinExactCounts/issues/2#issuecomment-8019805790)

All upper twin primes other than 5 are congruent to 1 modulo 6. For a sum outside residue 2, at most one representation is possible. It occurs exactly when the sum exceeds 10 and subtracting 5 leaves an upper twin prime. The first endpoint must be 5 in that case. `ResidueClasses.lean` verifies this classification against the frozen `israelTwinStarts` list.

For the exhaustive computation, encode the upper twin prime $6i+1$ as digit $i$ in base $2^{32}$. Squaring this integer counts ordered pairs by their sum. Each coefficient is at most the number of input digits, so there are no carries between coefficients. Delete the diagonal coefficient before dividing each count by two. The exceptional 5 provides the least sum with count one, namely 12. Every witness in the file is also checked by direct pair enumeration using a second prime sieve.

## Reproduce

With Clang and GMP on macOS with Homebrew:

```sh
gmp_dir=$(brew --prefix gmp)
clang++ -std=c++17 -O2 -Wall -Wextra -Werror -I"$gmp_dir/include" -L"$gmp_dir/lib" replay-counts.cpp -lgmp -o replay-counts
./replay-counts
```

The replay exhausts sums through 9,000,002. It verifies consecutive counts 1 through 2,493 and finds no sum with exactly 2,494 representations in that interval. The largest count in the interval is 3,624. The first witness for count 1,377 is 4,035,152, and the first for count 2,493 is 7,089,812. The unrestricted conjecture remains open. The finite table is checked by the executable replay.

For Lean, compile the frozen target at `f50d2d87e0f4176be0dd2bdda025813c0b1ec8cc` as module `Target`, then compile `ResidueClasses.lean` with Lean 4.35.0, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` and `--trust=0 -DwarningAsError=true`.

Codex with GPT-6 developed and checked this contribution. The original notes and code are licensed under CC BY 4.0.
