// Independent checks of the published process's compiled filters and integer domains.
// Renaming main in the imported translation unit removes its implicit return 0.
// That renamed command is never called.
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wreturn-type"
#endif
#define main implementation_command
#include "../e7-arithmetic/norm_sieve.cpp"
#undef main
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#include <cstdlib>
#include <limits>

void require_review(bool success, const char* message) {
    if (!success) throw std::runtime_error(message);
}

unsigned powmod_review(unsigned a,unsigned n,unsigned p) {
    unsigned r=1;
    while (n>0) {
        if (n%2) r=r*a%p;
        a=a*a%p;
        n/=2;
    }
    return r;
}

int main() {
    // Separate sieve of Eratosthenes, independent of trial division in the search.
    std::vector<bool> isprime(3407,true);
    isprime[0]=isprime[1]=false;
    for (unsigned p=2;p*p<isprime.size();++p) if(isprime[p])
        for (unsigned m=p*p;m<isprime.size();m+=p) isprime[m]=false;
    U branches=0,residue_cases=0,mask_cases=0,wheel_cases=0;
    for (unsigned q=701;q<=3405;++q) {
        require_review(prime(q)==isprime[q],"prime predicate");
        if(!isprime[q]) continue;
        ++branches;
        Wide q2=Wide(q)*q, q4=q2*q2, n=4*q4*q2*q;
        U vmax=isqrt(n/LOWER), xmax=isqrt(n-LOWER);
        require_review(Wide(vmax)*vmax*LOWER<=n && Wide(vmax+1)*(vmax+1)*LOWER>n,"v bound");
        require_review(Wide(xmax)*xmax+LOWER<=n && Wide(xmax+1)*(xmax+1)+LOWER>n,"x bound");
        Sieve implementation(q,vmax,691);
        unsigned k=0;
        std::vector<unsigned> wheel_primes;
        for (unsigned l=3;l<=691;l+=2) if(isprime[l]) {
            auto& f=implementation.filters.at(k++);
            require_review(f.p==l,"filter prime");
            std::vector<bool> expected(l);
            const unsigned nmod=4*powmod_review(q%l,7,l)%l;
            for(unsigned t=0;t<l;++t) {
                unsigned rad=(t*t%l + l - nmod)%l;
                expected[t]=(rad==0) ? (l<=vmax) : (powmod_review(rad,(l-1)/2,l)==l-1);
                require_review(expected[t]==bool(f.allowed[t]),"Euler criterion filter disagreement");
                ++residue_cases;
            }
            if(l<=19) wheel_primes.push_back(l);
            if(l>=23 && l<=79) for(unsigned t=0;t<l;++t) for(unsigned bit=0;bit<64;++bit) {
                unsigned index=(t+U(bit)*(U(3)*5*7*11*13*17*19))%l;
                require_review(bool(implementation.mask[l][t]&(U(1)<<bit))==expected[index],"mask bit disagreement");
                ++mask_cases;
            }
        }
        require_review(k==implementation.filters.size(),"unexpected filter");
        // Validate every wheel residue on four independently selected branches, including extrema.
        if(q==701 || q==709 || q==2003 || q==3391) {
            std::vector<bool> in_wheel(WHEEL);
            for(auto t:implementation.wheel) {
                require_review(t<WHEEL && !in_wheel[t],"duplicate or out-of-bounds wheel residue");
                in_wheel[t]=true;
            }
            for(unsigned t=0;t<WHEEL;++t) {
                bool ok=true;
                for (unsigned j=0;j<wheel_primes.size();++j)
                    if(!implementation.filters[j].allowed[t%wheel_primes[j]]) {ok=false;break;}
                require_review(in_wheel[t]==ok,"wheel coverage");
                ++wheel_cases;
            }
        }
    }
    std::cout<<"prime branches "<<branches<<"\nEuler criterion comparisons "<<residue_cases
             <<"\nword-bit comparisons "<<mask_cases<<"\nwheel residues checked "<<wheel_cases<<"\n";
}
