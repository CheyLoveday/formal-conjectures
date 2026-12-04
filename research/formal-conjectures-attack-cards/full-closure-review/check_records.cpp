// Read the pinned Irvine table on stdin. Check multiplicities just before each record.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <limits>
#include <sstream>
#include <string>
#include <vector>

struct Counts {
    std::int64_t pairs = 0;
    std::int64_t coarse = 0;
    std::int64_t unequal = 0;
};

Counts reflected_counts(const std::vector<int>& copies, int target) {
    Counts result;
    for (int left = 0; left < target - left; ++left) {
        const std::int64_t a = copies[left], b = copies[target - left];
        if (a && b) {
            result.pairs += a * b;
            result.coarse += a * a + b * b;
            result.unequal += (a != b);
        }
    }
    if (target % 2 == 0) {
        const std::int64_t c = copies[target / 2];
        result.pairs += c * (c - 1) / 2;
        result.coarse += c * (c - 1);
    }
    return result;
}

int main() {
    constexpr int limit = 1'000'000;
    std::vector<int> copies(limit + 1, 0), coarse_failures;
    int rows = 0, maximum = 0, distinct = 0, last = 0, records = 0;
    std::int64_t min_record = std::numeric_limits<std::int64_t>::max();
    std::int64_t min_refined = min_record;
    int first_record = 0, first_refined = 0;
    std::string line;
    while (std::getline(std::cin, line)) {
        if (line.empty() || line.front() == '#') continue;
        std::istringstream row(line);
        int index, value;
        if (!(row >> index >> value) || index != ++rows || value < 0 || value > limit) {
            std::cerr << "Invalid input at row " << rows << '\n';
            return 1;
        }
        if (index > 64 && value > maximum) {
            ++records;
            const auto sums = reflected_counts(copies, last);
            const auto refined = sums.coarse - sums.unequal;
            const auto budget = 4LL * distinct - 30;
            if (sums.pairs != value || 2 * sums.pairs > refined || refined > budget) {
                std::cerr << "Record or multiplicity bound failed at " << index << '\n';
                return 1;
            }
            if (sums.coarse > budget) coarse_failures.push_back(index);
            if (budget - refined < min_refined) {
                min_refined = budget - refined;
                first_refined = index;
            }
            const auto margin = 2LL * distinct - 15 - value;
            if (margin < min_record) {
                min_record = margin;
                first_record = index;
            }
        }
        maximum = std::max(maximum, value);
        if (value > 0 && copies[value] == 0) ++distinct;
        ++copies[value];
        last = value;
    }
    if (std::cin.bad() || rows != limit || records != 5289 ||
        min_record != 10 || first_record != 80 || min_refined != 10 || first_refined != 76 ||
        coarse_failures != std::vector<int>{76, 162}) {
        std::cerr << "Panel or controls changed\n";
        return 1;
    }
    std::cout << records << " records; minimum record margin " << min_record << " at "
              << first_record << "; minimum refined margin " << min_refined << " at "
              << first_refined << "; coarse failures at 76 and 162\n";
}
