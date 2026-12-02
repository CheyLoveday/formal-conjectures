// A second enumeration of the Riesz box, and the l1 ball for the scalar test.
// Invoke with RACE_CENSUS set, or give beta-census-3000.txt as the first argument.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using Integer=std::int64_t;
constexpr Integer scale=Integer{1}<<42;

struct Search {
    std::vector<Integer> zeros;
    std::vector<std::vector<Integer>> buckets;
    std::vector<int> degrees;
    int budget, dims;
    bool sparse;
    Integer visited=0, zero_hits=0, ordinate_hits=0;
    Search(const std::vector<Integer>& known, const std::vector<int>& box, int depth, bool ball)
        : zeros(known), degrees(box), budget(depth), dims(static_cast<int>(box.size())), sparse(ball) {
        Integer max_sum=0;
        if(sparse) max_sum=depth*known[dims-1]+depth;
        else for(int i=0;i<dims;++i) max_sum+=box[i]*(known[i]+1);
        buckets.resize(max_sum/scale+2);
        for(Integer g:known) {
            if(g-1>max_sum) break;
            Integer first=(g-budget-1)/scale,last=(g+budget+1)/scale;
            for(Integer b=first;b<=last;++b) buckets.at(b).push_back(g);
        }
    }
    void leaf(Integer x) {
        ++visited;
        if(x<0) return; // the negative targets follow by negating every coefficient
        // A near-zero negative sum is handled by its positive counterpart.
        if(x<=budget) ++zero_hits;
        for(auto g:buckets[x/scale]) if(std::abs(g-x)<=budget+1) ++ordinate_hits;
    }
    void visit(int i,int left,Integer sum) {
        int d=sparse?left:degrees[i];
        if(i+1==dims) {
            for(int k=-d;k<=d;++k) leaf(sum+k*zeros[i]);
        } else for(int k=-d;k<=d;++k) visit(i+1,sparse?left-std::abs(k):left,sum+k*zeros[i]);
    }
    void run(Integer expected) {
        visit(0,budget,0);
        std::cout<<(sparse?"ball":"box")<<" vectors="<<visited<<" zero_hits="<<zero_hits
                 <<" positive_hits="<<ordinate_hits<<"\n";
        if(visited!=expected || zero_hits!=1 || ordinate_hits!=dims)
            throw std::runtime_error("support or relation mismatch");
    }
};
int main(int argc,char**argv) {
    std::string source=argc>1?argv[1]:(std::getenv("RACE_CENSUS")?std::getenv("RACE_CENSUS"):
            "../../snakemath/prime-race/beta-census-3000.txt");
    std::ifstream input(source);
    std::vector<Integer> z; Integer u=0;
    while(input>>u) z.push_back(u);
    if(z.size()!=3130 || !std::is_sorted(z.begin(),z.end()) || z.front()<6*scale ||
       z.back()<2900*scale) throw std::runtime_error("beta-zero census mismatch");
    Search box(z,{5,5,3,3,3,2,2,2,1,1,1},28,false);
    box.run(140072625);
    Search ball(z,std::vector<int>(9),22,true);
    ball.run(2300409629);
}
