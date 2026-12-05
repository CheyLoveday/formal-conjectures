// Closest signed sums of at most four other ordinates to each target multiple.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>

using Int = std::int64_t;
constexpr Int scale = Int(1) << 48;

int main(int argc, char** argv) {
    if (argc != 2) return 2;
    int cap = std::stoi(argv[1]);
    std::vector<Int> values;
    Int value;
    while (std::cin >> value) {
        if (value <= 1 || value >= 3000 * scale ||
            (!values.empty() && value <= values.back() + 2)) return 2;
        values.push_back(value);
    }
    if (!std::cin.eof() || values.size() < 3 || values.size() > 3130 ||
        cap < 1 || cap > 128 || values.front() >= 10 * scale) return 2;

    const std::size_t n = values.size() - 1;
    std::vector<Int> pairs;
    pairs.reserve(n * n + n + 1);
    pairs.push_back(0);
    for (std::size_t i = 1; i < values.size(); ++i) {
        pairs.push_back(values[i]);
        for (std::size_t j = i; j < values.size(); ++j) {
            pairs.push_back(values[i] + values[j]);
            if (j != i) pairs.push_back(values[j] - values[i]);
        }
    }
    if (pairs.size() != n * n + n + 1) return 3;
    std::sort(pairs.begin(), pairs.end());
    std::cout << "{\"pair_entries\":" << pairs.size() << ",\"minimum_distances\":[";
    for (int k = 1; k <= cap; ++k) {
        const Int target = k * values[0];
        Int best = std::numeric_limits<Int>::max();
        std::size_t i = 0, j = pairs.size() - 1;
        while (i <= j) {
            const Int delta = pairs[i] + pairs[j] - target;
            best = std::min(best, std::abs(delta));
            if (delta < 0) ++i;
            else if (j == 0) break;
            else --j;
        }
        // For each lower value, check both neighbours of the desired difference.
        j = 0;
        for (i = 0; i < pairs.size(); ++i) {
            const Int wanted = target + pairs[i];
            while (j < pairs.size() && pairs[j] < wanted) ++j;
            if (j < pairs.size()) best = std::min(best, pairs[j] - wanted);
            if (j != 0) best = std::min(best, wanted - pairs[j-1]);
        }
        std::cout << (k > 1 ? "," : "") << best;
    }
    std::cout << "]}\n";
}
