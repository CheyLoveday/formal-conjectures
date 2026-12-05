// Exact integer screener for the four preliminary D-Gaussian conditions.
// Input: a text file with bound, count, then all odd 4-full values <= bound.
// Output survivors: u v s d; postprocess these with gaussian_survivors.py.
#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <vector>

static inline std::uint64_t oddpart(std::uint64_t n) {
    return n >> __builtin_ctzll(n);
}

int main(int argc, char **argv) {
    if (argc != 3) {
        std::cerr << "usage: gaussian_native ODD_VALUES_FILE SURVIVOR_FILE\n";
        return 2;
    }
    std::ifstream in(argv[1]);
    std::uint64_t bound, count;
    if (!(in >> bound >> count)) {
        std::cerr << "bad input header\n";
        return 2;
    }
    std::vector<std::uint64_t> a(count);
    std::unordered_set<std::uint64_t> odd;
    odd.reserve(count * 2);
    for (std::uint64_t i = 0; i < count; ++i) {
        if (!(in >> a[i]) || a[i] > bound || !(a[i] & 1)) {
            std::cerr << "bad input value at " << i << "\n";
            return 2;
        }
        if (i && a[i] <= a[i-1]) {
            std::cerr << "input not strictly increasing\n";
            return 2;
        }
        odd.insert(a[i]);
    }
    std::string extra;
    if (in >> extra) {
        std::cerr << "trailing input\n";
        return 2;
    }
    std::ofstream out(argv[2]);
    unsigned long long pairs = 0, coprime = 0, survivors = 0;
    #pragma omp parallel for schedule(dynamic, 1) reduction(+:pairs,coprime,survivors)
    for (std::uint64_t i = 0; i < count; ++i) {
        unsigned long long local_pairs = 0, local_coprime = 0, local_survivors = 0;
        std::vector<std::string> local_output;
        const std::uint64_t s = a[i];
        for (std::uint64_t j = 0; j < i; ++j) {
            const std::uint64_t d = a[j];
            ++local_pairs;
            if (std::gcd(s, d) != 1) continue;
            ++local_coprime;
            const std::uint64_t u = (s + d) / 2;
            const std::uint64_t v = (s - d) / 2;
            if (odd.find(oddpart(u)) == odd.end()) continue;
            if (odd.find(oddpart(v)) == odd.end()) continue;
            ++local_survivors;
            local_output.push_back(std::to_string(u) + " " + std::to_string(v) +
                                   " " + std::to_string(s) + " " + std::to_string(d));
        }
        pairs += local_pairs;
        coprime += local_coprime;
        survivors += local_survivors;
        if (!local_output.empty()) {
            #pragma omp critical
            for (const auto &line : local_output) out << line << '\n';
        }
    }
    out.close();
    std::cout << "NATIVE_SEARCH_EXHAUSTED bound=" << bound
              << " odd_4full_count=" << count
              << " unordered_s_d_pairs=" << pairs
              << " coprime_s_d=" << coprime
              << " uv_odd_parts_pass=" << survivors
              << " survivor_file=" << argv[2] << "\n";
    return 0;
}
