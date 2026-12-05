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
moment of inertia, the recorded number of rotation
classes of planar central configurations and its
recorded finite bound, the recorded phase-space
measure of oscillatory motions and the recorded
excursion size, the recorded mass ratio of the two
primaries and the recorded subcritical energy gap,
and the recorded phase-space measure of singular
initial conditions in spatial gravitation and the
recorded maximal forward time. It states the
three-body periodic orbit class, the choreography
stability class, the central configuration class, the
Saari class, the planar central configuration
finiteness class, the oscillatory motion measure
class, the Birkhoff retrograde global-section class,
and the spatial almost-everywhere global existence
class as recorded schema forms in the same file.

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
inertia. The number of rotation classes of planar
central configurations for fixed masses is recorded
as n, and its recorded finite bound is recorded as
n + 1, and this file proves the positivity of both,
the doubling of the count, and the bound lying
strictly above the count. The phase-space measure
of oscillatory motions is recorded as m, and the
excursion size is recorded as d^2, with d the
largest pairwise distance, and this file proves the
measure vanishes at zero and its positivity, and the
positivity and factor 4 growth of the excursion
size. The mass ratio of the two primaries is
recorded as m1 / m2, and the subcritical energy gap
is recorded as Ec - E, the gap of the energy E below
the first Lagrange critical value Ec, and this file
proves the positivity of both, the doubling of the
ratio in its numerator, and the gap vanishing at the
critical value. The phase-space measure of singular
initial conditions in spatial gravitation is
recorded as m, and the maximal forward time is
recorded as T, and this file proves the measure
vanishes at zero, and the positivity and doubling of
both quantities.

The stated layer is the dynamics layer. The three-body
periodic orbit class (bench task
three-body-periodic-orbits), the choreography
stability class (bench task three-body-periodic-orbits-v2),
the central configuration class (bench task
central-configurations-n8), the Saari class
(Commons PC-000680), the planar central
configuration finiteness class (Commons PC-000681),
the oscillatory motion measure class (Commons
PC-000712), the Birkhoff retrograde global-section
class (Commons PC-000699), and the spatial
almost-everywhere global existence class (Commons
PC-000679) are stated as recorded schema
forms with named parameters. Each one is labelled a
recorded schema form in its docstring. No orbit,
stability, configuration, or Saari result of that
layer is proved here, and no finiteness, measure,
global-section, or global existence result of that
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

/-- The recorded number of rotation classes of planar
central configurations for fixed masses: n, with n the
recorded count of classes under simultaneous rotation
of all the positions, for one fixed tuple of positive
masses with the centre of mass and the scale fixed. -/
def planarCentralCount (n : ℝ) : ℝ := n

/-- The recorded finite bound on the number of rotation
classes of planar central configurations for fixed
masses: n + 1, with n the recorded count parameter.
The bound is a recorded real number, one above the
count parameter. -/
def planarCentralBound (n : ℝ) : ℝ := n + 1

/-- A recorded schema form of the finiteness of planar
Newtonian central configurations for fixed masses
class, Commons PC-000681. `ConfigClass` is a
parameter: `ConfigClass c` marks the value c as the
recorded number of classes, under simultaneous
rotation of all the positions, of planar central
configurations for some fixed tuple of positive
masses (N ≥ 5 bodies, centre of mass at the origin
and scale fixed), in the recorded class. The schema
says a finite bound exists in the recorded class:
some positive real N bounds every such recorded
count. The configurations themselves, the central
configuration equations, and any algebraic geometry
count of shapes for fixed masses are not built here.
That layer is the GAP step. This file does not prove
this statement. -/
def PlanarCentralConfigFinitenessStatement
    (ConfigClass : ℝ → Prop) : Prop :=
  ∃ N : ℝ, 0 < N ∧
    ∀ c : ℝ, ConfigClass c → c ≤ N

/-- The recorded phase-space measure of oscillatory
motions in the planar three-body problem: m, with m
the recorded Lebesgue measure, in phase space, of the
set of initial positions and velocities generating
doubly oscillatory motions. -/
def oscillatoryPhaseMeasure (m : ℝ) : ℝ := m

/-- The recorded excursion size of a planar three-body
motion: d^2, with d the largest of the three pairwise
distances D(t). A doubly oscillatory motion has
infinite limsup and finite liminf of D(t) in each time
direction. -/
def oscillatoryExcursion (d : ℝ) : ℝ := d ^ 2

/-- A recorded schema form of the phase-space measure
of oscillatory motions in the planar three-body
problem class, Commons PC-000712. `OscClass` is a
parameter: `OscClass m` marks the value m as the
recorded Lebesgue measure, in phase space, of the set
of initial positions and velocities of three point
masses of fixed positive masses, moving in a plane
under mutual Newtonian gravity, whose collision-free
trajectories, defined for all real times, are doubly
oscillatory, in the recorded class. The schema says
every such recorded measure is zero, the
Kolmogorov-Alexeev conjecture. The trajectories
themselves, the phase space, and any measure theory
of the oscillatory set are not built here. That layer
is the GAP step. This file does not prove this
statement. -/
def OscillatoryMeasureStatement
    (OscClass : ℝ → Prop) : Prop :=
  ∀ m : ℝ, OscClass m → m = 0

/-- The recorded mass ratio of the two primaries in
the planar circular restricted three-body problem:
m1 / m2, with m1 and m2 the masses of the two
primaries. A finite mass ratio has both masses
positive and finite. -/
noncomputable def primaryMassRatio (m1 m2 : ℝ) : ℝ :=
  m1 / m2

/-- The recorded subcritical energy gap: Ec - E, with
Ec the first Lagrange critical energy value and E the
energy of the test particle. The gap is positive
exactly when the energy is subcritical, below the
first Lagrange critical value. -/
def subcriticalEnergyGap (Ec E : ℝ) : ℝ := Ec - E

/-- A recorded schema form of Birkhoff's retrograde
global-section conjecture for all subcritical finite
mass ratios class, Commons PC-000699.
`SectionClass` is a parameter: `SectionClass μ`
marks the mass fraction μ of a primary in the planar
circular restricted three-body problem as one for
which, at every energy below the first Lagrange
critical value, a retrograde periodic orbit around
that primary, circulating opposite to the rotation of
the frame, bounds a disk-like global section of the
regularized flow on the RP³ energy component, crossed
by every other regularized orbit in both time
directions, in the recorded class. The schema says
this holds for all mass fractions: every μ with
0 < μ and μ < 1, which is every subcritical finite
mass ratio, lies in the recorded class. The
regularized flow, the retrograde orbit, and the
global section itself are not built here. That layer
is the GAP step. This file does not prove this
statement. -/
def BirkhoffRetrogradeSectionStatement
    (SectionClass : ℝ → Prop) : Prop :=
  ∀ μ : ℝ, 0 < μ → μ < 1 → SectionClass μ

/-- The recorded phase-space measure of singular
initial conditions in spatial Newtonian gravitation:
m, with m the recorded Lebesgue measure, in the
6N-dimensional phase space, of the set of initial
conditions whose maximal forward time is finite. -/
def singularPhaseMeasure (m : ℝ) : ℝ := m

/-- The recorded maximal forward time of a spatial
Newtonian trajectory: T, with T the maximal forward
time T₊ of the classical trajectory from its initial
positions and velocities in ℝ³. -/
def maximalForwardTime (T : ℝ) : ℝ := T

/-- A recorded schema form of the almost-everywhere
global existence in spatial Newtonian gravitation
class, Commons PC-000679. `SingularClass` is a
parameter: `SingularClass m` marks the value m as
the recorded Lebesgue measure, in the 6N-dimensional
phase space, of the set of initial positions and
velocities in ℝ³, with distinct positions, for N ≥ 5
point masses of fixed positive masses evolving under
three-dimensional Newtonian gravitation, whose
maximal forward time is finite, by collision or by
escape to infinity in finite time without a terminal
collision, in the recorded class. The schema says
every such recorded measure is zero, for each choice
of the masses: almost every initial condition in the
spatial problem has global forward existence. The
trajectories themselves, the spatial phase space,
and any measure theory of the singular set are not
built here. That layer is the GAP step. This file
does not prove this statement. -/
def SpatialGlobalExistenceStatement
    (SingularClass : ℝ → Prop) : Prop :=
  ∀ m : ℝ, SingularClass m → m = 0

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

/-- The recorded number of rotation classes of planar
central configurations is positive at positive data.
The positivity of n is a hypothesis of the theorem. -/
theorem planarCentralCount_pos {n : ℝ} (hn : 0 < n) :
    0 < planarCentralCount n := by
  unfold planarCentralCount
  exact hn

/-- Doubling the recorded count parameter doubles the
recorded number of rotation classes. -/
theorem planarCentralCount_double (n : ℝ) :
    planarCentralCount (2 * n)
      = 2 * planarCentralCount n := by
  unfold planarCentralCount
  ring

/-- The recorded finite bound on the number of
rotation classes is positive at positive data. The
positivity of n is a hypothesis of the theorem. -/
theorem planarCentralBound_pos {n : ℝ} (hn : 0 < n) :
    0 < planarCentralBound n := by
  unfold planarCentralBound
  linarith

/-- The recorded finite bound lies strictly above the
recorded count parameter. -/
theorem planarCentralBound_gt (n : ℝ) :
    n < planarCentralBound n := by
  unfold planarCentralBound
  linarith

/-- The recorded phase-space measure of oscillatory
motions at zero is zero. -/
theorem oscillatoryPhaseMeasure_zero :
    oscillatoryPhaseMeasure 0 = 0 := by
  unfold oscillatoryPhaseMeasure
  ring

/-- The recorded phase-space measure of oscillatory
motions is positive at positive data. The positivity
of m is a hypothesis of the theorem. -/
theorem oscillatoryPhaseMeasure_pos {m : ℝ}
    (hm : 0 < m) : 0 < oscillatoryPhaseMeasure m := by
  unfold oscillatoryPhaseMeasure
  exact hm

/-- The recorded excursion size is positive at
positive data. The positivity of d is a hypothesis
of the theorem. -/
theorem oscillatoryExcursion_pos {d : ℝ} (hd : 0 < d) :
    0 < oscillatoryExcursion d := by
  unfold oscillatoryExcursion
  positivity

/-- Doubling the largest pairwise distance multiplies
the recorded excursion size by 4. -/
theorem oscillatoryExcursion_double_d (d : ℝ) :
    oscillatoryExcursion (2 * d)
      = 4 * oscillatoryExcursion d := by
  unfold oscillatoryExcursion
  ring

/-- The recorded mass ratio of the two primaries is
positive at positive data. The positivity of m1 and
of m2 are hypotheses of the theorem. -/
theorem primaryMassRatio_pos {m1 m2 : ℝ} (h1 : 0 < m1)
    (h2 : 0 < m2) : 0 < primaryMassRatio m1 m2 :=
  div_pos h1 h2

/-- Doubling the first primary mass doubles the
recorded mass ratio. The second primary mass is
nonzero, a hypothesis of the theorem. -/
theorem primaryMassRatio_double_num {m1 m2 : ℝ}
    (h2 : m2 ≠ 0) :
    primaryMassRatio (2 * m1) m2
      = 2 * primaryMassRatio m1 m2 := by
  unfold primaryMassRatio
  rw [mul_div_assoc]

/-- The recorded subcritical energy gap is positive
below the first Lagrange critical value. The bound
E < Ec is a hypothesis of the theorem. -/
theorem subcriticalEnergyGap_pos {Ec E : ℝ}
    (h : E < Ec) : 0 < subcriticalEnergyGap Ec E := by
  unfold subcriticalEnergyGap
  linarith

/-- The recorded subcritical energy gap at the first
Lagrange critical value is zero. -/
theorem subcriticalEnergyGap_self (Ec : ℝ) :
    subcriticalEnergyGap Ec Ec = 0 := by
  unfold subcriticalEnergyGap
  ring

/-- The recorded phase-space measure of singular
initial conditions at zero is zero. -/
theorem singularPhaseMeasure_zero :
    singularPhaseMeasure 0 = 0 := by
  unfold singularPhaseMeasure
  ring

/-- The recorded phase-space measure of singular
initial conditions is positive at positive data. The
positivity of m is a hypothesis of the theorem. -/
theorem singularPhaseMeasure_pos {m : ℝ} (hm : 0 < m) :
    0 < singularPhaseMeasure m := by
  unfold singularPhaseMeasure
  exact hm

/-- The recorded maximal forward time is positive at
positive data. The positivity of T is a hypothesis
of the theorem. -/
theorem maximalForwardTime_pos {T : ℝ} (hT : 0 < T) :
    0 < maximalForwardTime T := by
  unfold maximalForwardTime
  exact hT

/-- Doubling the recorded maximal forward time
doubles the recorded value. -/
theorem maximalForwardTime_double (T : ℝ) :
    maximalForwardTime (2 * T)
      = 2 * maximalForwardTime T := by
  unfold maximalForwardTime
  ring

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
#print axioms CelestialMechanics.planarCentralCount_pos
#print axioms CelestialMechanics.planarCentralCount_double
#print axioms CelestialMechanics.planarCentralBound_pos
#print axioms CelestialMechanics.planarCentralBound_gt
#print axioms CelestialMechanics.oscillatoryPhaseMeasure_zero
#print axioms CelestialMechanics.oscillatoryPhaseMeasure_pos
#print axioms CelestialMechanics.oscillatoryExcursion_pos
#print axioms CelestialMechanics.oscillatoryExcursion_double_d
#print axioms CelestialMechanics.primaryMassRatio_pos
#print axioms CelestialMechanics.primaryMassRatio_double_num
#print axioms CelestialMechanics.subcriticalEnergyGap_pos
#print axioms CelestialMechanics.subcriticalEnergyGap_self
#print axioms CelestialMechanics.singularPhaseMeasure_zero
#print axioms CelestialMechanics.singularPhaseMeasure_pos
#print axioms CelestialMechanics.maximalForwardTime_pos
#print axioms CelestialMechanics.maximalForwardTime_double
