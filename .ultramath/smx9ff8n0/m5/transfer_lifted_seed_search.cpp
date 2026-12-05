// Exact bounded search for (b-a)^2 + 4ab = (a+b)^2 transfer witnesses.
// a,b: coprime opposite parity <=B; 4ab is 4-full; a+b,b-a: 2-full.
// Seed set = all 4-full n plus 4m,8m with m odd 4-full.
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

static u64 mix64(u64 x) {
    x += 0x9e3779b97f4a7c15ULL;
    x = (x ^ (x >> 30)) * 0xbf58476d1ce4e5b9ULL;
    x = (x ^ (x >> 27)) * 0x94d049bb133111ebULL;
    return x ^ (x >> 31);
}
struct FlatSet {
    std::vector<u64> tab; // key+1; zero means empty
    size_t mask = 0, used = 0;
    void init(size_t n) {
        size_t cap = 1;
        while (cap < n + n / 2 + 1) cap <<= 1;
        tab.assign(cap, 0); mask = cap - 1;
    }
    void insert(u64 key) {
        u64 k = key + 1;
        size_t i = static_cast<size_t>(mix64(key)) & mask;
        while (tab[i] != 0) {
            if (tab[i] == k) return;
            i = (i + 1) & mask;
        }
        tab[i] = k; ++used;
    }
    bool contains(u64 key) const {
        u64 k = key + 1;
        size_t i = static_cast<size_t>(mix64(key)) & mask;
        while (tab[i] != 0) {
            if (tab[i] == k) return true;
            i = (i + 1) & mask;
        }
        return false;
    }
};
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
    u64 bound; int r; std::vector<int> ps; std::vector<u64> values;
    static u128 ipow(u64 a, int e) {
        u128 ans = 1; for (int i = 0; i < e; ++i) ans *= a; return ans;
    }
    void rec(size_t start, u64 cur) {
        values.push_back(cur);
        for (size_t i = start; i < ps.size(); ++i) {
            u64 p = static_cast<u64>(ps[i]); u128 pr = ipow(p, r);
            if (pr > bound || static_cast<u128>(cur) * pr > bound) break;
            u128 v = static_cast<u128>(cur) * pr;
            while (v <= bound) { rec(i + 1, static_cast<u64>(v)); v *= p; }
        }
    }
    FullGenerator(u64 bound_, int r_) : bound(bound_), r(r_) {
        u64 pmax = 1; while (ipow(pmax + 1, r) <= bound) ++pmax;
        ps = primes_through(pmax); rec(0, 1);
    }
};
static bool local_bad(u64 a, u64 b, u64 s) {
    for (u64 p : {3ULL, 5ULL, 7ULL, 11ULL, 13ULL}) {
        if (a % p == 0 && b % p == 0) return true;
        if (s % p == 0 && s % (p * p) != 0) return true;
    }
    return false;
}
int main(int argc, char **argv) {
    if (argc != 3) { std::cerr << "usage: transfer_2full_search B out.txt\n"; return 2; }
    u64 bound = std::stoull(argv[1]);
    if (bound < 1 || bound > 1000000000000000000ULL || bound > UINT64_MAX / 2) return 2;
    u64 sb = 2 * bound;
    std::cerr << "generating 2-full through " << sb << "\n";
    FullGenerator f2(sb, 2);
    std::cerr << "2-full values=" << f2.values.size() << "\n";
    FlatSet powerful; powerful.init(f2.values.size());
    for (u64 x : f2.values) powerful.insert(x);
    if (powerful.used != f2.values.size()) { std::cerr << "DUPLICATE_GENERATOR_VALUE\n"; return 3; }
    f2.values.clear(); f2.values.shrink_to_fit(); f2.ps.clear(); f2.ps.shrink_to_fit();
    std::cerr << "2-full flat-set bytes=" << powerful.tab.size() * sizeof(u64) << " load_numerator=" << powerful.used << " denominator=" << powerful.tab.size() << "\n";
    FullGenerator f4(bound, 4);
    std::vector<u64> relaxed = f4.values;
    for (u64 m : f4.values) if (m & 1) {
        if (m <= bound / 4) relaxed.push_back(4 * m);
        if (m <= bound / 8) relaxed.push_back(8 * m);
    }
    std::sort(relaxed.begin(), relaxed.end());
    relaxed.erase(std::unique(relaxed.begin(), relaxed.end()), relaxed.end());
    f4.values.swap(relaxed);
    std::cerr << "liftable summands=" << f4.values.size() << "\n";
    std::ofstream out(argv[2]);
    out << "# a b c=a+b d=b-a d_is_2full | coprime powerful-sum seeds, B=" << bound << "\n";
    u64 pairs=0, local=0, c_hits=0, coprime_c_hits=0, d_hits=0;
    const auto &v=f4.values;
    for (size_t i=0;i<v.size();++i) {
        u64 a=v[i];
        for (size_t j=i+1;j<v.size();++j) {
            u64 b=v[j]; ++pairs;
            if ((a&1)==(b&1)) continue;
            u64 c=a+b;
            if (local_bad(a,b,c)) continue;
            ++local;
            if (!powerful.contains(c)) continue;
            ++c_hits;
            if (std::gcd(a,b)!=1) continue;
            ++coprime_c_hits;
            u64 d=b-a;
            bool d_good = powerful.contains(d);
            out << a << ' ' << b << ' ' << c << ' ' << d << ' ' << (d_good ? 1 : 0) << '\n';
            if (!d_good) continue;
            ++d_hits;
        }
        if (i%1000==0) std::cerr << "progress i=" << i << '/' << v.size() << " pairs=" << pairs << " local=" << local << " c_hits=" << c_hits << " coprime_c_hits=" << coprime_c_hits << " witnesses=" << d_hits << "\n";
    }
    std::cerr << "DONE B=" << bound << " sum_bound=" << sb << " liftable_summands=" << v.size() << " powerful=" << powerful.used << " unordered_distinct_pairs=" << pairs << " local_survivors=" << local << " c_2full_hits_before_gcd=" << c_hits << " coprime_c_2full_hits=" << coprime_c_hits << " transfer_witness_seeds=" << d_hits << "\n";
}
