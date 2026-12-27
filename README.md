# LeanGravityDerivation

## Research paper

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
