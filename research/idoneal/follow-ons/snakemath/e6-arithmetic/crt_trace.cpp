// Independent trace checker. A pair of coprime wheels enumerates eligible traces.
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using Word = uint64_t;
using Large = __uint128_t;

bool is_prime(unsigned n) {
    if (n<2) return false;
    for(unsigned d=2; d*d<=n; ++d) if(n%d==0) return false;
    return true;
}
Word floor_root(Large n) {
    Word r=static_cast<Word>(std::sqrt(static_cast<long double>(n)));
    while(Large(r+1)*(r+1)<=n) ++r;
    while(Large(r)*r>n) --r;
    return r;
}
unsigned symbol(unsigned a,unsigned p) {
    unsigned e=(p-1)/2, t=1;
    while(e) {
        if(e&1) t=t*a%p;
        a=a*a%p;
        e>>=1;
    }
    return t; // 0, 1, or p-1
}
struct Rule {
    unsigned prime;
    std::vector<unsigned char> pass;
};
struct Wheel {
    unsigned modulus=1;
    std::vector<unsigned> residues{0};
    void insert(const Rule& rule) {
        std::vector<unsigned> lifted;
        for(unsigned t=0;t<rule.prime;++t) for(unsigned a:residues) {
            unsigned x=a+modulus*t;
            if(rule.pass[x%rule.prime]) lifted.push_back(x);
        }
        residues.swap(lifted);
        modulus*=rule.prime;
    }
};
std::vector<Word> scan(unsigned exponent, Large N, Word xmax, Word vmax, unsigned last) {
    Wheel inner,outer;
    std::vector<Rule> tail;
    constexpr unsigned composed=41*43*47*53;
    std::vector<bool> fast(composed,true);
    for(unsigned r=3;r<=last;r+=2) if(is_prime(r)) {
        Rule rule{r,std::vector<unsigned char>(r)};
        for(unsigned x=0;x<r;++x) {
            unsigned residue=(x*x+r-static_cast<unsigned>(N%r))%r;
            rule.pass[x]=(residue==0 && (exponent==6 || r<=vmax))
                         || symbol(residue,r)==r-1;
        }
        if(r<=19) inner.insert(rule);
        else if(r<=37) outer.insert(rule);
        else if(r<=53) {
            for(unsigned a=0;a<r;++a)
                if(!rule.pass[a]) for(unsigned j=a;j<composed;j+=r) fast[j]=false;
        } else tail.push_back(std::move(rule));
    }
    // Find the inverse of the inner modulus once and sort the eligible outer
    // residues in t-space, where x=a+inner.modulus*t.
    unsigned inverse=0;
    while(Word(inverse)*inner.modulus%outer.modulus!=1) ++inverse;
    for(auto& y:outer.residues) y=Word(inverse)*y%outer.modulus;
    std::sort(outer.residues.begin(),outer.residues.end());
    std::vector<Word> hits;
    if (outer.residues.empty()) return hits;
    for(unsigned a:inner.residues) {
        if(a>xmax) continue;
        Word tmax=(xmax-a)/inner.modulus;
        unsigned offset=Word(inverse)*a%outer.modulus;
        Word end=Word(offset)+tmax;
        // Eligible t correspond to y=t+offset in the indicated inclusive interval.
        for(Word base=0;base<=end;base+=outer.modulus) {
            Word lo=base<offset?offset-base:0;
            Word hi=std::min<Word>(outer.modulus-1,end-base);
            auto it=std::lower_bound(outer.residues.begin(),outer.residues.end(),lo);
            for(;it!=outer.residues.end() && *it<=hi;++it) {
                Word x=a+Word(inner.modulus)*(base+*it-offset);
                if(!fast[x%composed]) continue;
                bool pass=true;
                for(const Rule& rule:tail) if(!rule.pass[x%rule.prime]) {pass=false;break;}
                if(pass) hits.push_back(x);
            }
        }
    }
    std::sort(hits.begin(),hits.end());
    return hits;
}
int main(int argc,char**argv) {
    if(argc==2 && std::string(argv[1])=="--control") {
        // For K=Q(sqrt(-163)), 41 splits and every prime below 41 is inert.
        // Powers of alpha=(1+sqrt(-163))/2 supply known positive trace hits.
        for(unsigned e:{6,7}) {
            Large N=4;
            for(unsigned i=0;i<e;++i) N*=41;
            Word expected=e==6?122958:459199;
            Word v=e==6?4880:59039;
            if(Large(expected)*expected+Large(163)*v*v!=N) return 1;
            auto hits=scan(e,N,expected,v,37);
            if(!std::binary_search(hits.begin(),hits.end(),expected)) return 1;
            // Independent scalar Euler-symbol computation through this endpoint.
            std::vector<Word> direct;
            for(Word x=0;x<=expected;++x) {
                bool ok=true;
                for(unsigned r=3;r<=37;r+=2) if(is_prime(r)) {
                    unsigned f=(x*x%r+r-static_cast<unsigned>(N%r))%r;
                    if(symbol(f,r)==1 || (f==0 && e==7 && r>v)) {ok=false;break;}
                }
                if(ok) direct.push_back(x);
            }
            if(direct!=hits) return 1;
            std::cout<<"exponent "<<e<<", known trace "<<expected<<", direct hits "<<direct.size()<<"\n";
        }
        return 0;
    }
    if(argc!=4) {std::cerr<<"usage: crt_trace EXPONENT FIRST_Q LAST_Q\n";return 2;}
    unsigned e=std::stoul(argv[1]), a=std::stoul(argv[2]), b=std::stoul(argv[3]);
    if((e!=6 && e!=7) || a>b || a<=(e==6?2063u:691u) || b>(e==6?2910u:3400u))
        throw std::invalid_argument("range");
    const Large lower=Large(31)*10000000000000000000ULL;
    std::cout<<"q,max_v,max_x,surviving_traces\n";
    for(unsigned q=a;q<=b;++q) if(is_prime(q)) {
        Large N=4;
        for(unsigned i=0;i<e;++i) N*=q;
        Word xmax=floor_root(N-lower),vmax=floor_root(N/lower);
        auto hits=scan(e,N,xmax,vmax,691);
        std::cout<<q<<","<<vmax<<","<<xmax<<","<<hits.size()<<std::endl;
        for(auto x:hits) std::cerr<<"exponent="<<e<<" q="<<q<<" x="<<x<<"\n";
    }
}
