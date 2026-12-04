// Input: one-based index and value from Irvine's table. Output: one row per record.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>

int main() {
    constexpr int limit = 1'000'000;
    std::vector<int> counts(limit + 1);
    int t = 0, maximum = 0, distinct_positive = 0, x = 0;
    std::string line;
    std::cout << "index\tx\tw\tD\tB\tfirst_first\tmixed\tH\tK\n";
    while (std::getline(std::cin, line)) {
        if (line.empty() || line.front() == '#') continue;
        int index, w;
        std::string extra_column;
        std::istringstream row(line);
        if (!(row >> index >> w) || row >> extra_column || index != t + 1 || w < 0 || w > limit) {
            std::cerr << "Invalid table row at " << t + 1 << '\n';
            return 1;
        }
        if (t >= 64 && w > maximum) {
            std::int64_t first_first = 0, mixed = 0, repeats = 0;
            for (int j = 0; j <= x - j; ++j) {
                if (!counts[j] || !counts[x - j]) continue;
                const std::int64_t a = counts[j] - 1, b = counts[x - j] - 1;
                if (j == x - j) {
                    mixed += a;
                    repeats += a * (a - 1) / 2;
                } else {
                    ++first_first;
                    mixed += a + b;
                    repeats += a * b;
                }
            }
            const int extras = t - distinct_positive - 1;
            const auto balance = 5LL * distinct_positive - 2LL * t - 2 * repeats;
            if (first_first + mixed + repeats != w || 2 * first_first > distinct_positive + 1 ||
                mixed > extras || w > 2 * distinct_positive - 15) {
                std::cerr << "Record certificate failed at " << index << '\n';
                return 1;
            }
            std::cout << index << '\t' << x << '\t' << w << '\t' << distinct_positive << '\t'
                      << extras << '\t' << first_first << '\t' << mixed << '\t' << repeats
                      << '\t' << balance << '\n';
        }
        if (w && !counts[w]) ++distinct_positive;
        ++counts[w];
        maximum = std::max(maximum, w);
        x = w;
        ++t;
    }
    return std::cin.bad() || t != limit;
}
