// One obstruction panel for every prime exponent left by the analytic argument.
// Output each prime p, trial q, count, then all indices still not obstructed.
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>

using u64 = std::uint64_t;

bool prime(int x) {
    if (x < 2) return false;
    for (int f=2; f<=x/f; ++f) if (x%f==0) return false;
    return true;
}

struct Powers {
    int q;
    std::vector<int> log_g, exp_g;
    explicit Powers(int q) : q(q), log_g(q), exp_g(q-1) {
        for (int g=2; g<q; ++g) {
            u64 x=1;
            int d=0;
            do {
                exp_g[d]=x;
                log_g[x]=d++;
                x=x*g%q;
            } while (x!=1);
            if (d==q-1) return;
        }
        throw std::runtime_error("primitive root missing");
    }
    std::vector<int> remaining(int p, const std::vector<int>& before) const {
        // q > p >= n, hence every i! is a unit. Use base logarithms modulo q-1.
        std::vector<int> logbase(p+1), exponent(p+1);
        u64 fact=1, e=1;
        for (int i=1; i<=p; ++i) {
            fact=fact*i%q;
            e=e*i%(q-1);
            logbase[i]=log_g[fact];
            exponent[i]=e;
        }
        std::vector<int> out;
        for (int n: before) {
            u64 s=0;
            for (int i=1; i<=n; ++i)
                s+=exp_g[u64(logbase[i])*exponent[n+1-i]%(q-1)];
            s%=q;
            if (s==0 || log_g[s]%p==0) out.push_back(n);
        }
        return out;
    }
};

int main() {
    for (int p=7; p<6000; ++p) if (prime(p)) {
        std::vector<int> live;
        for (int n=7; n<=p; ++n) live.push_back(n);
        for (int k=2; !live.empty(); k+=2) {
            if (k>1000) throw std::runtime_error("unresolved case");
            int q=k*p+1;
            if (!prime(q)) continue;
            live=Powers(q).remaining(p,live);
            std::cout << p << '\t' << q << '\t' << live.size();
            for (int n: live) std::cout << '\t' << n;
            std::cout << '\n';
        }
    }
}
