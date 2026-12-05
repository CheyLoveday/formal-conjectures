#!/usr/bin/env python3
"""Independently count the required (i<=j, value sum <=X) index pairs by bisection."""
import bisect,re,subprocess

def values(X):
    p=subprocess.run(['./dump_generated','4',str(X)],check=True,text=True,capture_output=True)
    return [int(s) for s in p.stdout.splitlines()]

def main():
    for X,log in [(10**14,None),(10**18,'search_r4_1e18.stdout'),(10**20,'search_r4_1e20.stdout')]:
        v=values(X)
        assert v==sorted(set(v)) and (not v or v[0]==1)
        total=sum(bisect.bisect_right(v,X-a,i)-i for i,a in enumerate(v))
        print('BISECTION_PAIR_COUNT',X,'N',len(v),'pairs',total)
        if log:
            text=open(log).read()
            got=int(re.search(r'tested_a_le_b_pairs=(\d+)',text).group(1))
            n=int(re.search(r'N=(\d+)',text).group(1))
            assert total==got and len(v)==n
            assert 'COMPLETE ' in text and 'coprime_hits_including_repeated=0' in text
            print('MATCHES_COMPLETED_SEARCH_LOG',log)
if __name__=='__main__': main()
