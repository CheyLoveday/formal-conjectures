// Independent trace exclusion using prime-square wheels and Euler's criterion.
// clang++ -O3 -std=c++17 verify.cpp -o verify
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

using U = std::uint64_t;
using W = __uint128_t;
constexpr unsigned period = 9*25*7*11*13*17;
constexpr W floor_d = W(31)*10000000000000000000ULL;
using Word = std::uint64_t;

unsigned power(unsigned a, unsigned n, unsigned p) {
    unsigned y=1;
    while(n) {
        if(n%2) y=y*a%p;
        a=a*a%p;
        n/=2;
    }
    return y;
}

bool prime(unsigned p) {
    for(unsigned i=2;i*i<=p;++i) if(p%i==0) return false;
    return p>=2;
}

U sqrt_floor(W n) {
    U r=0;
    for (U bit=U(1)<<48;bit;bit>>=1) {
        U s=r|bit;
        if(W(s)*s<=n) r=s;
    }
    if(W(r+1)*(r+1)<=n) throw std::range_error("square root out of range");
    return r;
}

struct Sieve {
    std::array<std::vector<Word>,80> masks;
    std::vector<std::vector<unsigned char>> tail;
    std::vector<unsigned> classes{0};
    U limit;

    Sieve(unsigned q, unsigned e, bool all_zero) {
        W n=4;
        for(unsigned i=0;i<e;++i) n*=q;
        if (n<=floor_d) throw std::range_error("vacant norm range");
        limit=sqrt_floor(n-floor_d);
        unsigned modulus=1;
        for(unsigned p=3;p<=691;p+=2) {
            if(!prime(p)) continue;
            // At e=7 the only ramified prime is the unknown field prime > floor_d.
            // At e=6 a zero can also come from ramification, so allow it outright.
            unsigned m=(p==3 || p==5)?p*p:p;
            std::vector<unsigned char> ok(m);
            unsigned offset=unsigned(n%m);
            for(unsigned i=0;i<m;++i) {
                unsigned value=(i*i + m - offset)%m;
                if(value%p) ok[i]=power(value%p,(p-1)/2,p)==p-1;
                else ok[i]=all_zero || (W(p)*p*floor_d<=n && value==0);
            }
            if(p<=17) {
                std::vector<unsigned> next;
                for(auto a:classes)
                    for(unsigned k=0;k<m;++k)
                        if(ok[(a+modulus*k)%m]) next.push_back(a+modulus*k);
                classes.swap(next);
                modulus*=m;
            } else if(p<80) {
                auto &group=masks[p];
                group.assign(p,0);
                for(unsigned start=0;start<p;++start)
                    for(unsigned j=0;j<64;++j)
                        if(ok[(start+U(j)*period)%p]) group[start]|=Word(1)<<j;
            } else {
                tail.push_back(std::move(ok));
            }
        }
        if(modulus!=period) throw std::logic_error("wheel incomplete");
    }

    template<unsigned p> Word block(U t) const {return masks[p][t%p];}

    U count() const {
        U hits=0;
        for (auto a:classes) {
            for (U t=a;t<=limit;t+=U(period)*64) {
                Word live=block<19>(t)&block<23>(t)&block<29>(t)&block<31>(t)
                        &block<37>(t)&block<41>(t)&block<43>(t)&block<47>(t);
                if(!live) continue;
                live &= block<53>(t)&block<59>(t)&block<61>(t)&block<67>(t)
                        &block<71>(t)&block<73>(t)&block<79>(t);
                while(live) {
                    U x=t+U(period)*__builtin_ctzll(live);
                    live&=live-1;
                    if(x>limit) continue;
                    bool keep=true;
                    for(const auto& keep_mod:tail)
                        if(!keep_mod[x%keep_mod.size()]) {keep=false;break;}
                    if(keep) {
                        std::cerr<<"candidate trace "<<x<<"\n";
                        ++hits;
                    }
                }
            }
        }
        return hits;
    }
};

int main(int argc,char **argv) {
    if(argc!=4) throw std::invalid_argument("verify exponent first_prime last_prime");
    unsigned e=std::stoul(argv[1]), lo=std::stoul(argv[2]), hi=std::stoul(argv[3]);
    if((e!=6 && e!=7) || lo<(e==6?2069u:701u) || hi>3400 || lo>hi)
        throw std::invalid_argument("range outside checked arithmetic domain");
    for (unsigned q=lo;q<=hi;++q) if(prime(q)) {
        Sieve s(q,e,e==6);
        std::cout<<q<<","<<s.limit<<","<<s.count()<<std::endl;
    }
}
