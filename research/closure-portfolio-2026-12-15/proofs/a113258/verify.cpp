// Independent checker. Entirely direct modular powering, no discrete logarithms.
#include <algorithm>
#include <cstdint>
#include <future>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>

using U = std::uint64_t;
using List = std::vector<int>;

void require(bool ok) {
    if (!ok) throw std::runtime_error("invalid certificate");
}

U power(U x, int e, int q) {
    U y=1;
    while (e) {
        if (e & 1) y=y*x%q;
        e >>= 1;
        x=x*x%q;
    }
    return y;
}

struct Trial { int p,q; List before,after; };
struct Stats {
    U pairs=0, tested=0, zero=0, primes=0, maxq=0;
    void add(const Stats& s) {
        pairs+=s.pairs;
        tested+=s.tested;
        zero+=s.zero;
        primes+=s.primes;
        maxq=std::max(maxq,s.maxq);
    }
};

Stats audit(const Trial& trial) {
    int p=trial.p, q=trial.q;
    Stats s;
    std::vector<U> residue(p+1);
    if (trial.before.size()==U(p-6)) {
        // For fixed i, u_j=(i!)^(j!) satisfies u_1=i!, u_j=u_(j-1)^j.
        // The term contributes to n=i+j-1.
        U fact=1;
        for (int i=1; i<=p; ++i) {
            fact=fact*i%q;
            U u=fact;
            for (int j=1; i+j-1<=p; ++j) {
                if (j>1) u=power(u,j,q);
                residue[i+j-1]+=u;
            }
        }
    } else {
        // Sparse rows. Use a separate direct modular evaluation at surviving n.
        List exponent(p+1,1);
        for (int j=1; j<=p; ++j) exponent[j]=U(exponent[j-1])*j%(q-1);
        for (int n: trial.before) {
            U base=1;
            for (int i=1; i<=n; ++i) {
                base=base*i%q;
                residue[n]+=power(base,exponent[n+1-i],q);
            }
        }
    }
    List actual;
    for (int n: trial.before) {
        U r=residue[n]%q;
        if (!r) ++s.zero;
        if (!r || power(r,(q-1)/p,q)==1) actual.push_back(n);
    }
    require(actual==trial.after);
    s.tested=trial.before.size();
    s.maxq=q;
    return s;
}

int main() {
    try {
        // Sieve independently, including 2,3,5 which the argument handles elsewhere.
        constexpr int cap=6000001;
        std::vector<bool> prime(cap+1,true);
        prime[0]=prime[1]=false;
        for (int i=2; i*i<=cap; ++i) if (prime[i])
            for (int j=i*i; j<=cap; j+=i) prime[j]=false;
        std::vector<Trial> work;
        Stats total;
        std::string row;
        for (int p=7; p<6000; ++p) if (prime[p]) {
            ++total.primes;
            List live;
            for (int n=7;n<=p;++n) live.push_back(n);
            total.pairs+=live.size();
            int previous=0;
            while (!live.empty()) {
                require(bool(std::getline(std::cin,row)));
                std::istringstream in(row);
                int a,q,k;
                require(bool(in>>a>>q>>k));
                require(a==p && q>p && q>previous && q<=cap && prime[q] && (q-1)%p==0);
                require(k>=0 && k<=int(live.size()));
                List left;
                for(int j=0;j<k;++j) {
                    int n;
                    require(bool(in>>n));
                    require(std::binary_search(live.begin(),live.end(),n));
                    require(left.empty() || left.back()<n);
                    left.push_back(n);
                }
                in>>std::ws;
                require(in.eof());
                work.push_back({p,q,live,left});
                previous=q;
                live=left;
            }
        }
        require(!std::getline(std::cin,row));
        constexpr int threads=4;
        std::vector<std::future<Stats>> jobs;
        for (int lane=0; lane<threads; ++lane) {
            jobs.push_back(std::async(std::launch::async,[lane,&work]{
                Stats result;
                for (U i=lane;i<work.size();i+=threads) result.add(audit(work[i]));
                return result;
            }));
        }
        for (auto& job: jobs) total.add(job.get());
        std::cout << "{\"prime_exponents\":" << total.primes << ",\"pairs\":" << total.pairs
                  << ",\"trials\":" << work.size() << ",\"residues\":" << total.tested
                  << ",\"zero_residues\":" << total.zero << ",\"largest_modulus\":" << total.maxq
                  << ",\"survivors\":0}\n";
    } catch (const std::exception& ex) {
        std::cerr << ex.what() << '\n';
        return 1;
    }
}
