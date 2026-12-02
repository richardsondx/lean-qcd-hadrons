import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-qcd-hadrons, Tier 1 pilot

This library builds the recorded problem-level layer of
QCD and hadrons in Lean: the recorded plaquette action
value, the recorded Wilson loop area-law exponent, the
recorded pair count for amplitude terms, and the
recorded flux tube string tension. It states the
lattice Yang-Mills bootstrap class, the gluon amplitude
class, the hadron spectrum class, and the strong CP
class as recorded schema forms in the same file.

The proved layer is elementary real algebra. The
plaquette action value is recorded as
beta * (1 - trU / 3), the Wilson action per plaquette
for SU(3) with coupling beta and recorded trace value
trU, and this file proves its positivity, its doubling
in beta, and its additivity in beta. The Wilson loop
exponent is recorded as sigma * area, the exponent of
the area law with string tension sigma, and this file
proves its positivity, its doubling in sigma, and its
additivity in the area. The pair count is recorded as
n * (n - 1) / 2, and this file proves its value 15 at
n = 6, the six-gluon case, and its value 1 at n = 2.
The string tension is recorded as e / l, energy over
flux tube length, and this file proves its positivity
and its doubling in the energy.

The stated layer is the QCD layer. The lattice
Yang-Mills bootstrap class (bench task
lattice-yang-mills-bootstrap), the gluon amplitude
class (bench task gluon-amplitude-slp), the hadron
spectrum class (Commons PC-000166), and the strong CP
class (Commons PC-000144) are stated as recorded schema
forms with named parameters. Each one is labelled a
recorded schema form in its docstring. No bootstrap
bound, amplitude count, spectrum result, or vacuum
result of that layer is proved here. That layer is the
GAP step.

Physlib holds one lattice QFT stub module,
Physlib/LatticeQFT/Basic.lean, a 22 line file that
calls itself a stub and a starting point, plus an API
map. It holds no plaquette, Wilson loop, bootstrap,
gluon, or amplitude content. Mathlib holds none of
these topics. The audit is in the expansion run
workspace, file evidence/audit-t1.txt.

The OpenRSI problem classes this library records: the
QCD and hadron area of the high-energy Commons field,
with PC-000144 (the strong CP problem in quantum
chromodynamics), PC-000162 (hadronic vacuum
polarization discrepancy in muon g-2), PC-000165
(internal structure of heavy-quark tetraquark and
pentaquark candidates), PC-000166 (the resonance
spectrum of conventional and exotic hadrons from QCD),
PC-000167 (first-principles light-hadron fragmentation
functions from QCD), PC-000178 (the strong CP problem
and the physical QCD vacuum angle), and PC-000223
(real-time hadron scattering in lattice QCD on quantum
hardware) as the named area ids, and the bench tasks
lattice-yang-mills-bootstrap and gluon-amplitude-slp.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the QCD classes. It does not prove them.
GAP.md names each gap.
-/

namespace QcdHadrons

/-- The recorded plaquette action value:
beta * (1 - trU / 3), with coupling beta and recorded
trace value trU. This is the Wilson action per
plaquette for SU(3), with trU the real part of the
plaquette trace in the recorded class. -/
noncomputable def plaquetteAction (beta trU : ℝ) : ℝ :=
  beta * (1 - trU / 3)

/-- The recorded Wilson loop area-law exponent:
sigma * area, with string tension sigma and loop area.
The recorded Wilson loop value is the exponential of
minus this exponent. The file records the exponent
itself. -/
noncomputable def wilsonExponent (sigma area : ℝ) : ℝ :=
  sigma * area

/-- The recorded pair count: n * (n - 1) / 2, the
number of unordered pairs among n amplitude legs in
the recorded class. -/
noncomputable def pairCount (n : ℝ) : ℝ :=
  n * (n - 1) / 2

/-- The recorded flux tube string tension: e / l, with
energy e and flux tube length l. -/
noncomputable def stringTension (e l : ℝ) : ℝ := e / l

/-- A recorded schema form of the lattice Yang-Mills
bootstrap class, bench task
lattice-yang-mills-bootstrap. `BootstrapClass` is a
parameter: `BootstrapClass b` marks the bound value b
as a rigorous bootstrap bound on the plaquette of
four-dimensional SU(2) lattice Yang-Mills theory in
the recorded class. The schema says a positive bound
value exists in the recorded class. The bootstrap
bound itself, and the plaquette it bounds, are not
built here. That layer is the GAP step. This file does
not prove this statement. -/
def LatticeBootstrapStatement
    (BootstrapClass : ℝ → Prop) : Prop :=
  ∃ b : ℝ, BootstrapClass b ∧ 0 < b

/-- A recorded schema form of the gluon amplitude
class, bench task gluon-amplitude-slp.
`AmplitudeClass` is a parameter: `AmplitudeClass c`
marks the count value c as an arithmetic operation
count for the six-gluon squared matrix element in the
recorded class. The schema says a positive count value
exists in the recorded class. The amplitude itself,
and the fewest possible count, are not built here.
That layer is the GAP step. This file does not prove
this statement. -/
def GluonAmplitudeStatement
    (AmplitudeClass : ℝ → Prop) : Prop :=
  ∃ c : ℝ, AmplitudeClass c ∧ 0 < c

/-- A recorded schema form of the hadron spectrum
class, Commons PC-000166. `SpectrumClass` is a
parameter: `SpectrumClass m` marks the mass value m
as a hadron resonance mass from QCD in the recorded
class. The schema says a positive mass value exists in
the recorded class. The spectrum itself, conventional
and exotic, is not built here. That layer is the GAP
step. This file does not prove this statement. -/
def HadronSpectrumStatement
    (SpectrumClass : ℝ → Prop) : Prop :=
  ∃ m : ℝ, SpectrumClass m ∧ 0 < m

/-- A recorded schema form of the strong CP class,
Commons PC-000144. `VacuumClass` is a parameter:
`VacuumClass t` marks the angle value t as a QCD
vacuum angle value in the recorded class. The schema
says a positive angle value exists in the recorded
class. The strong CP problem itself, why the physical
angle is small, is not built here. That layer is the
GAP step. This file does not prove this statement. -/
def StrongCPStatement (VacuumClass : ℝ → Prop) : Prop :=
  ∃ t : ℝ, VacuumClass t ∧ 0 < t

/-- The plaquette action value is positive at positive
coupling and trace value below 3. The positivity of
beta and the bound on trU are hypotheses of the
theorem. -/
theorem plaquetteAction_pos {beta trU : ℝ}
    (hb : 0 < beta) (ht : trU < 3) :
    0 < plaquetteAction beta trU := by
  have h : (0:ℝ) < 1 - trU / 3 := by linarith
  unfold plaquetteAction
  exact mul_pos hb h

/-- Doubling the coupling doubles the plaquette action
value. -/
theorem plaquetteAction_double_beta (beta trU : ℝ) :
    plaquetteAction (2 * beta) trU
      = 2 * plaquetteAction beta trU := by
  unfold plaquetteAction
  ring

/-- The plaquette action value is additive in the
coupling: the value at a sum of two couplings is the
sum of the two values. -/
theorem plaquetteAction_add_beta (b1 b2 trU : ℝ) :
    plaquetteAction (b1 + b2) trU
      = plaquetteAction b1 trU
        + plaquetteAction b2 trU := by
  unfold plaquetteAction
  ring

/-- The Wilson loop exponent is positive at positive
data. The positivity of sigma and of the area are
hypotheses of the theorem. -/
theorem wilsonExponent_pos {sigma area : ℝ}
    (hs : 0 < sigma) (ha : 0 < area) :
    0 < wilsonExponent sigma area :=
  mul_pos hs ha

/-- Doubling the string tension doubles the Wilson
loop exponent. -/
theorem wilsonExponent_double_sigma (sigma area : ℝ) :
    wilsonExponent (2 * sigma) area
      = 2 * wilsonExponent sigma area := by
  unfold wilsonExponent
  ring

/-- The Wilson loop exponent is additive in the area:
the exponent at a sum of two areas is the sum of the
two exponents. -/
theorem wilsonExponent_add_area (sigma a1 a2 : ℝ) :
    wilsonExponent sigma (a1 + a2)
      = wilsonExponent sigma a1
        + wilsonExponent sigma a2 := by
  unfold wilsonExponent
  ring

/-- The pair count at six legs is 15. Six is the
six-gluon case of the amplitude class. -/
theorem pairCount_six : pairCount 6 = 15 := by
  unfold pairCount
  norm_num

/-- The pair count at two legs is 1. -/
theorem pairCount_two : pairCount 2 = 1 := by
  unfold pairCount
  norm_num

/-- The string tension is positive at positive data.
The positivity of e and of l are hypotheses of the
theorem. -/
theorem stringTension_pos {e l : ℝ} (he : 0 < e)
    (hl : 0 < l) : 0 < stringTension e l :=
  div_pos he hl

/-- Doubling the energy doubles the string tension.
The length is nonzero, a hypothesis of the theorem. -/
theorem stringTension_double_e {e l : ℝ} (hl : l ≠ 0) :
    stringTension (2 * e) l
      = 2 * stringTension e l := by
  unfold stringTension
  rw [mul_div_assoc]

end QcdHadrons

#print axioms QcdHadrons.plaquetteAction_pos
#print axioms QcdHadrons.plaquetteAction_double_beta
#print axioms QcdHadrons.plaquetteAction_add_beta
#print axioms QcdHadrons.wilsonExponent_pos
#print axioms QcdHadrons.wilsonExponent_double_sigma
#print axioms QcdHadrons.wilsonExponent_add_area
#print axioms QcdHadrons.pairCount_six
#print axioms QcdHadrons.pairCount_two
#print axioms QcdHadrons.stringTension_pos
#print axioms QcdHadrons.stringTension_double_e
