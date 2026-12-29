import json, sys
def load(path):
    s = open(path).read(); dec = json.JSONDecoder(); out = []; i = 0
    while i < len(s):
        while i < len(s) and s[i].isspace(): i += 1
        if i >= len(s): break
        o, j = dec.raw_decode(s, i); out.append(o); i = j
    return out
for d in load(sys.argv[1]):
    print('==', d['label'], 'N', d.get('N'), 'walks', d.get('walks'))
    if 'indep_original' in d:
        print(json.dumps(d, indent=1)); continue
    print(' P1', d['P1_pencil_intersection'])
    print(' P2', d['P2_identity'])
    print(' usage', d['usage_closed_forms'], ' indep', d['independence_exact'])
    for k, v in d['P3_modification'].items(): print('  ', k, v)
    print(' P4', d['P4_sat_stability_half_deletion'])
    print(' base', {k: round(v, 4) for k, v in d['base_normalized'].items()})
    for key in d:
        if key.startswith('E2'):
            print(' ', key)
            for nm, v in d[key].items():
                print('    %-10s w_r=%.4f (orig scale %.4f) Q=%.4f y=%.4f x_r=%.3f K=%.4f J=%.4f dw=%.4f dQ=%.4f dy=%.4f' % (nm, v['w_r'], v['w_r_orig_scale'], v['Q'], v['y'], v['x_r'], v['K'], v['J'], v['d_w_r_vs_orig'], v['d_Q'], v['d_y']))
