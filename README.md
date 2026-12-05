# AI-written RTL, verified - companion code
specs/SPECS.md   the four English specs given to the AI
cand/            the AI's one-shot RTL (unchanged)
mut/             10 single-line mutants (bug classes)
harness/         h_*.v reference models + properties; check.vh switches assert (FORMAL) / failure counting (sim)
w4/              4-bit copies of the counter + harness for concrete BMC traces
run_all.py       sim + formal (abc pdr, smtbmc yices) per version;  run_sim.py  random sim only;  fev.py  counter proofs
sim_results.json, formal_evcnt.json, runs/*.sby (+ logs)
Tools: OSS CAD Suite (Yosys 0.71+34, SymbiYosys, ABC, Yices, Icarus Verilog)
