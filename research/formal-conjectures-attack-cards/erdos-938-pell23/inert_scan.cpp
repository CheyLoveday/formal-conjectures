// Enumerate the regular inert residue chart for the two-coordinate Pell ansatz.
#include <array>
#include <cstdint>
#include <iostream>
#ifndef MODULUS
#define MODULUS 53
#endif

constexpr int p = MODULUS;
constexpr int D = 23;
int residue(int n) {
    int r = n % p;
    return r < 0 ? r + p : r;
}
struct F {
    int x = 0, y = 0;
    F operator+(F b) const { return {residue(x + b.x), residue(y + b.y)}; }
    F operator*(F b) const {
        return {residue(x * b.x + D * y * b.y), residue(x * b.y + y * b.x)};
    }
    F scale(int n) const { return {residue(n * x), residue(n * y)}; }
    F conjugate() const { return {x, residue(-y)}; }
    bool operator==(F b) const { return x == b.x && y == b.y; }
};
F power(F a, int n) {
    F out{1, 0};
    for (; n; n /= 2, a = a * a)
        if (n & 1) out = out * a;
    return out;
}
using Series = std::array<F, 23>;
std::array<std::array<int, 5>, 23> build_scales() {
    std::array<std::array<int, 5>, 23> out{};
    for (int n = 1; n <= 22; ++n)
        for (int i = 1; i <= 4; ++i)
            out[n][i] = residue(-(2 * n + i) * power({2 * n, 0}, p - 2).x);
    return out;
}
const auto scales = build_scales();
Series expand(std::array<F, 5> q) {
    Series h{};
    h[0] = {1, 0};
    for (int n = 1; n <= 22; ++n) {
        F sum{};
        for (int i = 1; i <= 4 && i <= n; ++i)
            sum = sum + (q[i] * h[n-i]).scale(scales[n][i]);
        h[n] = sum;
    }
    return h;
}
int main() {
    if (!(power({D, 0}, (p - 1) / 2) == F{p - 1, 0})) {
        std::cerr << "Expected an inert prime\n";
        return 1;
    }
    std::uint64_t tested = 0, passed_constant = 0, passed_linear = 0, passed_all = 0;
    // Rational scaling makes one of the two coordinates of gamma equal to 1.
    for (int chart = 0; chart <= p; ++chart) {
        F gamma = chart == p ? F{0, 1} : F{1, chart};
        F c = gamma * gamma;
        F c_inv = power(c, p * p - 2);
        F prefactor = power(gamma, p * p - 4);
        F q4 = (c.conjugate() * c_inv).scale(4);
        for (int dx = 0; dx < p; ++dx) {
            for (int dy = 0; dy < p; ++dy) {
                F d{dx, dy};
                F q1 = d * c_inv;
                F q3 = (d.conjugate() * c_inv).scale(2);
                for (int e = 0; e < p; ++e) {
                    ++tested;
                    auto h = expand({F{}, q1, c_inv.scale(e), q3, q4});
                    if ((prefactor * h[20]).y != 0) continue;
                    ++passed_constant;
                    if (!(prefactor * h[21] == (prefactor * h[19]).conjugate().scale(2)))
                        continue;
                    ++passed_linear;
                    if (!(prefactor * h[22] == (prefactor * h[18]).conjugate().scale(4)))
                        continue;
                    ++passed_all;
                    std::cout << "solution " << gamma.x << ' ' << gamma.y << ' '
                              << dx << ' ' << dy << ' ' << e << '\n';
                }
            }
        }
    }
    std::cout << "prime " << p << ", tested " << tested << ", constant "
              << passed_constant << ", linear " << passed_linear << ", all "
              << passed_all << '\n';
}
