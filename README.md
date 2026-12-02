# lean-celestial-mechanics

[![Lean](https://github.com/richardsondx/lean-celestial-mechanics/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-celestial-mechanics/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Celestial mechanics in Lean. The library builds the recorded problem-level layer of celestial mechanics: the moment of inertia term is recorded as m * r^2, the central configuration multiplier as U / I, the Lagrange equilateral inertia as m * a^2, the Lagrange-Jacobi rate as 4 * T + 2 * U, and the change of the moment of inertia as I2 - I1. It proves moment of inertia positivity and distance growth, multiplier positivity and doubling, Lagrange inertia positivity and the centroid sum form, Jacobi rate doubling and positivity, and inertia change vanishing and positivity. It states the three-body periodic orbit class, the choreography stability class, the central configuration class, and the Saari class as recorded schema forms with named parameters. No orbit, stability, configuration, or Saari result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: inertia algebra, central configuration multipliers, and Lagrange solution identities, with the dynamics layer as recorded schema forms. Physlib holds a start for this field, the vis-viva file in OrbitalMechanics. This pilot builds the missing problem-level layer only: three-body problems and central configurations, which Physlib does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds one vis-viva file in ClassicalMechanics/OrbitalMechanics, a start for this field. Physlib holds zero files on three-body problems, central configurations, Saari's conjecture, and choreographies. Its eight moment of inertia files are pendulum, point-particle, and rigid-body files, not celestial mechanics files. The classical mechanics library of this program is one-dimensional only. This library records the gravitational few-body layer. The two layers are separate. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: celestial 0 files in Physlib, 0 in Mathlib. Three-body 0 and 0. Central configuration 0 and 0. Saari 0 and 0. Choreography 0 and 0. Vis-viva 1 file in Physlib, the OrbitalMechanics start, 0 in Mathlib. Moment of inertia 8 files in Physlib, all pendulum, point-particle, and rigid-body files, 0 in Mathlib. No Physlib or Mathlib file holds a three-body orbit, a central configuration, or a Saari class.

## What Lean has checked

Ten named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `momentOfInertia_pos` in [lean/CelestialMechanics.lean](lean/CelestialMechanics.lean): the moment of inertia term is positive at positive data. The positivity of m and of r are hypotheses of the theorem.
- `momentOfInertia_double_r` in [lean/CelestialMechanics.lean](lean/CelestialMechanics.lean): doubling the distance multiplies the moment of inertia term by 4.
- `centralLambda_pos` in [lean/CelestialMechanics.lean](lean/CelestialMechanics.lean): the central configuration multiplier is positive at positive data. The positivity of U and of I are hypotheses of the theorem.
- `centralLambda_double_U` in [lean/CelestialMechanics.lean](lean/CelestialMechanics.lean): doubling the potential magnitude doubles the central configuration multiplier. The moment of inertia value is nonzero, a hypothesis of the theorem.
- `lagrangeInertia_pos` in [lean/CelestialMechanics.lean](lean/CelestialMechanics.lean): the Lagrange inertia is positive at positive data. The positivity of m and of a are hypotheses of the theorem.
- `lagrangeInertia_centroid` in [lean/CelestialMechanics.lean](lean/CelestialMechanics.lean): the Lagrange inertia is the sum of its three centroid terms, three terms of m * (a^2 / 3).
- `jacobiRate_double` in [lean/CelestialMechanics.lean](lean/CelestialMechanics.lean): doubling both energies doubles the Lagrange-Jacobi rate.
- `jacobiRate_pos` in [lean/CelestialMechanics.lean](lean/CelestialMechanics.lean): the Lagrange-Jacobi rate is positive above the virial bound. The positivity of T and the bound -(2 * T) < U are hypotheses of the theorem.
- `inertiaChange_self` in [lean/CelestialMechanics.lean](lean/CelestialMechanics.lean): the change of the moment of inertia on a constant inertia is zero.
- `inertiaChange_pos` in [lean/CelestialMechanics.lean](lean/CelestialMechanics.lean): the change of the moment of inertia is positive on a growing inertia. The growth condition I1 < I2 is a hypothesis of the theorem.

Four statements sit in the same file, stated and not proved:

- `ThreeBodyOrbitStatement`: a recorded schema form of the planar three-body periodic orbit class, bench task three-body-periodic-orbits. `OrbitClass` is a parameter that marks a period value as the period of a periodic orbit of the planar three-body problem in the recorded class. The schema says a positive period exists in the recorded class.
- `ChoreographyStabilityStatement`: a recorded schema form of the three-body choreography stability class, bench task three-body-periodic-orbits-v2. `StabilityClass` is a parameter that marks a value as a stability margin of a three-body choreography in the recorded class. The schema says a positive margin exists in the recorded class.
- `CentralConfigurationStatement`: a recorded schema form of the central configuration class, bench task central-configurations-n8. `ConfigClass` is a parameter that marks a multiplier value as the multiplier of a central configuration of eight equal masses in the plane, in the recorded class. The schema says a positive multiplier exists in the recorded class.
- `SaariStatement`: a recorded schema form of Saari's constant moment-of-inertia class, Commons PC-000680. `SaariClass` is a parameter that marks a value as a constant moment of inertia of a planar gravitational motion in the recorded class. The schema says a positive constant inertia value exists in the recorded class.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded inertia class: moment of inertia positivity and distance growth, inertia change vanishing and positivity.
- The recorded central configuration class: multiplier positivity and doubling, Lagrange inertia positivity and the centroid sum form.
- The recorded Lagrange-Jacobi class: rate doubling and positivity above the virial bound.
- Recorded schema forms, in Lean, of the three-body periodic orbit class, the choreography stability class, the central configuration class, and the Saari class.

## What this project does not claim

- It does not build a periodic orbit of the three-body problem and it does not prove stability of any choreography.
- It does not count or classify central configurations of eight masses.
- It does not prove Saari's conjecture and it does not prove finiteness of central configurations.
- It does not rebuild the Physlib vis-viva start. That file stays in Physlib.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build CelestialMechanics
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/CelestialMechanics.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds a start for this field: the vis-viva file in ClassicalMechanics/OrbitalMechanics. Physlib holds zero files on three-body problems, central configurations, Saari's conjecture, and choreographies. Mathlib holds none of these topics. This project builds the missing problem-level layer and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-z2.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-celestial-mechanics,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-celestial-mechanics: Celestial mechanics in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-celestial-mechanics}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
