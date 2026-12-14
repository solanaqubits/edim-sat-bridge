# Finite model preservation for decoded 3-CNF in Lean

A signed CNF can use fewer variables than its header declares. For instance,
the clause (1 ∨ 2 ∨ 3) has seven models on three variables and fourteen on four.
Dropping the unused variable silently changes the answer to a counting query.

This standalone Lean 4 package connects a checked signed-triple decoder to
[OpenAI family 378](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/378.md).
It keeps the declared domain Fin n, including variables absent from the clauses.
The [general result](Bridge/Laws.lean) preserves satisfaction pointwise and the
exact set of finite models. It also preserves the model count after the upstream
normalization. A [concrete proof](Bridge/Block.lean) gives a normalized count of
zero for all 380 clauses on 90 variables, without enumerating the assignments.

## Cite this release

solanaqubits (2026). *ED-IM SAT bridge: finite model preservation for decoded 3-CNF in Lean*
(version 0.1.0) [Software]. Zenodo. [https://doi.org/10.5281/zenodo.25201342](https://doi.org/10.5281/zenodo.25201342)

Use the version DOI above to cite the exact [v0.1.0 release](https://github.com/solanaqubits/edim-sat-bridge/releases/tag/v0.1.0).
The [project DOI](https://doi.org/10.5281/zenodo.25201341) covers all versions.
Machine-readable metadata is in [CITATION.cff](CITATION.cff).

For the timing analysis, cite the [ED-IM preprint](https://doi.org/10.5281/zenodo.25202988).
It extends the [original report](report/README.md) with subgroup confidence intervals,
per-input timing differences and a break-even calculation.

## Reproduce

Use a reviewed source archive, Linux, Python 3.11 or 3.12, Git and Lean via elan.
For a quick integrity check run the first command alone. The first Lake run
needs network access for the pinned public dependencies and the Mathlib cache.
No private checkout, credentials or prebuilt project objects are required.

```sh
python3 verify.py --hashes
export ELAN_TOOLCHAIN="$(cat lean-toolchain)"
export PATH="$(lean --print-prefix)/bin:$PATH"
lake exe cache get Mathlib
python3 verify.py
```

Expect a strict build, ten executable examples, a byte comparison with
[input.cnf](input.cnf), an [axiom inventory](evidence/axioms.txt) and nine
kernel replays. The verifier also reproduces the paired timing analysis.
The checksum list detects changes relative to this copy. Obtain the archive
digest independently when authenticating a download.

For the optional comparison stage use Go 1.24, a C toolchain and Linux with
Landlock support. Choose a new directory outside this tree.

```sh
tools="$PWD/../edim-comparison-tools"
bash tools.sh "$tools"
PATH="$tools/bin:$PATH" python3 verify.py --full
```

This extended command includes the core check. Comparator should accept the two
contracts covering seven results. A width-two goal and a changed variable bound
must fail for the [specified reasons](evidence/plan.json). The four files under
Challenges contain placeholder statements used only as Comparator inputs.
No solution imports them. The contracts and solutions were prepared together.
Comparator uses its default Lean kernel here. These tests check agreement with
the contract and do not substitute for independent review.

## Review the mathematical claim

1. [Decoder](Bridge/EDIM.lean) accepts n > 0 and rows with three distinct
   absolute indices in 1 through n. Signs determine polarities. It consumes
   arrays of integers, so file syntax is outside the formal statement.
2. [Decoded](Bridge/Decoded.lean) proves bounds and row lengths for every
   successful decode. [Translation](Bridge/Translate.lean) maps signed
   occurrences to finite sets. Use it only under the successful decode
   hypothesis since out-of-range indices would otherwise be dropped.
3. [Laws](Bridge/Laws.lean) gives pointwise, width, model_set, count,
   normalized_count and zero_iff. The normalization step uses the upstream
   SAT.count_normalize theorem. The width bound is three.
4. [OriginalSpec](Verification/OriginalSpec.lean) ties the full array to
   [the RUP proof](Verification/OriginalRup.lean). [Client](Client.lean)
   checks the row count, successful decoding, width and zero normalized count
   together. Its executable exports the same Lean constant in DIMACS format.
   An optional external cross-check is `cadical input.cnf` (UNSAT, exit 20).

This contribution concerns finite semantics. It makes no claim about the
running time or correctness of a full subexponential SAT algorithm. The two
[upstream files](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/Algorithms/SubexponentialSAT)
are included verbatim. Importing both copies into one Lake project can create
duplicate module names. Use a single provider for those modules.

## Separate empirical study

The [English research note](report/README.md) examines a different question.
On 768 synthetic inputs, the hint route took an extra 71.30 ms per corpus at
full coverage (paired 95% interval 38.60 to 103.49 ms). Recompute this endpoint
with `python3 report/reproduce.py`. The frozen ledger supports reanalysis only.
The formal example above is separate from the timed corpus.

See [citation metadata](CITATION.cff), [attribution](NOTICE) and [license](LICENSE).
