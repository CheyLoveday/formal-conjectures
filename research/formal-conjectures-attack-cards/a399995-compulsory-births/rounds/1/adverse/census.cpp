// Enumerate words with finitely many affected parent labels or unpaid positive pairs.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <string>
#include <vector>

struct Row {
    int frequency = 0;
    int last = 0;
    int previous_pairs = 0;
    int deficit = 0;
};

struct Outcome {
    std::uint64_t prefixes = 0;
    int minimum = std::numeric_limits<int>::max();
    std::array<std::uint64_t, 3> exact_fives{};
    std::vector<int> shortest;
};

class Census {
    const int checkpoint, horizon, row_limit, debt_limit;
    std::vector<Row> rows;
    std::vector<int> word{0, 0}; // official term 1 is zero; index 0 is unused

    void include(int v) {
        if (v >= static_cast<int>(rows.size())) rows.resize(2*v+1);
        ++rows[v].frequency;
        word.push_back(v);
    }

    int positive(int parent) const {
        int n = 0;
        for (int x=1; x < parent-x; ++x) {
            n += rows[x].frequency * rows[parent-x].frequency;
        }
        if (parent%2 == 0 && parent > 0) {
            const int m = rows[parent/2].frequency;
            n += m*(m-1)/2;
        }
        return n;
    }

    void extend(int distinct, int total) {
        ++out.prefixes;
        const int i = static_cast<int>(word.size()) - 1;
        if (i == horizon) return;
        const int parent = word.back();
        const int pairs = positive(parent);
        const Row entry = rows[parent];
        const int exact = 2*entry.frequency + pairs;
        int available = pairs - entry.previous_pairs;
        if (i == checkpoint || entry.last == 0 ||
                (!entry.deficit && distinct == row_limit)) available = 0;
        available = std::min(available, debt_limit-total);
        for (int k=0; k<=available; ++k) {
            const int deficit = entry.deficit + k;
            const int child = exact-deficit;
            assert(child >= 2);
            out.minimum = std::min(out.minimum, child);
            if (child == 5) {
                if (deficit == 0) {
                    assert(entry.frequency == 1 || entry.frequency == 2);
                    ++out.exact_fives[entry.frequency];
                    if (out.shortest.empty() || i+1 < static_cast<int>(out.shortest.size())-1) {
                        out.shortest = word;
                        out.shortest.push_back(5);
                    }
                }
                continue; // classify only the first post-checkpoint 5
            }
            rows[parent].last = i;
            rows[parent].previous_pairs = pairs;
            rows[parent].deficit = deficit;
            include(child);
            extend(distinct + (!entry.deficit && k>0), total+k);
            --rows[child].frequency;
            word.pop_back();
            rows[parent] = entry;
        }
    }

public:
    Outcome out;

    Census(int b, int h, int labels, int pairs):
        checkpoint(b), horizon(h), row_limit(labels), debt_limit(pairs), rows(64) {
        rows[0].frequency = 1;
        for (int i=1; i<checkpoint; ++i) {
            const int p = word.back(), c = rows[p].frequency, r = positive(p);
            const int child = p ? 2*c+r : c*(c-1)/2;
            rows[p].last = i;
            rows[p].previous_pairs = r;
            include(child);
        }
        extend(0,0);
    }
};

int main(int argc, char **argv) {
    if (argc != 5) return 1;
    const int seam = std::stoi(argv[1]), horizon = std::stoi(argv[2]);
    const int labels = std::stoi(argv[3]), omissions = std::stoi(argv[4]);
    if (seam < 3 || horizon <= seam || horizon > 4096 || labels<0 || omissions<0) return 1;
    Census census(seam, horizon, labels, omissions);
    const auto &out = census.out;
    std::cout << out.prefixes << ' ' << out.minimum << ' ' << out.exact_fives[1] << ' '
              << out.exact_fives[2] << '\n';
    for (std::size_t i=seam+1; i<out.shortest.size(); ++i) std::cout << out.shortest[i] << ' ';
    std::cout << '\n';
}
