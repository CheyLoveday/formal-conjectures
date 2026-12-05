// Exact nearest relation for two distinct competing ordinates in coarse dyadic brackets.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>

using I = std::int64_t;

struct Closest {
    I gap = std::numeric_limits<I>::max();
    std::array<I, 6> witness{};
    I candidates = 0, hits = 0;
    void inspect(I sum, I v, int min_k, int cap, int i, int j, int a, int b) {
        // The common v grid is so much wider than any uncertainty that at most one k can hit.
        // For integer centers the closest multiple minimizes |sum-kv|-k as well, with upward
        // ties; the single-unit adjustment across a rounding boundary can at worst tie.
        I k = std::clamp((sum + v/2)/v, I(min_k), I(cap));
        I delta = std::abs(sum-k*v);
        I width = k+std::abs(a)+std::abs(b);
        I margin = delta-width;
        ++candidates;
        if (margin <= 0) ++hits;
        if (margin < gap) {
            gap=margin;
            witness={k,i+1,j+1,a,b,delta};
        }
    }
    void print() const {
        std::cout << "{\"candidate_pairs\":" << candidates << ",\"hits\":" << hits
                  << ",\"margin_units\":" << gap << ",\"witness_k_i_j_a_b_distance\":[";
        for (size_t i=0;i<witness.size();i++) std::cout << (i?",":"") << witness[i];
        std::cout << "]}";
    }
};

int main(int argc,char** argv) {
    if(argc!=2) return 2;
    const int cap=std::stoi(argv[1]);
    if(cap<2 || cap>640) return 2;
    const I scale=I(1)<<42;
    std::vector<I> zero; I t=0;
    while(std::cin>>t) {
        if(t<=1 || t>=3000*scale-1 || (!zero.empty() && t<=zero.back()+2)) return 2;
        zero.push_back(t);
    }
    if(!std::cin.eof() || zero.size()<3 || zero.size()>3130) return 2;
    const I v=zero.front(), n=I(zero.size());
    if(v<=8*cap || v>=10*scale) return 2;
    std::vector<std::vector<I>> multiples(cap+1,std::vector<I>(n));
    for(int p=1;p<=cap;++p) for(int i=1;i<n;++i) multiples[p][i]=p*zero[i];
    const I pad=v/2, upper=cap*v+pad;
    Closest plus, mixed;
    for(int p=1;p<cap;++p) for(int q=1;p+q<=cap;++q) {
        const auto& x=multiples[p]; const auto& y=multiples[q];
        const I lower=(p+q)*v-pad;
        int lo=1, hi=1;
        for(int i=1;i<n;++i) {
            // Mixed sign: lower <= p*C_i-q*C_j <= upper.
            while(lo<n && y[lo]<x[i]-upper) ++lo;
            if(hi<lo) hi=lo;
            while(hi<n && y[hi]<=x[i]-lower) ++hi;
            for(int j=lo;j<hi;j++) if(i!=j)
                mixed.inspect(x[i]-y[j],v,p+q,cap,i,j,p,-q);
            // Both positive: use i<j; all assignments of p,q still occur.
            if(i+1<n && x[i]+y[i+1]<=upper)
                for(int j=i+1;j<n && x[i]+y[j]<=upper;++j)
                    if(x[i]+y[j]>=lower)
                        plus.inspect(x[i]+y[j],v,p+q,cap,i,j,p,q);
        }
    }
    // A discarded sum has margin at least pad-2*cap for every admissible k.
    std::cout<<"{\"cap\":"<<cap<<",\"discarded_margin_lower\":"<<pad-2*cap<<",\"plus\":";
    plus.print();std::cout<<",\"mixed\":";mixed.print();std::cout<<"}\n";
}
