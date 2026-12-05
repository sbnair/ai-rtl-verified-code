import subprocess, os, glob, time, json, re, shutil
OSS = '/home/claude/oss-cad-suite/bin'; env = dict(os.environ, PATH=OSS + ':' + os.environ['PATH'])
PORTS = {'sat_add8': ['signed [7:0] a', 'signed [7:0] b'], 'fifo4': ['push', 'pop', '[7:0] din'],
         'rr_arb4': ['[3:0] req'], 'evcnt16': ['inc']}
def tb(design, n, seed):
    decl = []; drive = []; conn = []
    for p in PORTS[design]:
        name = p.split()[-1]; decl.append(f'reg {p};'); drive.append(f'{name} = $random(seed);'); conn.append(f'.{name}({name})')
    return f'''`timescale 1ns/1ps
module tb; reg clk = 0; integer seed = {seed}, k; {' '.join(decl)}
  h_{design} h(.clk(clk), {', '.join(conn)});
  initial begin for (k = 0; k < {n}; k = k + 1) begin {' '.join(drive)} #1 clk = 1; #1 clk = 0; end
    $display("RESULT fails=%0d first_fail=%0d", h.fails, h.first_fail); $finish; end
endmodule
'''
def sim(design, src, n=10000, seeds=(1, 2, 3, 4, 5)):
    out = []
    for s in seeds:
        open('runs/tb.v', 'w').write(tb(design, n, s))
        subprocess.run(['iverilog', '-g2012', '-Iharness', '-o', 'runs/sim', src, f'harness/h_{design}.v', 'runs/tb.v'], env=env, check=True, capture_output=True)
        r = subprocess.run(['vvp', '-n', 'runs/sim'], env=env, capture_output=True, text=True).stdout
        m = re.search(r'fails=(\d+) first_fail=(-?\d+)', r); out.append(int(m.group(2)) if int(m.group(1)) else None)
    return out
def formal(design, src, engine):
    d = f'runs/f_{os.path.basename(src)[:-2]}_{engine.replace(" ", "_")}'
    shutil.rmtree(d, ignore_errors=True)
    mode = 'prove'
    sby = f'''[options]
mode {mode}
depth 20
[engines]
{engine}
[script]
read_verilog -formal -DFORMAL {os.path.basename(src)}
read_verilog -formal -DFORMAL h_{design}.v
prep -top h_{design}
[files]
{os.path.abspath(src)}
{os.path.abspath('harness/h_' + design + '.v')}
{os.path.abspath('harness/check.vh')}
'''
    open(d + '.sby', 'w').write(sby)
    t = time.time()
    r = subprocess.run(['timeout', '600', 'sby', '-f', d + '.sby'], env=env, capture_output=True, text=True).stdout
    el = time.time() - t
    status = 'PASS' if 'DONE (PASS' in r else 'FAIL' if 'DONE (FAIL' in r else 'UNKNOWN' if 'DONE (UNKNOWN' in r else 'TIMEOUT/ERR'
    step = re.findall(r'step (\d+)', r)
    return dict(status=status, secs=round(el, 2), cex_step=int(step[-1]) if status == 'FAIL' and step else None)
def main():
    res = []
    for design in PORTS:
        for src in [f'cand/{design}.v'] + sorted(glob.glob(f'mut/{design}__*.v')):
            name = 'AI one-shot candidate' if src.startswith('cand') else os.path.basename(src)[:-2].split('__')[1]
            s = sim(design, src)
            f1 = formal(design, src, 'abc pdr')
            f2 = formal(design, src, 'smtbmc yices')
            row = dict(design=design, version=name, sim_first_fail_per_seed=s, sim_detected=sum(x is not None for x in s), pdr=f1, kind=f2)
            res.append(row); print(json.dumps(row), flush=True)
    json.dump(res, open('results.json', 'w'), indent=1)
    
if __name__ == "__main__":
    main()
