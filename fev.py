import subprocess, os, time, re, shutil, sys, json
OSS = '/home/claude/oss-cad-suite/bin'; env = dict(os.environ, PATH=OSS + ':' + os.environ['PATH'])
def run(tag, src, harness, mode, engine, depth, tmo=300):
    d = f'runs/e_{tag}'; shutil.rmtree(d, ignore_errors=True)
    open(d + '.sby', 'w').write(f'''[options]
mode {mode}
depth {depth}
[engines]
{engine}
[script]
read_verilog -formal -DFORMAL {os.path.basename(src)}
read_verilog -formal -DFORMAL h_evcnt16.v
prep -top h_evcnt16
[files]
{os.path.abspath(src)}
{os.path.abspath(harness)}
{os.path.abspath('harness/check.vh')}
''')
    t = time.time(); r = subprocess.run(['timeout', str(tmo), 'sby', '-f', d + '.sby'], env=env, capture_output=True, text=True).stdout
    st = re.findall(r'DONE \((\w+)', r); steps = re.findall(r'step (\d+)', r)
    res = dict(tag=tag, mode=mode, engine=engine, status=st[-1] if st else 'TIMEOUT', secs=round(time.time() - t, 1), last_step=steps[-1] if steps else None)
    print(json.dumps(res), flush=True); return res
out = []
for v in ['evcnt16', 'evcnt16__M1_wraps_instead_of_saturating', 'evcnt16__M2_sat_flag_one_early']:
    src = ('cand/' if v == 'evcnt16' else 'mut/') + v + '.v'
    out.append(run(v + '_16_kind', src, 'harness/h_evcnt16.v', 'prove', 'smtbmc yices', 4))
    out.append(run(v + '_4_bmc', 'w4/' + v + '.v', 'w4/h_evcnt16.v', 'bmc', 'smtbmc yices', 24))
json.dump(out, open('formal_evcnt.json', 'w'), indent=1)
