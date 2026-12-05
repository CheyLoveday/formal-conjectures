// Count every specified-size selection for one actually underpaid last parent.
// Input: seam, word length, target parent p, selected size, then the whole word.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>

class Selections {
    int p, start, final_parent;
    std::vector<std::vector<int>> rows;
    std::vector<int> frozen, ranks, chosen, others, counts, arrivals;
    std::vector<char> finishes;

    int margin() {
        std::fill(finishes.begin(),finishes.end(),false);
        finishes[p]=true;
        bool changed=true;
        while (changed) {
            changed=false;
            for (int x:chosen) {
                if (x != final_parent && !finishes[x] && finishes[rows[x].back()]) {
                    finishes[x]=true;
                    changed=true;
                }
            }
        }
        for (int x:chosen) counts[x]=finishes[x] ? static_cast<int>(rows[x].size())-(x==p) : 0;
        do {
            changed=false;
            std::fill(arrivals.begin(),arrivals.end(),0);
            for (int x:chosen)
                for (int j=0;j<counts[x];++j) ++arrivals[rows[x][j]];
            for (int x:chosen) {
                const int lower=arrivals[x]+(x==start)-(x==p);
                if (lower>counts[x]) {
                    if (lower>static_cast<int>(rows[x].size())-(x==p))
                        throw std::logic_error("forced count exceeds available stack");
                    counts[x]=lower;
                    changed=true;
                }
            }
        } while (changed);
        for (int x:chosen)
            arrivals[x]=std::max(arrivals[x],counts[x]+(x==p)-(x==start));
        auto multiplicity=[&](int x){ return frozen[x]+arrivals[x]; };
        int result=2*ranks[p]-rows[p].back();
        for (int x=1;2*x<p;++x) result+=multiplicity(x)*multiplicity(p-x);
        if (p%2==0) {
            int n=multiplicity(p/2);
            result+=n*(n-1)/2;
        }
        return result;
    }

    void enumerate(int i,int left) {
        if (left==0) {
            int m=margin();
            if (m>best) {
                best=m;
                best_selection=chosen;
            }
            ++tested;
            return;
        }
        for (int j=i;j<=static_cast<int>(others.size())-left;++j) {
            chosen.push_back(others[j]);
            enumerate(j+1,left-1);
            chosen.pop_back();
        }
    }
public:
    int best=std::numeric_limits<int>::min();
    std::uint64_t tested=0;
    std::vector<int> best_selection;
    Selections(const std::vector<int>& word,int B,int parent,int size):
        p(parent),start(word[B-1]),final_parent(word[word.size()-2]),
        rows(1+*std::max_element(word.begin(),word.end())),frozen(rows.size()),
        ranks(rows.size()),chosen{p},counts(rows.size()),arrivals(rows.size()),finishes(rows.size()) {
        for (int i=0;i<B;++i) ++frozen[word[i]];
        for (int i=0;i+1<static_cast<int>(word.size());++i) {
            ++ranks[word[i]];
            if (i>=B-1) rows[word[i]].push_back(word[i+1]);
        }
        for (int x=0;x<static_cast<int>(rows.size());++x)
            if (x!=p && !rows[x].empty()) others.push_back(x);
        if (p<=0 || rows[p].empty() || size<1 || size>1+static_cast<int>(others.size()))
            throw std::invalid_argument("invalid selection");
        enumerate(0,size-1);
    }
};

int main() {
    int seam,length,p,k;
    if (!(std::cin>>seam>>length>>p>>k) || seam<3 || seam>=length) return 1;
    std::vector<int> word(length);
    for (int &x:word) if (!(std::cin>>x) || x<0) return 1;
    Selections s(word,seam,p,k);
    std::cout<<s.tested<<" "<<s.best;
    for (int x:s.best_selection) std::cout<<" "<<x;
    std::cout<<"\n";
}
