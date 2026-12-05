// Diagnostic dumper using the exact same Generator definition as the search.
#define main embedded_search_main
#include "search_r4_128.cpp"
#undef main
int main(int argc, char** argv) {
    if (argc != 3) return 2;
    Generator g((unsigned)std::stoul(argv[1]), parse_u128(argv[2]));
    for (u128 n : g.values) std::cout << str_u128(n) << '\n';
    return 0;
}
