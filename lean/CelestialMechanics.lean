import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-celestial-mechanics, Tier 1 pilot

This library builds the recorded problem-level layer of
celestial mechanics in Lean: the recorded moment of
inertia term, the recorded central configuration
multiplier, the recorded moment of inertia of the
Lagrange equilateral configuration, the recorded
Lagrange-Jacobi rate, and the recorded change of the
moment of inertia. It states the three-body periodic
orbit class, the choreography stability class, the
central configuration class, and the Saari class as
recorded schema forms in the same file.

The proved layer is elementary real algebra. The
moment of inertia term is recorded as m * r^2, and
this file proves its positivity and its factor 4
growth when the distance doubles. The central
configuration multiplier is recorded as U / I, the
recorded positive potential magnitude over the moment
of inertia value, and this file proves its positivity
and its doubling in the potential. The Lagrange
inertia is recorded as m * a^2, the moment of inertia
of three equal masses m at mutual distance a, and
this file proves its positivity and its centroid sum
form, three terms of m * (a^2 / 3). The Lagrange-Jacobi
rate is recorded as 4 * T + 2 * U, and this file
proves its doubling form and its positivity above the
virial bound. The change of the moment of inertia is
recorded as I2 - I1, and this file proves it vanishes
on a constant inertia and is positive on a growing
inertia.

The stated layer is the dynamics layer. The three-body
periodic orbit class (bench task
three-body-periodic-orbits), the choreography
stability class (bench task three-body-periodic-orbits-v2),
the central configuration class (bench task
central-configurations-n8), and the Saari class
(Commons PC-000680) are stated as recorded schema
forms with named parameters. Each one is labelled a
recorded schema form in its docstring. No orbit,
stability, configuration, or Saari result of that
layer is proved here. That layer is the GAP step.

Physlib holds a start for this field:
ClassicalMechanics/OrbitalMechanics holds the vis-viva
file only. Physlib holds zero files on three-body
problems, central configurations, Saari's conjecture,
and choreographies. Its moment of inertia files are
pendulum, point-particle, and rigid-body files, not
celestial mechanics files. Mathlib holds none of these
topics. The audit is in the expansion run workspace,
file evidence/audit-z2.txt.

The OpenRSI problem classes this library records: the
celestial mechanics area of the nonlinear dynamics
Commons field, with PC-000679 (almost-everywhere
global existence in spatial Newtonian gravitation),
PC-000680 (Saari's constant moment-of-inertia
conjecture for planar gravitation), PC-000681
(finiteness of planar Newtonian central configurations
for fixed masses), PC-000699 (Birkhoff's retrograde
global-section conjecture), and PC-000712 (phase-space
measure of oscillatory motions in the planar three-body
problem) as the named area ids, and the bench tasks
three-body-periodic-orbits, three-body-periodic-orbits-v2,
and central-configurations-n8.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the dynamics classes. It does not prove them.
GAP.md names each gap.
-/

namespace CelestialMechanics

/-- The recorded moment of inertia term of one mass:
m * r^2, with mass m and distance r from the centre of
mass. -/
def momentOfInertia (m r : ℝ) : ℝ := m * r ^ 2

/-- The recorded central configuration multiplier:
U / I, with U the recorded positive potential magnitude
and I the moment of inertia value. A central
configuration is a configuration whose acceleration
vector is this multiplier times its position vector,
in the recorded class. -/
noncomputable def centralLambda (U I : ℝ) : ℝ := U / I

/-- The recorded moment of inertia of the Lagrange
equilateral configuration: m * a^2, for three equal
masses m at mutual distance a. Each mass sits at
distance a / sqrt 3 from the centroid, so the three
terms sum to m * a^2. -/
def lagrangeInertia (m a : ℝ) : ℝ := m * a ^ 2

/-- The recorded Lagrange-Jacobi rate: 4 * T + 2 * U,
the second derivative of the moment of inertia in the
recorded class, with kinetic energy T and potential
energy U. For gravitation U is negative. -/
def jacobiRate (T U : ℝ) : ℝ := 4 * T + 2 * U

/-- The recorded change of the moment of inertia:
I2 - I1, from value I1 to value I2. -/
def inertiaChange (I1 I2 : ℝ) : ℝ := I2 - I1

/-- A recorded schema form of the planar three-body
periodic orbit class, bench task
three-body-periodic-orbits. `OrbitClass` is a
parameter: `OrbitClass T` marks the period value T as
the period of a periodic orbit of the planar three-body
problem in the recorded class. The schema says a
positive period exists in the recorded class. The
orbit itself, and any computer-assisted proof of it,
is not built here. That layer is the GAP step. This
file does not prove this statement. -/
def ThreeBodyOrbitStatement (OrbitClass : ℝ → Prop) :
    Prop :=
  ∃ T : ℝ, OrbitClass T ∧ 0 < T

/-- A recorded schema form of the three-body
choreography stability class, bench task
three-body-periodic-orbits-v2. `StabilityClass` is a
parameter: `StabilityClass s` marks the value s as a
stability margin of a three-body choreography in the
recorded class. The schema says a positive margin
exists in the recorded class. The stability itself,
linear or nonlinear, is not built here. That layer is
the GAP step. This file does not prove this
statement. -/
def ChoreographyStabilityStatement
    (StabilityClass : ℝ → Prop) : Prop :=
  ∃ s : ℝ, StabilityClass s ∧ 0 < s

/-- A recorded schema form of the central configuration
class, bench task central-configurations-n8.
`ConfigClass` is a parameter: `ConfigClass lam` marks
the multiplier value lam as the multiplier of a central
configuration of eight equal masses in the plane, in
the recorded class. The schema says a positive
multiplier exists in the recorded class. The
configuration itself, and any count of configurations,
is not built here. That layer is the GAP step. This
file does not prove this statement. -/
def CentralConfigurationStatement
    (ConfigClass : ℝ → Prop) : Prop :=
  ∃ lam : ℝ, ConfigClass lam ∧ 0 < lam

/-- A recorded schema form of Saari's constant
moment-of-inertia class, Commons PC-000680.
`SaariClass` is a parameter: `SaariClass I` marks the
value I as a constant moment of inertia of a planar
gravitational motion in the recorded class. The schema
says a positive constant inertia value exists in the
recorded class. Saari's conjecture itself, that a
constant moment of inertia forces a homographic
motion, is not built here. That layer is the GAP step.
This file does not prove this statement. -/
def SaariStatement (SaariClass : ℝ → Prop) : Prop :=
  ∃ I : ℝ, SaariClass I ∧ 0 < I

/-- The moment of inertia term is positive at positive
data. The positivity of m and of r are hypotheses of
the theorem. -/
theorem momentOfInertia_pos {m r : ℝ} (hm : 0 < m)
    (hr : 0 < r) : 0 < momentOfInertia m r := by
  unfold momentOfInertia
  positivity

/-- Doubling the distance multiplies the moment of
inertia term by 4. -/
theorem momentOfInertia_double_r (m r : ℝ) :
    momentOfInertia m (2 * r)
      = 4 * momentOfInertia m r := by
  unfold momentOfInertia
  ring

/-- The central configuration multiplier is positive
at positive data. The positivity of U and of I are
hypotheses of the theorem. -/
theorem centralLambda_pos {U I : ℝ} (hU : 0 < U)
    (hI : 0 < I) : 0 < centralLambda U I :=
  div_pos hU hI

/-- Doubling the potential magnitude doubles the
central configuration multiplier. The moment of
inertia value is nonzero, a hypothesis of the
theorem. -/
theorem centralLambda_double_U {U I : ℝ} (hI : I ≠ 0) :
    centralLambda (2 * U) I = 2 * centralLambda U I := by
  unfold centralLambda
  rw [mul_div_assoc]

/-- The Lagrange inertia is positive at positive data.
The positivity of m and of a are hypotheses of the
theorem. -/
theorem lagrangeInertia_pos {m a : ℝ} (hm : 0 < m)
    (ha : 0 < a) : 0 < lagrangeInertia m a := by
  unfold lagrangeInertia
  positivity

/-- The Lagrange inertia is the sum of its three
centroid terms: three terms of m * (a^2 / 3), one per
mass, give m * a^2. -/
theorem lagrangeInertia_centroid (m a : ℝ) :
    3 * (m * (a ^ 2 / 3)) = lagrangeInertia m a := by
  unfold lagrangeInertia
  ring

/-- Doubling both energies doubles the Lagrange-Jacobi
rate. -/
theorem jacobiRate_double (T U : ℝ) :
    jacobiRate (2 * T) (2 * U) = 2 * jacobiRate T U := by
  unfold jacobiRate
  ring

/-- The Lagrange-Jacobi rate is positive above the
virial bound. The positivity of T and the bound
-(2 * T) < U are hypotheses of the theorem. -/
theorem jacobiRate_pos {T U : ℝ} (hT : 0 < T)
    (hU : -(2 * T) < U) : 0 < jacobiRate T U := by
  unfold jacobiRate
  linarith

/-- The change of the moment of inertia on a constant
inertia is zero. -/
theorem inertiaChange_self (I : ℝ) :
    inertiaChange I I = 0 := by
  unfold inertiaChange
  ring

/-- The change of the moment of inertia is positive on
a growing inertia. The growth condition I1 < I2 is a
hypothesis of the theorem. -/
theorem inertiaChange_pos {I1 I2 : ℝ} (h : I1 < I2) :
    0 < inertiaChange I1 I2 := by
  unfold inertiaChange
  linarith

end CelestialMechanics

#print axioms CelestialMechanics.momentOfInertia_pos
#print axioms CelestialMechanics.momentOfInertia_double_r
#print axioms CelestialMechanics.centralLambda_pos
#print axioms CelestialMechanics.centralLambda_double_U
#print axioms CelestialMechanics.lagrangeInertia_pos
#print axioms CelestialMechanics.lagrangeInertia_centroid
#print axioms CelestialMechanics.jacobiRate_double
#print axioms CelestialMechanics.jacobiRate_pos
#print axioms CelestialMechanics.inertiaChange_self
#print axioms CelestialMechanics.inertiaChange_pos
