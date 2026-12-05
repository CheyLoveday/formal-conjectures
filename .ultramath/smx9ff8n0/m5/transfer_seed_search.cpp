// Exact bounded search for transfer seeds for Erdos 939, r=4.
// Build with: g++ -O3 -std=c++17 -Wall -Wextra -pedantic transfer_seed_search.cpp -o transfer_seed_search
#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <vector>

using u64 = std::uint64_t;
using u128 = __uint128_t;

static std::vector<int> primes_through(u64 n) {
    std::vector<bool> composite(static_cast<size_t>(n + 1), false);
    std::vector<int> ps;
    for (u64 i = 2; i <= n; ++i) {
        if (!composite[static_cast<size_t>(i)]) {
            ps.push_back(static_cast<int>(i));
            if (i <= n / i)
                for (u64 j = i * i; j <= n; j += i)
                    composite[static_cast<size_t>(j)] = true;
        }
    }
    return ps;
}

struct FullGenerator {
    u64 bound;
    int r;
    std::vector<int> ps;
    std::vector<u64> values;

    static u128 ipow(u64 a, int e) {
        u128 ans = 1;
        for (int i = 0; i < e; ++i) ans *= a;
        return ans;
    }

    void rec(size_t start, u64 cur) {
        values.push_back(cur);
        for (size_t i = start; i < ps.size(); ++i) {
            u64 p = static_cast<u64>(ps[i]);
            u128 pr = ipow(p, r);
            if (pr > bound || static_cast<u128>(cur) * pr > bound) break;
            u128 v = static_cast<u128>(cur) * pr;
            while (v <= bound) {
                rec(i + 1, static_cast<u64>(v));
                v *= p;
            }
        }
    }

    FullGenerator(u64 bound_, int r_) : bound(bound_), r(r_) {
        u64 pmax = 1;
        while (ipow(pmax + 1, r) <= bound) ++pmax;
        ps = primes_through(pmax);
        rec(0, 1);
        std::sort(values.begin(), values.end());
    }
};

static bool local_bad(u64 a, u64 b, u64 s) {
    // Necessary coprimality and 3-full sum conditions at p=3,5,7.
    for (u64 p : {3ULL, 5ULL, 7ULL}) {
        if (a % p == 0 && b % p == 0) return true;
        u64 p3 = p * p * p;
        if (s % p == 0 && s % p3 != 0) return true;
    }
    return false;
}

int main(int argc, char **argv) {
    if (argc != 3) {
        std::cerr << "usage: transfer_seed_search BOUND output_seeds.txt\n";
        return 2;
    }
    u64 bound = std::stoull(argv[1]);
    if (bound < 1 || bound > 1000000000000000000ULL) {
        std::cerr << "BOUND must be in [1,10^18]\n";
        return 2;
    }
    if (bound > (UINT64_MAX / 2)) {
        std::cerr << "2*BOUND overflows uint64\n";
        return 2;
    }
    u64 sum_bound = 2 * bound;
    std::cerr << "generating 3-full through " << sum_bound << "\n";
    FullGenerator f3(sum_bound, 3);
    std::unordered_set<u64> sums;
    sums.max_load_factor(0.8);
    sums.reserve(f3.values.size() * 2);
    for (u64 x : f3.values) sums.insert(x);
    std::cerr << "3-full count=" << f3.values.size() << " unique=" << sums.size() << "\n";
    std::cerr << "generating 4-full through " << bound << "\n";
    FullGenerator f4(bound, 4);
    f4.values.erase(std::remove_if(f4.values.begin(), f4.values.end(),
                                  [sum_bound](u64 x) { return x > sum_bound; }),
                    f4.values.end());
    std::cerr << "4-full summand count=" << f4.values.size() << "\n";
    std::ofstream out(argv[2]);
    if (!out) {
        std::cerr << "cannot open output\n";
        return 2;
    }
    out << "# a b c=a+b | a,b 4-full, coprime, opposite parity; c 3-full; B=" << bound << "\n";
    u64 pairs = 0, local_survivors = 0, sum_hits = 0, coprime_hits = 0;
    const auto &v = f4.values;
    for (size_t i = 0; i < v.size(); ++i) {
        u64 a = v[i];
        for (size_t j = i + 1; j < v.size(); ++j) {
            u64 b = v[j];
            ++pairs;
            // even/even is not coprime; odd/odd makes 4ab fail at p=2.
            if ((a & 1) == (b & 1)) continue;
            u64 s = a + b;
            if (local_bad(a, b, s)) continue;
            ++local_survivors;
            if (sums.find(s) == sums.end()) continue;
            ++sum_hits;
            if (std::gcd(a, b) != 1) continue;
            ++coprime_hits;
            out << a << ' ' << b << ' ' << s << '\n';
        }
        if (i % 1000 == 0)
            std::cerr << "progress i=" << i << "/" << v.size() << " pairs=" << pairs
                      << " local=" << local_survivors << " sum_hits=" << sum_hits
                      << " seeds=" << coprime_hits << "\n";
    }
    std::cerr << "DONE B=" << bound << " sum_bound=" << sum_bound
              << " summands=" << v.size() << " sums3=" << sums.size()
              << " unordered_distinct_pairs=" << pairs
              << " local_survivors=" << local_survivors
              << " sum_hits_before_gcd=" << sum_hits
              << " coprime_opposite_parity_seeds=" << coprime_hits << "\n";
    out.close();
    return 0;
}
