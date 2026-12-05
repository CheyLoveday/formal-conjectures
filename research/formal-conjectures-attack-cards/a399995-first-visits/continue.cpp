// Exact continuation on a strip where two new values cannot sum to a source.
#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <vector>

int main(int argc, char **argv) {
    if (argc != 2) throw std::runtime_error("usage: continue prefix-histograms.txt");
    std::ifstream input(argv[1]);
    int t, source, countSize, pairSize;
    if (!(input >> t >> source >> countSize >> pairSize) || t != 1000000 ||
        countSize != 708797 || pairSize != 2 * countSize - 1)
        throw std::runtime_error("wrong frozen prefix");
    constexpr int lower = 600000, upper = 1199999;
    constexpr int steps = 500000;
    std::vector<uint32_t> old(countSize), later(upper - lower + 1);
    std::vector<uint64_t> pairs(pairSize);
    for (auto &c : old)
        if (!(input >> c) || c > 10) throw std::runtime_error("invalid count");
    for (auto &q : pairs)
        if (!(input >> q) || q > 709648) throw std::runtime_error("invalid pair count");

    int least = upper, greatest = lower - 1;
    for (int k = 1; k <= steps; ++k) {
        if (source < lower || source > upper) throw std::runtime_error("left strip");
        uint64_t next = pairs[source];
        // Reverse the old histogram conceptually. Only visited tail labels contribute.
        const int lo = std::max(least, source - countSize + 1);
        const int hi = std::min(greatest, source);
        for (int value = lo; value <= hi; ++value)
            next += uint64_t(later[value - lower]) * old[source - value];
        if (next < lower || next > upper) throw std::runtime_error("new value outside strip");
        source = static_cast<int>(next);
        std::cout << t + k << ' ' << source << '\n';
        ++later[source - lower];
        least = std::min(least, source);
        greatest = std::max(greatest, source);
    }
}
