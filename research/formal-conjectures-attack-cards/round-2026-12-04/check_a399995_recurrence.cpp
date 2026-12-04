#include <cstdint>
#include <iostream>
#include <limits>
#include <sstream>
#include <string>
#include <vector>

int main() {
    constexpr unsigned bound = 1'000'000;
    std::vector<std::uint8_t> multiplicity(bound + 1, 0);
    unsigned rows = 0;
    unsigned last = 0;
    unsigned maximum = 0;
    unsigned records = 0;
    std::string line;
    std::ios::sync_with_stdio(false);
    while (std::getline(std::cin, line)) {
        if (line.empty() || line.front() == '#') {
            continue;
        }
        unsigned index, observed;
        std::istringstream row(line);
        if (!(row >> index >> observed) || index != ++rows || observed > bound) {
            std::cerr << "Invalid row at " << rows << '\n';
            return 1;
        }

        std::uint64_t next = 0;
        if (index > 1) {
            // Each unequal value pair is counted once. The midpoint uses C(m, 2).
            const unsigned unequal = (last + 1) / 2;
            for (unsigned low = 0; low < unequal; ++low) {
                next += multiplicity[low] * multiplicity[last - low];
            }
            if (last % 2 == 0) {
                const unsigned copies = multiplicity[last / 2];
                if (copies > 1) {
                    next += copies * (copies - 1) / 2;
                }
            }
        }
        if (observed != next || observed == 5 || observed == 9) {
            std::cerr << "Unexpected term at " << index << ": "
                      << observed << " versus " << next << '\n';
            return 1;
        }
        if (multiplicity[observed] == std::numeric_limits<std::uint8_t>::max()) {
            std::cerr << "Multiplicity capacity exceeded at " << index << '\n';
            return 1;
        }
        ++multiplicity[observed];
        if (observed > maximum) {
            maximum = observed;
            if (index > 64) {
                ++records;
            }
        }
        last = observed;
    }
    if (rows != bound || std::cin.bad()) {
        std::cerr << "Expected " << bound << " rows, read " << rows << '\n';
        return 1;
    }
    std::cout << "{\"recomputed\":" << rows << ",\"maximum\":" << maximum
              << ",\"records_after_64\":" << records << ",\"last\":" << last << "}\n";
}
