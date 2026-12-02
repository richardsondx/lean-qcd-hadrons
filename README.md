# lean-qcd-hadrons

[![Lean](https://github.com/richardsondx/lean-qcd-hadrons/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-qcd-hadrons/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


QCD and hadrons in Lean. The library builds the recorded problem-level layer of QCD: the plaquette action value is recorded as beta * (1 - trU / 3), the Wilson loop area-law exponent as sigma * area, the pair count for amplitude terms as n * (n - 1) / 2, and the flux tube string tension as e / l. It proves plaquette action positivity, doubling, and additivity in the coupling, Wilson loop exponent positivity, doubling, and additivity in the area, the pair count values at six and at two, and string tension positivity and doubling. It states the lattice Yang-Mills bootstrap class, the gluon amplitude class, the hadron spectrum class, and the strong CP class as recorded schema forms with named parameters. No bootstrap bound, amplitude count, spectrum result, or vacuum result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: plaquette algebra, Wilson loop algebra, and pair count algebra, with the QCD layer as recorded schema forms. Physlib holds one lattice QFT stub module and an API map, and no plaquette, Wilson loop, bootstrap, gluon, or amplitude content. This pilot builds the missing problem-level layer only, past that stub. The Standard Model pilot of this program holds electroweak bookkeeping only. This library records the QCD layer, which that pilot does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds Physlib/LatticeQFT/Basic.lean, a 22 line stub that calls itself a stub and a starting point for lattice QFT, plus an 89 line API map. The stub holds no definition of a plaquette, a Wilson loop, or a gauge field. This library builds the recorded problem-level layer past that start. The two layers are separate. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: plaquette 0 files in Physlib, 0 in Mathlib. Wilson loop 0 and 0. Bootstrap 0 in Physlib, 6 in Mathlib, all algebra and category theory files where bootstrap names a proof step, not a physics bound. Gluon 0 and 0. Hadron 0 and 0. Strong CP 0 and 0. Yang-Mills 0 and 0. Quantum chromodynamics 0 and 0. Physlib holds the LatticeQFT stub and API map named above. No Physlib or Mathlib file holds a plaquette action, a Wilson loop exponent, or a gluon amplitude count.

## What Lean has checked

Ten named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `plaquetteAction_pos` in [lean/QcdHadrons.lean](lean/QcdHadrons.lean): the plaquette action value is positive at positive coupling and trace value below 3. The positivity of beta and the bound on trU are hypotheses of the theorem.
- `plaquetteAction_double_beta` in [lean/QcdHadrons.lean](lean/QcdHadrons.lean): doubling the coupling doubles the plaquette action value.
- `plaquetteAction_add_beta` in [lean/QcdHadrons.lean](lean/QcdHadrons.lean): the plaquette action value is additive in the coupling.
- `wilsonExponent_pos` in [lean/QcdHadrons.lean](lean/QcdHadrons.lean): the Wilson loop exponent is positive at positive data. The positivity of sigma and of the area are hypotheses of the theorem.
- `wilsonExponent_double_sigma` in [lean/QcdHadrons.lean](lean/QcdHadrons.lean): doubling the string tension doubles the Wilson loop exponent.
- `wilsonExponent_add_area` in [lean/QcdHadrons.lean](lean/QcdHadrons.lean): the Wilson loop exponent is additive in the area.
- `pairCount_six` in [lean/QcdHadrons.lean](lean/QcdHadrons.lean): the pair count at six legs is 15. Six is the six-gluon case of the amplitude class.
- `pairCount_two` in [lean/QcdHadrons.lean](lean/QcdHadrons.lean): the pair count at two legs is 1.
- `stringTension_pos` in [lean/QcdHadrons.lean](lean/QcdHadrons.lean): the string tension is positive at positive data. The positivity of e and of l are hypotheses of the theorem.
- `stringTension_double_e` in [lean/QcdHadrons.lean](lean/QcdHadrons.lean): doubling the energy doubles the string tension. The length is nonzero, a hypothesis of the theorem.

Four statements sit in the same file, stated and not proved:

- `LatticeBootstrapStatement`: a recorded schema form of the lattice Yang-Mills bootstrap class, bench task lattice-yang-mills-bootstrap. `BootstrapClass` is a parameter that marks a bound value as a rigorous bootstrap bound on the plaquette of four-dimensional SU(2) lattice Yang-Mills theory in the recorded class. The schema says a positive bound value exists in the recorded class.
- `GluonAmplitudeStatement`: a recorded schema form of the gluon amplitude class, bench task gluon-amplitude-slp. `AmplitudeClass` is a parameter that marks a count value as an arithmetic operation count for the six-gluon squared matrix element in the recorded class. The schema says a positive count value exists in the recorded class.
- `HadronSpectrumStatement`: a recorded schema form of the hadron spectrum class, Commons PC-000166. `SpectrumClass` is a parameter that marks a mass value as a hadron resonance mass from QCD in the recorded class. The schema says a positive mass value exists in the recorded class.
- `StrongCPStatement`: a recorded schema form of the strong CP class, Commons PC-000144. `VacuumClass` is a parameter that marks an angle value as a QCD vacuum angle value in the recorded class. The schema says a positive angle value exists in the recorded class.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded plaquette class: plaquette action positivity, doubling, and additivity in the coupling.
- The recorded Wilson loop class: exponent positivity, doubling in the string tension, and additivity in the area.
- The recorded amplitude class: the pair count values at six legs and at two legs.
- The recorded flux tube class: string tension positivity and doubling in the energy.
- Recorded schema forms, in Lean, of the lattice Yang-Mills bootstrap class, the gluon amplitude class, the hadron spectrum class, and the strong CP class.

## What this project does not claim

- It does not build a bootstrap bound on any plaquette and it does not compute a gluon amplitude.
- It does not build a hadron spectrum and it does not solve the strong CP problem.
- It does not build link variables, a lattice, or a continuum limit.
- It does not rebuild the Physlib lattice QFT stub. That stub is a starting point with no problem-level content.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build QcdHadrons
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/QcdHadrons.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds a lattice QFT stub module and an API map, and no plaquette, Wilson loop, bootstrap bound, gluon, or amplitude content. Mathlib holds none of these topics. The Standard Model pilot of this program holds electroweak bookkeeping only. This project builds the recorded problem-level class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-t1.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-qcd-hadrons,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-qcd-hadrons: QCD and hadrons in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-qcd-hadrons}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
