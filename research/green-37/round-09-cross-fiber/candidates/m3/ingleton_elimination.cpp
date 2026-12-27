#include <bits/stdc++.h>
using namespace std;

/*
Conservative Ingleton-violation filter, reconstructed from C3c Theorem 5.3's
four eliminations. A returned row is only a candidate, never an asserted
violation. Returning zero proves no ordered closed quadruple can violate
J(A,B;C,F) >= 0, provided join/meet/h pass the caller's lattice, monotonicity,
and submodularity checks.

J = join table, M = meet table, h = exact integer rank, all n by n.
Eliminations: diagonal/zero and common-meet (I(A;B) <= h(A meet B));
conditional-MI dominance; order dominance on C; and the top/exact-join
bound for unordered {C,F}. Processing C by increasing strict-subelement
count makes order elimination an induction on a minimal violating C.
*/
extern "C" int check(int n, int *J, int *M, long long *h, int cap, int *out) {
    int count = 0;
    long long top = *max_element(h, h + n);
    vector<vector<int>> subs(n);
    for (int i = 0; i < n; ++i)
        for (int j = 0; j < n; ++j)
            if (i != j && J[i*n+j] == i) subs[i].push_back(j);
    vector<int> ord(n);
    iota(ord.begin(), ord.end(), 0);
    sort(ord.begin(), ord.end(), [&](int a, int b) {
        return subs[a].size() < subs[b].size();
    });
    vector<long long> cm(n);
    vector<int> menu;
    for (int a = 1; a < n; ++a) for (int b = a + 1; b < n; ++b) {
        int ab = J[a*n+b];
        long long mi = h[a] + h[b] - h[ab];
        if (mi <= h[M[a*n+b]]) continue;
        menu.clear();
        for (int c : ord) {
            long long u = h[J[a*n+c]] + h[J[b*n+c]]
                        - h[J[ab*n+c]] - h[c];
            cm[c] = u;
            if (u >= mi) continue;
            bool skip = false;
            for (int t : subs[c]) if (cm[t] <= u) {
                skip = true;
                break;
            }
            if (skip) continue;
            long long z = mi - u - h[c] + top;
            for (int d : menu) {
                bool possible_top = cm[d] + h[d] < z;
                bool possible_join = cm[d] + h[d] + top - h[J[c*n+d]] < z;
                if (possible_top && possible_join) {
                    out[4*count] = a;
                    out[4*count+1] = b;
                    out[4*count+2] = c;
                    out[4*count+3] = d;
                    if (++count >= cap) return count;
                }
            }
            menu.push_back(c);
        }
    }
    return count;
}
