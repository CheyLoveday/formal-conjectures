// Enumerate H by u = product p^floor(v_p(H)/3), then choose leftovers at p|u.
// Build with c++ -std=c++17 -O2 height_inverse.cpp -o height_inverse.
// height_inverse B exact-depth-candidates.txt prints JSON and writes sorted H.
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

using Int = std::uint64_t;

Int cube(Int n) { return n*n*n; }

bool powerful(Int n, const std::vector<unsigned>& primes) {
    for (unsigned p : primes) {
        if (cube(p) > n) break;
        if (n % p) continue;
        n /= p;
        if (n % p) return false;
        do { n /= p; } while (n % p == 0);
    }
    // The remainder has at most two prime factors, counted with multiplicity.
    Int root = std::sqrt(static_cast<long double>(n));
    while ((root+1)*(root+1) <= n) ++root;
    while (root*root > n) --root;
    return root*root == n;
}

int main(int argc, char** argv) {
    if (argc != 3) throw std::invalid_argument("requires bound B and output file");
    const Int B = std::stoull(argv[1]);
    if (B < 2 || B > 1000000000000000000ULL)
        throw std::out_of_range("bound must be between 2 and 10^18");
    unsigned cap = 1;
    while (cube(cap+1) <= B) ++cap;
    // The largest cofactor to test is (B-1)/19, so primes through cap suffice.
    // A minimum sieve size of 20 also supplies the fixed controls for small B.
    unsigned sieve_cap = std::max(cap, 20U);
    std::vector<unsigned> smallest(sieve_cap+1), primes;
    for (unsigned p=2; p<=sieve_cap; ++p) {
        if (smallest[p]) continue;
        primes.push_back(p);
        for (unsigned m=p; m<=sieve_cap; m+=p)
            if (!smallest[m]) smallest[m] = p;
    }
    if (!powerful(1,primes) || !powerful(9,primes) || powerful(18,primes) ||
        !powerful(2*2*3*3*3,primes) || powerful(2*2*3*3*5,primes))
        throw std::logic_error("powerful predicate controls");
    Int total = 0, congruent = 0;
    std::vector<Int> candidates;
    for (unsigned u=1; u<=cap; ++u) {
        const Int unit = cube(u);
        const Int limit = B/unit;
        std::vector<Int> leftovers{1};
        unsigned x = u;
        while (x > 1) {
            unsigned p = smallest[x];
            do { x /= p; } while (x % p == 0);
            const auto previous = leftovers.size();
            for (std::size_t i=0; i<previous; ++i) {
                Int d = leftovers[i];
                if (d > limit/p) continue;
                d *= p;
                leftovers.push_back(d);
                if (d <= limit/p) leftovers.push_back(d*p);
            }
        }
        for (Int d : leftovers) {
            Int H = unit*d;
            if (H == 1) continue;
            ++total;
            if ((H-1)%19 != 0) continue;
            ++congruent;
            if ((H-1)%361 != 0) candidates.push_back(H);
        }
    }
    std::sort(candidates.begin(), candidates.end());
    if (std::adjacent_find(candidates.begin(),candidates.end()) != candidates.end())
        throw std::logic_error("duplicate candidate");
    std::ofstream file(argv[2]);
    std::cout << "{\"H_min\":2,\"H_max\":" << B << ",\"cube_full_H\":" << total
              << ",\"cube_full_H_congruent_1_mod_19\":" << congruent
              << ",\"cube_full_H_exact_left_depth_19\":" << candidates.size()
              << ",\"both_marks_H\":[";
    bool first = true;
    for (Int H : candidates) {
        file << H << '\n';
        if (powerful((H-1)/19, primes)) {
            if (!first) std::cout << ',';
            first = false;
            std::cout << H;
        }
    }
    file.close();
    if (!file) throw std::runtime_error("cannot write candidates");
    std::cout << "]}\n";
}
