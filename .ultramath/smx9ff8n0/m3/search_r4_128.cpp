// Exact exhaustive search a+b=c, a<=b, a,b,c r-full, c<=X.
// Coverage: recursive unique prime factorisation, sorted array, every a<=b with sum<=X.
#include <algorithm>
#include <array>
#include <atomic>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
#ifdef _OPENMP
#include <omp.h>
#endif
using u128 = __uint128_t;
using u64 = std::uint64_t;

static u128 parse_u128(const std::string& s) {
    if (s.empty() || s[0] == '-') throw std::runtime_error("expected positive decimal integer");
    u128 n = 0;
    for (char c : s) {
        if (c < '0' || c > '9') throw std::runtime_error("expected plain decimal integer");
        unsigned d = c - '0';
        if (n > (~u128(0) - d) / 10) throw std::runtime_error("u128 overflow");
        n = 10 * n + d;
    }
    return n;
}
static std::string str_u128(u128 n) {
    if (!n) return "0";
    std::string s;
    while (n) { s.push_back('0' + unsigned(n % 10)); n /= 10; }
    std::reverse(s.begin(), s.end());
    return s;
}
static bool mul_le(u128 a, u128 b, u128 X) { return a <= X / b; }
static bool prime_power_le(u64 p, unsigned e, u128 X, u128& out) {
    out = 1;
    for (unsigned k = 0; k < e; ++k) {
        if (!mul_le(out, p, X)) return false;
        out *= p;
    }
    return true;
}
static std::vector<u64> primes_upto(u64 n) {
    std::vector<bool> composite(n + 1, false);
    std::vector<u64> ps;
    for (u64 i = 2; i <= n; ++i) {
        if (!composite[i]) {
            ps.push_back(i);
            if (i <= n / i) for (u64 j = i * i; j <= n; j += i) composite[j] = true;
        }
    }
    return ps;
}
struct Generator {
    unsigned r;
    u128 X;
    std::vector<u64> ps;
    std::vector<u128> values;
    void rec(std::size_t begin, u128 n) {
        values.push_back(n); // unique ordered support and exponent vector
        for (std::size_t j = begin; j < ps.size(); ++j) {
            u128 pp;
            if (!prime_power_le(ps[j], r, X / n, pp)) break;
            u128 m = n * pp;
            for (;;) {
                rec(j + 1, m);
                if (!mul_le(m, ps[j], X)) break;
                m *= ps[j]; // exponent r,r+1,...; no omissions or duplicates
            }
        }
    }
    Generator(unsigned rr, u128 XX) : r(rr), X(XX) {
        if (r == 0 || X == 0) throw std::runtime_error("need r>=1, X>=1");
        // Floating point only chooses a sieve overestimate candidate; exact powers below decide generation.
        u64 root = (u64)std::pow((long double)X, 1.0L / r) + 3;
        // For my ranges this is small; make overflow/cast assumptions explicit.
        if (root > 100000000) throw std::runtime_error("root sieve unexpectedly large");
        ps = primes_upto(root);
        rec(0, 1);
        std::sort(values.begin(), values.end());
        if (std::adjacent_find(values.begin(), values.end()) != values.end())
            throw std::runtime_error("generator duplicate (impossible by unique factorisation)");
    }
};
struct Key {
    u128 x;
    bool operator==(const Key& o) const { return x == o.x; }
};
struct HashTable {
    std::vector<Key> t;
    u64 mask;
    static u64 mix(u128 x) {
        u64 lo = (u64)x, hi = (u64)(x >> 64);
        u64 z = lo + 0x9e3779b97f4a7c15ULL + (hi << 7) + (hi >> 3);
        z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ULL;
        z = (z ^ (z >> 27)) * 0x94d049bb133111ebULL;
        return z ^ (z >> 31);
    }
    explicit HashTable(const std::vector<u128>& v) {
        std::size_t cap = 16;
        while (cap < v.size() * 3) cap <<= 1; // load <= 1/3
        t.assign(cap, Key{0}); mask = cap - 1;
        for (u128 x : v) {
            if (!x) throw std::runtime_error("zero is outside domain");
            std::size_t i = mix(x) & mask;
            while (t[i].x != 0) {
                if (t[i].x == x) throw std::runtime_error("duplicate key");
                i = (i + 1) & mask;
            }
            t[i].x = x;
        }
    }
    inline bool contains(u128 x) const {
        std::size_t i = mix(x) & mask;
        for (;;) {
            u128 y = t[i].x;
            if (y == x) return true;
            if (y == 0) return false;
            i = (i + 1) & mask;
        }
    }
};
static u128 gcd_u128(u128 a, u128 b) {
    while (b) { u128 r = a % b; a = b; b = r; }
    return a;
}
int main(int argc, char** argv) {
    try {
        if (argc < 3 || argc > 5) {
            std::cerr << "usage: search_r4_128 R X [threads=4] [--gen-only]\n";
            return 2;
        }
        unsigned r = std::stoul(argv[1]);
        u128 X = parse_u128(argv[2]);
        int threads = argc >= 4 ? std::stoi(argv[3]) : 4;
        bool genonly = argc >= 5 && std::string(argv[4]) == "--gen-only";
        auto t0 = std::chrono::steady_clock::now();
        Generator g(r, X);
        auto t1 = std::chrono::steady_clock::now();
        std::cout << "R=" << r << " X=" << str_u128(X) << " N=" << g.values.size()
                  << " root_sieve=" << g.ps.back() << " gen_seconds="
                  << std::chrono::duration<double>(t1-t0).count() << "\n" << std::flush;
        if (genonly) return 0;
        const auto& v = g.values;
        const std::size_t N = v.size();
        HashTable H(v);
        auto t2 = std::chrono::steady_clock::now();
        std::vector<std::array<u128,3>> hits;
        std::vector<u64> pair_counts(threads > 0 ? threads : 1, 0), sum_hits(pair_counts.size(), 0);
        std::atomic<std::size_t> next{0};
        std::atomic<unsigned> done{0};
#ifdef _OPENMP
        omp_set_num_threads(threads);
#pragma omp parallel
#endif
        {
#ifdef _OPENMP
            int tid = omp_get_thread_num();
#else
            int tid = 0;
#endif
            for (;;) {
                std::size_t i0 = next.fetch_add(8, std::memory_order_relaxed);
                if (i0 >= N) break;
                std::size_t stop = std::min(N, i0 + 8);
                for (std::size_t i = i0; i < stop; ++i) {
                    if (v[i] > X / 2 && v[i] != 1) {
                        // b>=a implies sum>X (except irrelevant N=1 case); no pairs.
                        continue;
                    }
                    u128 lim = X - v[i];
                    auto it = std::upper_bound(v.begin() + i, v.end(), lim);
                    std::size_t hi = it - v.begin();
                    for (std::size_t j = i; j < hi; ++j) {
                        ++pair_counts[tid];
                        u128 s = v[i] + v[j]; // <=X: no overflow
                        if (H.contains(s)) {
                            ++sum_hits[tid];
                            if (gcd_u128(v[i], v[j]) == 1) {
#ifdef _OPENMP
#pragma omp critical
#endif
                                { hits.push_back({v[i], v[j], s});
                                  std::cout << "HIT " << str_u128(v[i]) << " " << str_u128(v[j])
                                            << " " << str_u128(s) << "\n" << std::flush; }
                            }
                        }
                    }
                }
                unsigned d = ++done;
                if (tid == 0 && d % 4096 == 0)
                    std::cerr << "progress batches=" << d << " next_i=" << next.load() << "/" << N << "\n";
            }
        }
        u64 pairs = 0, shits = 0;
        for (u64 z : pair_counts) pairs += z;
        for (u64 z : sum_hits) shits += z;
        std::sort(hits.begin(), hits.end());
        auto t3 = std::chrono::steady_clock::now();
        std::cout << "COMPLETE R=" << r << " X=" << str_u128(X) << " N=" << N
                  << " tested_a_le_b_pairs=" << pairs << " all_sum_hits=" << shits
                  << " coprime_hits_including_repeated=" << hits.size()
                  << " table_capacity=" << (H.mask + 1)
                  << " search_seconds=" << std::chrono::duration<double>(t3-t2).count()
                  << " total_seconds=" << std::chrono::duration<double>(t3-t0).count() << "\n";
        for (auto& h : hits)
            std::cout << "SOLUTION " << str_u128(h[0]) << " " << str_u128(h[1]) << " " << str_u128(h[2]) << "\n";
        return 0;
    } catch (const std::exception& e) {
        std::cerr << "ERROR " << e.what() << "\n";
        return 1;
    }
}
