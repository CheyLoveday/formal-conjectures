// Exact trace sieve for imaginary quadratic class-group exponent seven.
// clang++ -O3 -std=c++17 norm_sieve.cpp -o norm_sieve
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using U = uint64_t;
using Wide = __uint128_t;
constexpr unsigned LAST = 691;
constexpr uint32_t WHEEL = 3*5*7*11*13*17*19;
constexpr Wide LOWER = Wide(3100000000000000000ULL)*100;

U isqrt(Wide n) {
    U lo=0, hi=U(1)<<51;
    if (Wide(hi)*hi <= n) throw std::overflow_error("square root range");
    while(hi-lo>1) {
        U m=lo+(hi-lo)/2;
        if(Wide(m)*m<=n) lo=m;
        else hi=m;
    }
    return lo;
}

bool prime(unsigned n) {
    if(n<2) return false;
    for(unsigned p=2;p*p<=n;++p) if(n%p==0) return false;
    return true;
}

struct Filter {
    unsigned p;
    std::vector<unsigned char> allowed;
    std::vector<U> words;
};

struct Sieve {
    std::vector<Filter> filters;
    std::vector<uint32_t> wheel{0};
    std::array<std::vector<U>,LAST+1> mask;
    explicit Sieve(unsigned q,U vmax,unsigned end_prime) {
        Wide N=4;
        for(int i=0;i<7;++i) N*=q;
        unsigned modulus=1;
        for(unsigned p=3;p<=end_prime;p+=2) if(prime(p) && p<q) {
            std::vector<unsigned char> squares(p),allowed(p);
            for(unsigned x=0;x<p;++x) squares[x*x%p]=1;
            for(unsigned x=0;x<p;++x) {
                unsigned f=(x*x+p-static_cast<unsigned>(N%p))%p;
                allowed[x]=!squares[f] || (f==0 && p<=vmax);
            }
            if(p<=19) {
                std::vector<uint32_t> lifted;
                for(unsigned t=0;t<p;++t) for(auto a:wheel) {
                    auto x=a+t*modulus;
                    if(allowed[x%p]) lifted.push_back(x);
                }
                wheel.swap(lifted);
                modulus*=p;
            } else if(p<=79) {
                mask[p].resize(p);
                for(unsigned a=0;a<p;++a) {
                    U word=0;
                    for(unsigned j=0;j<64;++j) if(allowed[(a+U(j)*WHEEL)%p])
                        word|=U(1)<<j;
                    mask[p][a]=word;
                }
            }
            filters.push_back({p,std::move(allowed),{}});
        }
        if(modulus!=WHEEL) throw std::runtime_error("incomplete fixed wheel");
    }

    template<unsigned p> U keep(U word,U x) const {
        return word & mask[p][x%p];
    }

    std::vector<U> scan(U limit) const {
        std::vector<U> survivors;
        for(auto a:wheel) for(U x=a;x<=limit;x+=U(64)*WHEEL) {
            U m=keep<23>(~U(0),x);
            m=keep<29>(m,x); m=keep<31>(m,x); m=keep<37>(m,x);
            m=keep<41>(m,x); m=keep<43>(m,x); m=keep<47>(m,x);
            if(!m) continue;
            m=keep<53>(m,x); m=keep<59>(m,x); m=keep<61>(m,x);
            m=keep<67>(m,x); m=keep<71>(m,x); m=keep<73>(m,x); m=keep<79>(m,x);
            while(m) {
                unsigned j=__builtin_ctzll(m);
                m &= m-1;
                U v=x+U(j)*WHEEL;
                if(v>limit) continue;
                bool ok=true;
                for(const auto& f:filters) if(f.p>79 && !f.allowed[v%f.p]) {
                    ok=false;
                    break;
                }
                if(ok) survivors.push_back(v);
            }
        }
        std::sort(survivors.begin(),survivors.end());
        return survivors;
    }
};

// A scalar control uses trial reduction by all odd primes, including those
// encoded in wheel and words. A short cutoff produces actual positive hits.
void control() {
    constexpr U limit=5200000;
    for(auto q:{701,709}) for(auto end:{79,103}) for(auto vmax:{1,256}) {
        Sieve s(q,vmax,end);
        std::vector<U> direct;
        for(U x=0;x<=limit;++x) {
            bool ok=true;
            for(const auto& f:s.filters) if(!f.allowed[x%f.p]) {ok=false;break;}
            if(ok) direct.push_back(x);
        }
        if(direct!=s.scan(limit)) throw std::runtime_error("scalar disagreement");
    }
    // Force many positive controls across wheel periods and a short last word.
    // A field with all test primes inert is unnecessary for checking traversal.
    Sieve all(701,256,79);
    all.wheel={0,7,WHEEL-1};
    for(auto& v:all.mask) std::fill(v.begin(),v.end(),~U(0));
    auto hits=all.scan(U(65)*WHEEL+6);
    if(hits.size()!=196 || hits.front()!=0 || hits.back()!=U(65)*WHEEL)
        throw std::runtime_error("block endpoint");
}

int main(int argc,char**argv) {
    if(argc==2 && std::string(argv[1])=="--control") {control();std::cout<<"controls passed\n";return 0;}
    if(argc!=3) {std::cerr<<"usage: norm_sieve FIRST_Q LAST_Q, or --control\n";return 2;}
    unsigned first=std::stoul(argv[1]),last=std::stoul(argv[2]);
    if(first<701 || last>3400 || first>last) throw std::invalid_argument("q range");
    std::cout<<"q,max_v,max_x,wheel_residues,surviving_traces\n";
    for(unsigned q=first;q<=last;++q) if(prime(q)) {
        Wide n=4;
        for(int i=0;i<7;++i) n*=q;
        U vmax=isqrt(n/LOWER), xmax=isqrt(n-LOWER);
        Sieve s(q,vmax,LAST);
        auto hits=s.scan(xmax);
        std::cout<<q<<","<<vmax<<","<<xmax<<","<<s.wheel.size()<<","<<hits.size()<<std::endl;
        for(auto x:hits) std::cerr<<"trace q="<<q<<" x="<<x<<"\n";
    }
}
