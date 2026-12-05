import json, glob, os, time
from run_all import sim, PORTS
out = []
for design in PORTS:
    for src in [f'cand/{design}.v'] + sorted(glob.glob(f'mut/{design}__*.v')):
        name = 'AI one-shot candidate' if src.startswith('cand') else os.path.basename(src)[:-2].split('__')[1]
        t = time.time(); s = sim(design, src); out.append(dict(design=design, version=name, first_fail=s, secs=round(time.time() - t, 1)))
        print(design, name, s, flush=True)
json.dump(out, open('sim_results.json', 'w'), indent=1)
