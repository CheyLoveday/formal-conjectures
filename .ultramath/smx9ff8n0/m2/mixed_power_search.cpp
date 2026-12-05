// Exact bounded search for A*x^r + B*y^s = C*z^t.
// A,B,C run through all reduced 4-full kernels <= N_coeff (prime exponents 4..7).
// Every arithmetic value is a uint64_t and products are guarded by __uint128_t.
#include <algorithm>
#include <array>
#include <atomic>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
#ifdef _OPENMP
#include <omp.h>
#endif
using u64 = std::uint64_t;
using u128 = __uint128_t;
struct Term { u64 value, coeff, base; };
struct Target {
    unsigned mask = 0;
    std::array<u64,4> coeff{};
    std::array<u64,4> base{};
};
struct RawHit {
    u64 a,b,c; int r,s,t; u64 A,B,C,x,y,z;
    bool coprime,distinct;
};
static u64 mul_pow_le(u64 x,int e,u64 limit,u64 A) {
    u128 v=A;
    for(int i=0;i<e;++i) { v*=x; if(v>limit) return 0; }
    return (u64)v;
}
static bool prime_small(u64 n) {
    if(n<2) return false;
    if(n%2==0) return n==2;
    for(u64 d=3;d*d<=n;d+=2) if(n%d==0) return false;
    return true;
}
static void kernel_rec(u64 cur,std::size_t next,const std::vector<u64>& ps,u64 K,
                       std::vector<u64>& out) {
    out.push_back(cur);
    for(std::size_t i=next;i<ps.size();++i) {
        u128 p4=(u128)ps[i]*ps[i]*ps[i]*ps[i];
        if(p4>K/cur) break;
        u128 v=(u128)cur*p4;
        for(int e=4;e<=7;++e) {
            if(v>K) break;
            kernel_rec((u64)v,i+1,ps,K,out);
            v*=ps[i];
        }
    }
}
static std::vector<u64> kernels(u64 K) {
    std::vector<u64> ps;
    for(u64 p=2;;++p) {
        u128 p4=(u128)p*p*p*p;
        if(p4>K) break;
        if(prime_small(p)) ps.push_back(p);
    }
    std::vector<u64> out;
    kernel_rec(1,0,ps,K,out);
    std::sort(out.begin(),out.end());
    out.erase(std::unique(out.begin(),out.end()),out.end());
    return out;
}
static std::vector<Term> terms(int e,u64 N,const std::vector<u64>& ks) {
    std::vector<Term> v;
    for(u64 A:ks) for(u64 x=1;;++x) {
        u64 n=mul_pow_le(x,e,N,A);
        if(!n) break;
        v.push_back({n,A,x});
    }
    std::sort(v.begin(),v.end(),[](const Term&p,const Term&q){
        if(p.value!=q.value) return p.value<q.value;
        if(p.coeff!=q.coeff) return p.coeff<q.coeff;
        return p.base<q.base;
    });
    v.erase(std::unique(v.begin(),v.end(),[](const Term&p,const Term&q){
        return p.value==q.value;
    }),v.end());
    return v;
}
static void write_hit(const RawHit&h) {
    std::cout<<"RAW "<<h.a<<" "<<h.b<<" "<<h.c<<" exponents "<<h.r<<" "<<h.s<<" "<<h.t
      <<" coeff "<<h.A<<" "<<h.B<<" "<<h.C<<" bases "<<h.x<<" "<<h.y<<" "<<h.z
      <<" gcd(a,b) "<<std::gcd(h.a,h.b)<<" distinct "<<h.distinct
      <<" VALID "<<(h.coprime&&h.distinct)<<"\n";
}
int main(int argc,char**argv) {
    if(argc!=4||(std::strcmp(argv[3],"all")!=0&&std::strcmp(argv[3],"perm456")!=0)) {
        std::cerr<<"usage: mixed_power_search N K all|perm456\n"; return 2;
    }
    u64 N=std::strtoull(argv[1],nullptr,10),K=std::strtoull(argv[2],nullptr,10);
    std::string mode=argv[3];
    if(N<2||K<1) return 2;
    auto ks=kernels(K);
    std::cout<<"PARAM N "<<N<<" K "<<K<<" mode "<<mode<<"\nKERNELS "<<ks.size()<<" values";
    for(u64 A:ks) std::cout<<" "<<A;
    std::cout<<"\n";
    std::array<std::vector<Term>,8> tv;
    std::unordered_map<u64,Target> targets;
    for(int e=4;e<=7;++e) {
        tv[e]=terms(e,N,ks);
        targets.reserve(targets.size()+tv[e].size()*2);
        for(auto&u:tv[e]) {
            auto&rec=targets[u.value]; rec.mask|=1u<<(e-4);
            rec.coeff[e-4]=u.coeff; rec.base[e-4]=u.base;
        }
        std::cout<<"TERMS exponent "<<e<<" deduplicated "<<tv[e].size()<<"\n";
    }
    std::vector<std::array<int,3>> sigs;
    if(mode=="all") {
        for(int r=4;r<=7;++r) for(int s=4;s<=7;++s) for(int t=4;t<=7;++t)
            sigs.push_back({r,s,t});
    } else {
        for(int r=4;r<=6;++r) for(int s=4;s<=6;++s) for(int t=4;t<=6;++t)
            if(r!=s&&r!=t&&s!=t) sigs.push_back({r,s,t});
    }
    std::vector<std::pair<int,int>> pairs;
    for(auto q:sigs) {
        std::pair<int,int> p{q[0],q[1]};
        if(std::find(pairs.begin(),pairs.end(),p)==pairs.end()) pairs.push_back(p);
    }
    std::atomic<bool> found{false};
    u64 grand_pairs=0,grand_raw=0,grand_valid=0;
    for(auto[r,s]:pairs) {
        const auto&L=tv[r]; const auto&R=tv[s];
        std::cout<<"BEGIN_PAIR "<<r<<" "<<s<<" left "<<L.size()<<" right "<<R.size()<<"\n"<<std::flush;
        unsigned allowed=0;
        for(auto q:sigs) if(q[0]==r&&q[1]==s) allowed|=1u<<(q[2]-4);
        u64 tested=0,raw_count=0,valid_count=0;
        std::vector<RawHit> local;
        #pragma omp parallel
        {
            u64 mytested=0; std::vector<RawHit> mine;
            #pragma omp for schedule(static)
            for(std::ptrdiff_t i=0;i<(std::ptrdiff_t)L.size();++i) {
                if(found.load(std::memory_order_relaxed)) continue;
                for(const auto&v:R) {
                    if(v.value>N-L[i].value) break;
                    ++mytested;
                    u64 sum=L[i].value+v.value;
                    auto it=targets.find(sum);
                    if(it==targets.end()) continue;
                    unsigned mask=it->second.mask&allowed;
                    if(!mask) continue;
                    for(int t=4;t<=7;++t) if(mask&(1u<<(t-4))) {
                        RawHit h{L[i].value,v.value,sum,r,s,t,L[i].coeff,v.coeff,it->second.coeff[t-4],
                          L[i].base,v.base,it->second.base[t-4],std::gcd(L[i].value,v.value)==1,
                          L[i].value!=v.value};
                        mine.push_back(h);
                        if(h.coprime&&h.distinct) found.store(true,std::memory_order_relaxed);
                    }
                }
            }
            #pragma omp critical
            { tested+=mytested; local.insert(local.end(),mine.begin(),mine.end()); }
        }
        for(const auto&h:local) {
            ++raw_count; if(h.coprime&&h.distinct) ++valid_count; write_hit(h);
        }
        grand_pairs+=tested; grand_raw+=raw_count; grand_valid+=valid_count;
        std::cout<<"END_PAIR "<<r<<" "<<s<<" pairs "<<tested<<" raw "<<raw_count
          <<" valid "<<valid_count<<"\n"<<std::flush;
        if(found.load()) break;
    }
    std::cout<<"SUMMARY pairs "<<grand_pairs<<" raw_matches "<<grand_raw
      <<" valid_witnesses "<<grand_valid<<" stopped_on_hit "<<found.load()<<"\n";
    if(found.load()) std::cout<<"COMPLETENESS interrupted_after_first_valid_witness\n";
    else std::cout<<"COMPLETENESS exhaustive_for_declared_term_sets_and_signatures\n";
    return found.load()?0:1; // completed null search distinguishes itself by exit 1
}
