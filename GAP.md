# GAP, lean-celestial-mechanics

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: Periodic orbits of the planar three-body problem, as a computer-assisted proof class. Source: Chenciner and Montgomery 2000 prove the figure-eight choreography exists, by a variational argument; the bench class of computer-assisted orbit proofs stands open in Lean. Status: stated in Lean as a recorded schema form, ThreeBodyOrbitStatement, with `OrbitClass` as a parameter, not proved. Bench id: three-body-periodic-orbits.
- G2: Nonlinear stability of a three-body choreography. Source: open. Status: stated in Lean as a recorded schema form, ChoreographyStabilityStatement, with `StabilityClass` as a parameter, not proved. Bench id: three-body-periodic-orbits-v2.
- G3: Central configurations of eight equal masses in the plane: the count and the shapes. Source: open as an enumeration. Status: stated in Lean as a recorded schema form, CentralConfigurationStatement, with `ConfigClass` as a parameter, not proved. Bench id: central-configurations-n8.
- G4: Finiteness of planar Newtonian central configurations for fixed masses. Source: Albouy and Kaloshin 2012 prove finiteness for the five-body problem; the statement for general fixed masses stands open. Status: not built here. Only the recorded multiplier algebra is proved in this file. Commons id: PC-000681.
- G5: Saari's conjecture: a planar gravitational motion with constant moment of inertia is homographic. Source: open in general; Diacu, Perez-Chavela, and Santoprete 2005 prove the five-body case under a symmetry condition. Status: stated in Lean as a recorded schema form, SaariStatement, with `SaariClass` as a parameter, not proved. Commons id: PC-000680.
- G6: The phase-space measure of oscillatory motions in the planar three-body problem, Birkhoff's retrograde global-section conjecture, and almost-everywhere global existence in spatial Newtonian gravitation. Source: open. Status: not built here. Commons ids: PC-000712, PC-000699, PC-000679.
- G7: The link from the recorded algebra of this file to the N-body dynamics layer: from inertia terms, multipliers, and rates as real numbers, to orbits, configurations, and motions of the gravitational three-body and N-body problems. Source: open in Lean. The recorded class is proved in this file. The dynamics layer is not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: moment of inertia positivity and distance growth, central configuration multiplier positivity and doubling, Lagrange inertia positivity and centroid sum form, Lagrange-Jacobi rate doubling and positivity, and inertia change vanishing and positivity.
- It states the three-body periodic orbit class, the choreography stability class, the central configuration class, and the Saari class as recorded schema forms. It does not prove them.
- It does not build an orbit, a configuration, or a motion, and it does not count central configurations.
- It does not rebuild any Physlib field. Physlib holds the vis-viva file in OrbitalMechanics, a start for this field. This library builds the missing problem-level layer only: three-body problems and central configurations, which Physlib does not hold.
