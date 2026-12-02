# GAP, lean-qcd-hadrons

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: Rigorous bootstrap bounds on the plaquette of four-dimensional SU(2) lattice Yang-Mills theory, as a bench proof class. Source: open. Status: stated in Lean as a recorded schema form, LatticeBootstrapStatement, with `BootstrapClass` as a parameter, not proved. Bench id: lattice-yang-mills-bootstrap.
- G2: The fewest arithmetic operations for the six-gluon squared matrix element, as a bench proof class. Source: open. Status: stated in Lean as a recorded schema form, GluonAmplitudeStatement, with `AmplitudeClass` as a parameter, not proved. Bench id: gluon-amplitude-slp.
- G3: The resonance spectrum of conventional and exotic hadrons from QCD. Source: open. Status: stated in Lean as a recorded schema form, HadronSpectrumStatement, with `SpectrumClass` as a parameter, not proved. Commons id: PC-000166.
- G4: The strong CP problem in quantum chromodynamics: why the physical vacuum angle is small. Source: open. Status: stated in Lean as a recorded schema form, StrongCPStatement, with `VacuumClass` as a parameter, not proved. Commons id: PC-000144.
- G5: First-principles light-hadron fragmentation functions from QCD, and the hadronic vacuum polarization discrepancy in muon g-2. Source: open. Status: not built here. No fragmentation or vacuum polarization layer is defined in this file. Commons ids: PC-000167, PC-000162.
- G6: Real-time hadron scattering in lattice QCD on quantum hardware, and the internal structure of heavy-quark tetraquark and pentaquark candidates. Source: open. Status: not built here. Commons ids: PC-000223, PC-000165.
- G7: The link from the recorded algebra of this file to the lattice gauge theory layer: link variables on a lattice, gauge invariance of the Wilson action, and the continuum limit. Source: open in Lean. Physlib holds a lattice QFT stub module and an API map as a start. That start holds no plaquette content. The recorded class is proved in this file. The gauge theory layer is not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: plaquette action positivity, doubling, and additivity in the coupling, Wilson loop exponent positivity, doubling, and additivity, the pair count values at six and at two, and string tension positivity and doubling.
- It states the lattice Yang-Mills bootstrap class, the gluon amplitude class, the hadron spectrum class, and the strong CP class as recorded schema forms. It does not prove them.
- It does not build a bootstrap bound, a gluon amplitude, a hadron spectrum, or a vacuum angle result.
- It does not rebuild any Physlib field. Physlib holds a lattice QFT stub only, and this library builds the missing problem-level layer past that stub.
