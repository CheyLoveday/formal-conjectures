// Exact integer grouped MMRV checker for m4's 11-coordinate entropy vectors.
// Usage: grouped_mmrv_exact ORDER < ranks.txt ; ORDER is 2 or 3.
// Every coordinate is independently unused or assigned to one of U,V,Z,X_i;
// all ORDER+3 groups must be nonempty. Full (ORDER+4)^11 domain is scanned.
#include <array>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
enum { A=0,U=1,V=2,D=3,X=4,Z=5,T=6,Y=7,W=8,S=9,E=10 };
constexpr int n=11,N=1<<n;
inline int b(int i){return 1<<i;} inline bool has(int s,int i){return s&b(i);}
int close_mask(int s){
 while(true){int old=s;
  if(has(s,A))s|=b(A)|b(U)|b(X)|b(Z)|b(T);
  if(has(s,D))s|=b(V);
  if(has(s,E)&&(has(s,U)||has(s,V)))s|=b(U)|b(V)|b(E);
  if(has(s,U)&&has(s,V))s|=b(E);
  if(has(s,U)+has(s,X)+has(s,Z)+has(s,T)>=2)s|=b(A);
  if(has(s,X)+has(s,D)+has(s,Y)>=2)s|=b(X)|b(D)|b(Y);
  if(has(s,U)+has(s,D)+has(s,W)+has(s,S)>=2)s|=b(U)|b(D)|b(W)|b(S);
  if(has(s,Z)&&has(s,W))s|=b(Y); if(has(s,Z)&&has(s,Y))s|=b(W);
  if(has(s,W)&&has(s,Y))s|=b(Z);
  if(has(s,T)&&has(s,S))s|=b(Y); if(has(s,T)&&has(s,Y))s|=b(S);
  if(has(s,S)&&has(s,Y))s|=b(T);
  if(has(s,A)&&has(s,Y))s|=b(D);
  if(s==old)return s;
 }
}
string label(int s){const string names="AUVDXZTYWSE";string o;for(int i=0;i<n;i++)if(has(s,i))o+=names[i];return o.empty()?"0":o;}
int main(int argc,char**argv){
 if(argc!=2||(string(argv[1])!="2"&&string(argv[1])!="3")){cerr<<"ORDER must be 2 or 3\n";return 2;}
 int order=stoi(argv[1]),ng=order+3,base=order+4;
 array<int,N> rank;rank.fill(-1000000000);int m,v,nr=0;while(cin>>m>>v){rank[m]=v;nr++;}
 array<int,N> H;for(int s=0;s<N;s++){int c=close_mask(s);if(rank[c]<-1000000){cerr<<"missing rank\n";return 2;}H[s]=rank[c];}
 auto MI=[&](int a,int b,int c=0){return H[a|c]+H[b|c]-H[a|b|c]-H[c];};
 long long total=1;for(int i=0;i<n;i++)total*=base;
 long long scanned=0,violations=0;int worst=0;vector<int>wg;
 for(long long code=0;code<total;code++){
  vector<int>g(ng);long long q=code;for(int i=0;i<n;i++){int digit=q%base;q/=base;if(digit)g[digit-1]|=b(i);}
  bool full=true;for(int x:g)if(!x){full=false;break;}if(!full)continue;scanned++;
  int val=order*(MI(g[0],g[1])-MI(g[0],g[1],g[2]))-MI(g[0]|g[1],g[2]),xm=0;
  for(int j=0;j<order;j++){int x=g[3+j];val-=MI(g[0],g[1],x)+H[x];xm|=x;}val+=H[xm];
  if(val>0){violations++;if(val>worst){worst=val;wg=g;}if(violations<=20){cout<<"VIOLATION value="<<val<<" groups=";for(int j=0;j<ng;j++)cout<<(j?",":"")<<label(g[j]);cout<<"\n";}}
 }
 cout<<"order="<<order<<" input_ranks="<<nr<<" domain="<<total<<" scanned="<<scanned<<" violations="<<violations<<" worst_positive="<<worst;
 if(violations){cout<<" worst_groups=";for(size_t j=0;j<wg.size();j++)cout<<(j?",":"")<<label(wg[j]);}cout<<"\n";
 return violations?1:0;
}
