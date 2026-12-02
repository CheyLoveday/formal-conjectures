// Positive multiset sums: remove one weighted median, then screen two halves modulo the first center.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>

using U = unsigned __int128;
using S = __int128;
constexpr unsigned bits = 96;
constexpr U scale = U(1)<<bits;
constexpr unsigned bucket_shift = bits-22;

U parse(const std::string& s) {
    if (s.empty()) throw std::runtime_error("empty integer");
    U result=0;
    for (char c : s) {
        if (c<'0' || c>'9' || result > (std::numeric_limits<U>::max()-(c-'0'))/10)
            throw std::runtime_error("invalid center");
        result=10*result+(c-'0');
    }
    return result;
}

std::string digits(U x) {
    if (!x) return "0";
    std::string out;
    while (x) {
        out.push_back('0'+static_cast<char>(x%10));
        x/=10;
    }
    std::reverse(out.begin(),out.end());
    return out;
}

struct Probe {
    S residue;
    unsigned quotient, pivot, length;
};

struct Search {
    std::vector<U> z, rem;
    unsigned K, split, count_limit;
    U v, guard, bound, half, screening;
    std::vector<Probe> probes;
    std::vector<std::uint64_t> buckets;
    std::vector<std::pair<std::size_t,std::size_t>> spans;
    std::vector<unsigned> path, saved, solution;
    std::uint64_t streamed=0, candidates=0;
    U lower, upper=std::numeric_limits<U>::max(), target=0;
    unsigned best_k=0, best_pivot=0;

    Search(std::vector<U> centers, unsigned limit, unsigned choice, unsigned guard_bits)
      : z(std::move(centers)), K(limit), split(choice), v(z.at(0)) {
        if (guard_bits<2 || guard_bits>64) throw std::runtime_error("invalid guard power");
        guard=scale>>guard_bits;
        lower=guard;
        if (K<1 || K>512 || z.size()<2 || v<=1 || v>10*scale)
            throw std::runtime_error("invalid search bounds");
        for (unsigned j=1;j<z.size();++j)
            if (z[j]<=z[j-1]+2 || z[j]>3000*scale) throw std::runtime_error("invalid interval order");
        bound=K*(v+1)+guard;
        if (z.back()-1<=bound) throw std::runtime_error("missing first excluded interval");
        while (z.size()>1 && z.back()-1>bound) z.pop_back();
        if (z.size()<2) throw std::runtime_error("no candidate ordinates");
        count_limit=static_cast<unsigned>(bound/(z[1]-1));
        half=bound/2+count_limit+1;
        screening=guard+K+count_limit;
        for (U t : z) rem.push_back(t%v);
        buckets.assign(static_cast<std::size_t>((v>>bucket_shift)/64)+1,0);
    }

    template<class Visitor> void walk(unsigned start, unsigned end, U sum, U residue, Visitor& visit) {
        if (!visit(sum,residue)) return;
        for (unsigned i=start; i<end && sum+z[i]<=half;++i) {
            U next=residue+rem[i];
            if (next>=v) next-=v;
            path.push_back(i);
            walk(i,end,sum+z[i],next,visit);
            path.pop_back();
        }
    }

    void mark(S center, U total, unsigned pivot, unsigned length) {
        const S lo=std::max<S>(0,center-static_cast<S>(screening));
        const S hi=std::min<S>(v-1,center+static_cast<S>(screening));
        if (hi<lo) return;
        probes.push_back({center,static_cast<unsigned>(total/v),pivot,length});
        const auto last=static_cast<std::size_t>(hi>>bucket_shift);
        for (auto b=static_cast<std::size_t>(lo>>bucket_shift); b<=last;++b)
            buckets[b/64] |= std::uint64_t(1)<<(b%64);
    }

    template<class Visitor> void each_probe(Visitor& emit) {
        for (unsigned j=1;j<z.size();++j) {
            auto make=[&](U sum,U residue) {
                const U total=z[j]+sum;
                if (total>bound+count_limit) return false;
                U r=rem[j]+residue;
                if (r>=v) r-=v;
                const S need=r ? static_cast<S>(v-r) : 0;
                const unsigned length=static_cast<unsigned>(path.size())+1;
                emit(need,total,j,length);
                if (need<static_cast<S>(screening)) emit(need+static_cast<S>(v),total,j,length);
                if (need+screening>=v) emit(need-static_cast<S>(v),total,j,length);
                return true;
            };
            // Orienting the indexed half differently at different pivots only changes work.
            walk(j<=split ? 1:j, j<=split ? j+1:z.size(),0,0,make);
        }
    }

    void make_probes() {
        std::size_t count=0;
        auto count_probe=[&](S,U,unsigned,unsigned){++count;};
        each_probe(count_probe);
        probes.reserve(count);
        auto store_probe=[&](S r,U total,unsigned j,unsigned length){mark(r,total,j,length);};
        each_probe(store_probe);
        if (probes.size()!=count) throw std::runtime_error("probe count differs on replay");
        std::sort(probes.begin(),probes.end(),[](const Probe& a,const Probe& b){
            return a.residue<b.residue;
        });
        std::size_t first=0, last=0;
        for (std::size_t b=0; b<buckets.size(); ++b) {
            const S start=static_cast<S>(b)<<(bucket_shift+6);
            const S stop=static_cast<S>(b+1)<<(bucket_shift+6);
            while (first<probes.size() && probes[first].residue<start-static_cast<S>(screening)) ++first;
            while (last<probes.size() && probes[last].residue<stop+static_cast<S>(screening)) ++last;
            spans.emplace_back(first,last);
        }
    }

    void find_pairs() {
        auto query=[&](U sum,U residue) {
            ++streamed;
            const auto bucket=static_cast<std::size_t>(residue>>bucket_shift);
            if (!(buckets[bucket/64] & (std::uint64_t(1)<<(bucket%64)))) return true;
            const S r=static_cast<S>(residue);
            const auto indices=spans[bucket/64];
            const auto finish=probes.begin()+indices.second;
            auto hit=std::lower_bound(probes.begin()+indices.first,finish,r-static_cast<S>(screening),
                [](const Probe& p,S value){return p.residue<value;});
            for (;hit!=finish && hit->residue<=r+static_cast<S>(screening);++hit) {
                S need=hit->residue;
                if (need<0) need+=static_cast<S>(v);
                if (need>=static_cast<S>(v)) need-=static_cast<S>(v);
                const U total=static_cast<U>(hit->quotient)*v+(need ? v-static_cast<U>(need) : 0);
                const U full=total+sum;
                const unsigned k=static_cast<unsigned>((full+v/2)/v);
                if (!k || k>K) continue;
                const U expected=k*v;
                const U gap=full>expected ? full-expected : expected-full;
                const unsigned radius=k+hit->length+static_cast<unsigned>(path.size());
                const U low=gap>radius ? gap-radius : 0;
                lower=std::min(lower,low);
                ++candidates;
                if (gap+radius<upper) {
                    upper=gap+radius;
                    target=total-z[hit->pivot];
                    best_pivot=hit->pivot;
                    best_k=k;
                    saved=path;
                }
            }
            return true;
        };
        walk(1,z.size(),0,0,query);
    }

    void recover() {
        if (!best_pivot) return;
        bool done=false;
        auto locate=[&](U sum,U) {
            if (sum==target && !done) {
                solution=saved;
                solution.insert(solution.end(),path.begin(),path.end());
                solution.push_back(best_pivot);
                done=true;
            }
            return !done && sum<target;
        };
        walk(best_pivot<=split ? 1:best_pivot,
             best_pivot<=split ? best_pivot+1:z.size(),0,0,locate);
        if (!done) throw std::runtime_error("lost upper-bound witness");
        std::sort(solution.begin(),solution.end());
        U sum=0;
        for (unsigned j:solution) sum+=z[j];
        const U expected=best_k*v;
        const U gap=sum>expected ? sum-expected : expected-sum;
        if (gap+solution.size()+best_k!=upper) throw std::runtime_error("witness radius mismatch");
    }

    void finish() {
        make_probes();find_pairs();recover();
        std::cout << "{\"eligible_other_ordinates\":" << z.size()-1
                  << ",\"maximum_terms_within_guard\":" << count_limit
                  << ",\"indexed_probes_including_wrap\":" << probes.size()
                  << ",\"streamed_half_sums\":" << streamed
                  << ",\"screen_hits_in_range\":" << candidates
                  << ",\"gap_lower_units\":\"" << digits(lower) << "\",\"gap_upper_units\":";
        if (best_pivot) std::cout << "\"" << digits(upper) << "\""; else std::cout << "null";
        std::cout << ",\"witness_multiplier\":" << best_k << ",\"witness_ordinate_indices\":[";
        for (unsigned i=0;i<solution.size();++i) {
            if (i) std::cout << ',';
            std::cout << solution[i]+1;
        }
        std::cout << "]}\n";
    }
};

int main(int argc,char** argv) {
    try {
        if (argc!=4) throw std::runtime_error("usage: sums MAX_MULTIPLIER PIVOT_SWITCH GUARD_BITS");
        std::vector<U> centers;
        std::string s;
        while (std::cin>>s) centers.push_back(parse(s));
        Search search(std::move(centers),std::stoul(argv[1]),std::stoul(argv[2]),std::stoul(argv[3]));
        search.finish();
    } catch(const std::exception& e) {
        std::cerr << e.what() << '\n';
        return 1;
    }
}
