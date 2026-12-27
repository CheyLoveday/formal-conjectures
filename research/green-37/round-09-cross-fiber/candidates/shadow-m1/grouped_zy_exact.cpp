// Exact integer grouped Zhang--Yeung checker for m4's 11-coordinate vectors.
// Input: whitespace lines "mask integer_rank" on stdin, ranks at scale 30.
// Covers every assignment of 11 coordinates to {unused,U,V,Z,X}; all four
// groups must be nonempty.  This is 5^11 assignments, including permutations.
#include <array>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;

enum { A=0,U=1,V=2,D=3,X=4,Z=5,T=6,Y=7,W=8,S=9,E=10 };
constexpr int n=11, N=1<<n;
inline int b(int i){ return 1<<i; }
inline bool has(int s,int i){ return s&b(i); }

int close_mask(int s){
    while(true){
        int old=s;
        if(has(s,A)) s |= b(A)|b(U)|b(X)|b(Z)|b(T);
        if(has(s,D)) s |= b(V);
        if(has(s,E) && (has(s,U)||has(s,V))) s |= b(U)|b(V)|b(E);
        if(has(s,U)&&has(s,V)) s |= b(E);
        int ac=has(s,U)+has(s,X)+has(s,Z)+has(s,T);
        if(ac>=2) s |= b(A);
        int xy=has(s,X)+has(s,D)+has(s,Y);
        if(xy>=2) s |= b(X)|b(D)|b(Y);
        int ch=has(s,U)+has(s,D)+has(s,W)+has(s,S);
        if(ch>=2) s |= b(U)|b(D)|b(W)|b(S);
        if(has(s,Z)&&has(s,W)) s |= b(Y);
        if(has(s,Z)&&has(s,Y)) s |= b(W);
        if(has(s,W)&&has(s,Y)) s |= b(Z);
        if(has(s,T)&&has(s,S)) s |= b(Y);
        if(has(s,T)&&has(s,Y)) s |= b(S);
        if(has(s,S)&&has(s,Y)) s |= b(T);
        if(has(s,A)&&has(s,Y)) s |= b(D);
        if(s==old) return s;
    }
}

string label(int s){
    const string names="AUVDXZTYWSE";
    string out;
    for(int i=0;i<n;i++) if(has(s,i)) out+=names[i];
    return out.empty()?"0":out;
}

int main(){
    array<int,N> rank;
    rank.fill(-1000000000);
    int m,v,count=0;
    while(cin>>m>>v){ rank[m]=v; count++; }
    array<int,N> H;
    for(int s=0;s<N;s++){
        int c=close_mask(s);
        if(rank[c]<-1000000){ cerr<<"missing closed rank "<<c<<"\n"; return 2; }
        H[s]=rank[c];
    }
    auto MI=[&](int a,int b,int c=0){
        return H[a|c]+H[b|c]-H[a|b|c]-H[c];
    };
    auto ZY=[&](int u,int v,int z,int x){
        return 2*MI(u,v)-MI(z,x)-MI(z,u|v)-3*MI(u,v,z)-MI(u,v,x);
    };
    const long long total=48828125LL; // 5^11
    long long scanned=0, violations=0;
    int worst=0, wg[4]={0,0,0,0};
    for(long long code=0;code<total;code++){
        int g[4]={0,0,0,0};
        long long q=code;
        for(int i=0;i<n;i++){ int digit=q%5; q/=5; if(digit)g[digit-1]|=b(i); }
        if(!g[0]||!g[1]||!g[2]||!g[3]) continue;
        scanned++;
        int val=ZY(g[0],g[1],g[2],g[3]);
        if(val>0){
            violations++;
            if(val>worst){ worst=val; for(int j=0;j<4;j++)wg[j]=g[j]; }
            if(violations<=20)
                cout<<"VIOLATION value="<<val<<" groups="<<label(g[0])<<","
                    <<label(g[1])<<","<<label(g[2])<<","<<label(g[3])<<"\n";
        }
    }
    cout<<"input_ranks="<<count<<" scanned="<<scanned<<" violations="<<violations
        <<" worst_positive="<<worst;
    if(violations) cout<<" worst_groups="<<label(wg[0])<<","<<label(wg[1])<<","<<label(wg[2])<<","<<label(wg[3]);
    cout<<"\n";
    return violations?1:0;
}
