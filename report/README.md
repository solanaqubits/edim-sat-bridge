# When a smaller unsatisfiable formula costs more to find

**A paired measurement of proof-producing SAT on 768 synthetic inputs**
solanaqubits · ED-IM v0.8 · Research note, December 2026

[Read the extended preprint and download its analysis script](https://doi.org/10.5281/zenodo.25202988).
It uses the same 768 inputs and adds a sensitivity analysis.

## Abstract

Can a small structural hint save time when every input still needs a checked answer? On a fixed corpus of 380-clause formulas, our detector selected 303 of 768 inputs. Every selected subformula was unsatisfiable, with a median of just 24 clauses. The hint route saved 10.69 ms across the selected inputs. Examining the 465 remaining inputs added 82.00 ms. At full coverage the hint route cost **71.30 ms more per corpus** (paired 95% bootstrap interval 38.60 to 103.49 ms), a 2.93% increase relative to direct solving.

## Scope and related work

[OpenAI family 378](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/378.md) concerns an asymptotic time and space bound for exact counting and SAT. Our experiment timed a conventional CaDiCaL process and a certificate verifier. It neither implements that asymptotic algorithm nor tests its complexity bound. The [companion Lean package](../README.md) connects our input representation to the finite semantics used by family 378.

The distinction matters for preprocessing. If a subset of clauses has no model, any model of the full formula would yield a contradiction. A model of the subset alone says little about the remaining clauses. Even on the same three variables, a single clause x ∨ y ∨ z has seven models and adding ¬x ∨ y ∨ z leaves six. We therefore use a one-sided shortcut for UNSAT and retain the original variable domain for any exact count.

## Design

We reused 384 seed pairs (41000–41383) from a known corpus. Each pair has a satisfiable control and a formula with an independently placed contradictory parity core on the edges of K₃,₃. Each formula has 90 variables and 380 clauses. The first 152 clauses admit a model even for the unsatisfiable inputs. The SAT arm rotates among natural background, an isolated parity decoy and a linked decoy. This is a performance experiment on a known mixture. Generalization to a new generator was outside the protocol.

1. Group the visible clauses by unordered variable triple and sign parity. Count distinct sign patterns. Select triples with at least three patterns in a group. Also select all vertices of two-edge paths among triples with at least two patterns in one group, with adjacency defined by exactly one shared variable.
2. If any variables were selected, expand twice through triples with repeated patterns in the full input. Retain clauses whose variables all lie in the resulting set, preserving original order. Otherwise go straight to the full input.
3. Solve the reduced input with CaDiCaL. For a local UNSAT proof, translate the original clause IDs by their positions and allocate fresh IDs above the full input size. Check the lifted proof against the full formula. A local SAT result requires a full solve. An invalid witness terminates the experiment.
4. Compare against solving the full formula directly. Alternate which route goes first across seeds, arms and repetitions. Include detection, extraction, DIMACS preparation, process wait, witness I/O, ID translation and Python verification in the timed path. Keep generation, historical hash checks and Lean audits outside both timers.

The archived run used Python 3.12.3, Lean 4.33.1 and its bundled CaDiCaL with plain mode and text LRAT on a single pinned CPU. The interval resamples 384 clusters with replacement, keeping both formulas and all three repetitions together. We used 10,000 draws with Python Random(408) and ordered ranks 250 and 9,750.

## Measurements

| Route | Run 1 (s) | Run 2 (s) | Run 3 (s) | Mean (s) |
| --- | ---: | ---: | ---: | ---: |
| Full | 2.44515 | 2.41705 | 2.43314 | 2.43178 |
| Hint | 2.46291 | 2.50636 | 2.53999 | 2.50309 |

Each route made 768 external calls per repetition. There were no local SAT fallbacks in the main run. A separate positive SAT control exercised the fallback. A deliberately wrong ID mapping was rejected. The 303 reduced inputs had 24, 25, 26, 27 and 28 clauses in 229, 54, 12, 7 and 1 cases respectively.

On the selected inputs the gross savings averaged 0.232 s per corpus before 0.221 s of detection, extraction and remapping costs. On the unselected inputs the extra time was dominated by detection. The mean difference was positive under both orders (+0.068 ms per formula with direct first, +0.118 ms with hint first). A one-clause control took a median 1.319 ms of process wait. This includes startup and I/O, so subtracting it cannot isolate solver search time. No energy was measured.

The historical compiled checker audited two final witnesses per formula, 1,536 records in total. Three separately checked examples (41000, 41093 and 41258) are outside this archive. Those examples establish lifting on those instances. The 380-clause demonstration in the companion package is a separate input.

## Reproduction and provenance

Run `python3 reproduce.py` in this directory. It checks the decompressed ledger hash, unique seed/arm pairs, selected clause IDs, all timed totals and the clustered bootstrap against [the archived summary](summary.json). The [ledger](cases.jsonl.gz) stores timings, IDs and digests. This reproduces the analysis only. Regenerating all inputs and witnesses or reproducing the machine timings would require the full experimental environment.

The manuscript and reconciliation script were prepared with Codex from the recorded data. This is an independent study without endorsement from OpenAI.
