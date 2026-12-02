// Enumerate each formal Fourier mode of A^4, A^2 B, and B^2, including lower degrees.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>

using Integer = std::int64_t;
constexpr Integer scale = Integer(1) << 42;
constexpr Integer infinity = std::numeric_limits<Integer>::max();

struct Catalogue {
    std::vector<Integer> encoded;
    std::vector<Integer> low_for_mixed;
    const std::vector<Integer>& zeros;
    unsigned block;

    void emit(Integer center, unsigned degree) {
        center = std::abs(center);
        if (center <= degree || center + degree >= 5300 * scale)
            throw std::runtime_error("a nonconstant formal mode meets zero or exceeds the doubled head cutoff");
        encoded.push_back(8 * center + degree);
    }

    // A reduced signed multiset has nondecreasing indices and no opposite pair.
    void low(int last, int last_sign, unsigned length, Integer center) {
        if (length) {
            if (std::abs(center) <= length)
                throw std::runtime_error("low relation meets zero");
            if (center > 0) emit(center, length);
            if (length <= 2) low_for_mixed.push_back(center);
        }
        if (length == 4) return;
        for (int i = std::max(last, 0); i < static_cast<int>(block); ++i) {
            for (int sign : {-1, 1}) {
                if (i == last && sign != last_sign) continue;
                low(i, sign, length + 1, center + sign * zeros[i]);
            }
        }
    }

    void run() {
        const auto end = std::lower_bound(zeros.begin(), zeros.end(), 2650 * scale);
        const unsigned count = static_cast<unsigned>(end - zeros.begin());
        if (count != 2713 || block == 0 || block >= count)
            throw std::runtime_error("unexpected block limits");
        // Only high plus high may exceed the census. All other modes fit below it.
        if (zeros[count-1] + 2*zeros[block-1] + 3 >= 3000*scale ||
                4*zeros[block-1] + 4 >= 3000*scale)
            throw std::runtime_error("an unbudgeted mode reaches the census boundary");
        encoded.reserve(95000000);
        low(-1, 0, 0, 0);
        for (unsigned i = block; i < count; ++i) {
            emit(zeros[i], 1);
            // Take B's sign positive. Absolute value then identifies overall conjugates.
            for (Integer x : low_for_mixed) {
                // Radius three also encloses the modes with only one A term.
                emit(zeros[i] + x, 3);
            }
            for (unsigned j = i; j < count; ++j) {
                emit(zeros[i] + zeros[j], 2);
                if (i != j) emit(zeros[j] - zeros[i], 2);
            }
        }
        std::sort(encoded.begin(), encoded.end());
        Integer mode_margin = infinity, zero_margin = infinity;
        Integer previous = 0, previous_radius = 0;
        std::size_t j = 0, singles = 0;
        for (Integer item : encoded) {
            Integer center = item / 8, radius = item % 8;
            mode_margin = std::min(mode_margin, center - previous - radius - previous_radius);
            if (mode_margin <= 0) throw std::runtime_error("formal modes overlap");
            previous = center;
            previous_radius = radius;
            while (j < zeros.size() && zeros[j] < center) ++j;
            // Degree one is exactly a chosen zero. The neighbouring modes are already disjoint.
            if (radius == 1) {
                if (j >= zeros.size() || zeros[j] != center)
                    throw std::runtime_error("singleton absent from census");
                ++singles;
                if (j) zero_margin = std::min(zero_margin, center - zeros[j-1] - 2);
                if (j+1 < zeros.size()) zero_margin = std::min(zero_margin, zeros[j+1] - center - 2);
            } else {
                if (j) zero_margin = std::min(zero_margin, center - zeros[j-1] - radius - 1);
                if (j < zeros.size()) zero_margin = std::min(zero_margin, zeros[j] - center - radius - 1);
            }
        }
        if (zero_margin <= 0 || singles != count)
            throw std::runtime_error("mode can coincide with a further beta zero");
        std::cout << "{\"initial_block\":" << block << ",\"linear_block\":" << count-block
                  << ",\"positive_modes\":" << encoded.size() << ",\"matched_singletons\":" << singles
                  << ",\"minimum_mode_margin\":" << mode_margin
                  << ",\"minimum_zero_margin\":" << zero_margin << "}\n";
    }
};

int main(int argc, char** argv) {
    try {
        if (argc != 2) throw std::runtime_error("usage: frequencies INITIAL_BLOCK < census");
        std::vector<Integer> zeros;
        Integer t;
        while (std::cin >> t) {
            if (t <= 1 || t >= 3000 * scale - 1 || (!zeros.empty() && t <= zeros.back() + 2))
                throw std::runtime_error("invalid census brackets");
            zeros.push_back(t);
        }
        if (!std::cin.eof() || zeros.size() != 3130) throw std::runtime_error("invalid census count");
        Catalogue catalogue{{}, {}, zeros, static_cast<unsigned>(std::stoul(argv[1]))};
        catalogue.run();
        return 0;
    } catch (const std::exception& e) {
        std::cerr << e.what() << '\n';
        return 1;
    }
}
