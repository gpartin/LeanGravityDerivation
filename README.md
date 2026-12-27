# LeanGravityDerivation

## Research paper

Greg D. Partin (2026). *Machine-Checked Weak-Field Clock Sourcing from a Directed C19 Lattice Action*, version V1.1. Zenodo. [DOI 10.5281/zenodo.25694183](https://doi.org/10.5281/zenodo.25694183). [Download paper (PDF)](paper/LFM_PAPER_121_LeanGravity_Shell_v1.1.0.pdf) · [LaTeX source](paper/LFM_PAPER_121_LeanGravity_Shell_v1.1.0.tex) · [Reproducibility receipt](paper/REPRODUCIBILITY-v1.1.0.json).

This edition retains the historical Stage 2 derivation and adds the prepared uniform weak-source shell clock result accepted in [LeanPool PR #1674](https://github.com/LeanPool/lean-pool/pull/1674). The shell and separately evolved equal-measured-energy point comparison are pinned to [owner source `74b4365`](https://github.com/gpartin/LeanGravityDerivation/tree/74b436532a45665b8e94b6b01970c58dbea0e308); see [owner PR #6](https://github.com/gpartin/LeanGravityDerivation/pull/6). The result concerns a specified V3.7 weak-source clock tangent and mesh limit, not general material acceleration, calibrated clocks, or empirical gravity. Both editions share [concept DOI 10.5281/zenodo.24899714](https://doi.org/10.5281/zenodo.24899714).

### Historical version V1.0

Greg D. Partin (2026). *Machine-Checked Weak-Field Clock Sourcing from a Directed C19 Lattice Action*, version V1.0. Zenodo. [DOI 10.5281/zenodo.24899715](https://doi.org/10.5281/zenodo.24899715). [Download paper (PDF)](paper/LFM_PAPER_121_LeanEinstein_Stage2_v1.0.0.pdf).

This is the original Stage 2 manuscript for the same weak-source clock proof, first archived at C19FieldSectors commit e30a7ca6ec72e5f1f3bb55879993af4def112fe8 and integrated in [LeanPool PR #1194](https://github.com/LeanPool/lean-pool/pull/1194). [PR #1396](https://github.com/LeanPool/lean-pool/pull/1396) relocated the clock/Green-function results to LeanGravityDerivation, upstream commit dc0c63d353f2d241147eff7d3fd59e23cf5a8c4d. The paper's independent Maxwell and Dirac preparations remain historical context; the DOI identifies the original paper, not a new archive of this checkout.

The archived paper is reproduced unchanged under its [paper-specific license](paper/NOTICE.md). The repository code retains its own license.

This project owns the C19 clock response, lattice Green function and
inverse-distance limit for the specified sources. The body construction
connects the free histories at each mesh to the clock dent and source energy.
The limiting integral has a far-field coefficient. See
`LeanEinstein.Stage2.massive_ball_clock` in
[SolidBallClock](LeanGravityDerivation/Stage2/SolidBallClock.lean).

Import `LeanGravityDerivation`. The only project dependency is C19Core.
The clock response is the observable. This proof leaves two-body motion,
orbital dynamics and the Einstein field equations open. The combined
three-sector result stays in C19FieldSectors.

## Reusable measured-response interface

`Stage2/MeasuredBalance.lean` packages the already-proved two-layer source
energy derivative, clock-dent derivative, and inverse-distance limit in a
single `MeasuredWeakSourceResponse` record. It is an action-derived readout
interface for metric and motion consumers, not a new force law or an SI mass
calibration.

## Newton shell clock extension (LeanPool #1674)

For a prepared uniform shell of radius (R>0) and an independently
evolved point preparation of the same positive measured first-order
excess energy, the V3.7 source family gives a constant nonzero limiting
fractional clock deficit throughout the cavity and the equal-energy point
response at every detector exterior to the shell. The difference between
any two cavity readouts tends to zero under positive mesh refinement.
The comparison is in the weak-source tangent on each mesh, then its
continuum limit. The paper's clock readout is not calibrated proper time.
The theorem does not derive finite-strength material acceleration,
general shells, gravity in SI units, or empirical validity.

Import `LeanGravityDerivation`. The new theorem
`LeanEinstein.Stage2.NewtonShell.newton_shell` is in
[Theorem.lean](LeanGravityDerivation/NewtonShell/Theorem.lean).
[Consequences.lean](LeanGravityDerivation/NewtonShell/Consequences.lean)
gives the uniform error for all separated detector positions and the
radial derivative of the limiting potential; the latter is not a dynamical
force-law proof.
[Observers.lean](LeanGravityDerivation/NewtonShell/Observers.lean)
checks two explicit off-center cavity positions against the center and
two separated exterior positions with the fixed measured-energy comparator.
The nine modules reproduce the exact reviewed
[LeanPool PR #1674](https://github.com/LeanPool/lean-pool/pull/1674) merge,
with owner import paths and license notices retained. The existing
Stage 1 and Stage 2 proofs remain available.

## Reproduce

Install elan and Python 3.10 or later. From the repository root run

```sh
lake exe cache get
python verify.py
```

Lean 4.36.0 and Mathlib revision
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842` are pinned.
The verifier builds every local module, checks module coverage and inspects
compiled declarations for dependencies outside propext, Classical.choice
and Quot.sound. Older imports can produce module-system style warnings.

[Sources and original license notices](NOTICE.md). The audit is adapted
from [LeanDirac.EnvironmentAudit](https://github.com/gpartin/LeanDiracDerivation/blob/b8e8807cbb5661446389094e208c5684befb2c74/LeanDirac/EnvironmentAudit.lean).

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
