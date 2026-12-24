#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <gmp.h>
#include <iostream>
#include <vector>

namespace {

std::vector<bool> eratosthenes(int limit) {
    std::vector<bool> prime(limit + 1, true);
    prime[0] = prime[1] = false;
    for (int p = 2; p <= limit / p; ++p) {
        if (!prime[p]) continue;
        for (int composite = p * p; composite <= limit; composite += p) {
            prime[composite] = false;
        }
    }
    return prime;
}

std::vector<unsigned> linear_sieve(int limit) {
    std::vector<unsigned> smallest(limit + 1);
    std::vector<unsigned> primes;
    for (unsigned n = 2; n <= static_cast<unsigned>(limit); ++n) {
        if (smallest[n] == 0) {
            smallest[n] = n;
            primes.push_back(n);
        }
        for (unsigned p : primes) {
            if (p > smallest[n] || p > static_cast<unsigned>(limit) / n) break;
            smallest[n * p] = p;
        }
    }
    return smallest;
}

int direct_count(int sum, const std::vector<int>& upper_twins,
                 const std::vector<unsigned>& smallest) {
    int total = 0;
    for (int p : upper_twins) {
        const int q = sum - p;
        if (p >= q) break;
        if (smallest[q] == static_cast<unsigned>(q) &&
            smallest[q - 2] == static_cast<unsigned>(q - 2)) ++total;
    }
    return total;
}

}  // namespace

int main() {
    const auto started = std::chrono::steady_clock::now();
    constexpr int index_limit = 1'500'000;
    constexpr int sum_limit = 6 * index_limit + 2;
    const auto prime = eratosthenes(sum_limit);
    const auto smallest = linear_sieve(sum_limit);

    std::vector<int> upper_twins;
    for (int p = 2; p <= sum_limit; ++p) {
        assert(prime[p] == (smallest[p] == static_cast<unsigned>(p)));
        if (p >= 5 && smallest[p] == static_cast<unsigned>(p) &&
            smallest[p - 2] == static_cast<unsigned>(p - 2)) {
            assert(p == 5 || p % 6 == 1);
            upper_twins.push_back(p);
        }
    }
    std::vector<std::uint32_t> digits(index_limit + 1);
    for (int j = 1; j <= index_limit; ++j) {
        const int p = 6 * j + 1;
        digits[j] = prime[p] && prime[p - 2];
    }

    // A coefficient is at most index_limit+1, so no base-2^32 carry occurs.
    mpz_t operand, square;
    mpz_inits(operand, square, nullptr);
    mpz_import(operand, digits.size(), -1, sizeof(digits[0]), 0, 0, digits.data());
    mpz_mul(square, operand, operand);
    std::vector<std::uint32_t> ordered(2 * digits.size());
    std::size_t exported = 0;
    mpz_export(ordered.data(), &exported, -1, sizeof(ordered[0]), 0, 0, square);
    assert(exported <= ordered.size());
    mpz_clears(operand, square, nullptr);

    std::vector<int> first(index_limit + 1);
    first[1] = 12;
    int largest_count = 0;
    for (int j = 0; j <= index_limit; ++j) {
        const std::uint32_t diagonal = j % 2 == 0 ? digits[j / 2] : 0;
        assert(ordered[j] >= diagonal && (ordered[j] - diagonal) % 2 == 0);
        const int count = (ordered[j] - diagonal) / 2;
        const int sum = 6 * j + 2;
        if (sum <= 2000) assert(count == direct_count(sum, upper_twins, smallest));
        if (count == 0) continue;
        if (first[count] == 0) first[count] = sum;
        largest_count = std::max(largest_count, count);
    }

    int first_missing = 1;
    while (first[first_missing] != 0) ++first_missing;
    std::ofstream witnesses("witnesses.tsv");
    assert(witnesses);
    witnesses << "count\tsum\n";
    for (int count = 1; count < first_missing; ++count) {
        const int sum = first[count];
        assert(direct_count(sum, upper_twins, smallest) == count);
        witnesses << count << '\t' << sum << '\n';
    }
    assert(first[3] == 116);
    std::cout << "upper twins through " << sum_limit << ": " << upper_twins.size() << '\n'
              << "verified consecutive positive counts: 1.." << first_missing - 1 << '\n'
              << "first absent within cutoff: " << first_missing << '\n'
              << "last consecutive witness: " << first[first_missing - 1] << '\n'
              << "largest count anywhere within cutoff: " << largest_count << '\n'
              << "stop: exhausted the specified sum cutoff\n"
              << "seconds: "
              << std::chrono::duration<double>(std::chrono::steady_clock::now() - started).count()
              << '\n';
}
