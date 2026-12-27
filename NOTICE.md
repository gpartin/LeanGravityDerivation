# Source and attribution

Proof sources by G. D. Partin and credited contributors. The following MIT-licensed revisions are used. Original namespaces are retained for compatibility. See the original notices under licenses/.

- [C19FieldSectors](https://github.com/gpartin/C19FieldSectors/tree/04d1a57326b30c368095cc8e95f18757ae48890e)

## Newton shell reviewed extension

The nine Lean files under `LeanGravityDerivation/NewtonShell/` are the
reviewed source from [LeanPool PR #1674](https://github.com/LeanPool/lean-pool/pull/1674),
merged at [64bba6db5b5be88c4f89539444186f89f236a95a](https://github.com/LeanPool/lean-pool/tree/64bba6db5b5be88c4f89539444186f89f236a95a/LeanPool/C19FieldSectors/NewtonShell).
Their original copyright and Apache-2.0 headers are retained, and the
[full Apache 2.0 license](LeanGravityDerivation/NewtonShell/LICENSE)
is included alongside them; the repository's underlying MIT code license
and existing notices are unchanged. G. D. Partin directed the mathematical
development; AI assistants assisted with the implementation and port.
Only import paths and five downstream module-visibility headers are
translated to match the owner package's legacy import system. No theorem
statements or proof bodies are changed. The exact reviewed
source and translated file digests are recorded in
[publication/newton-shell-parity.json](publication/newton-shell-parity.json).
The current owner package already contains the native measured-response
and continuum Green proofs used by these modules. The classical continuum
shell potential is credited in the reviewed source manifest:
[J. B. Tatum, Hollow Spherical Shell](https://phys.libretexts.org/Bookshelves/Astronomy__Cosmology/Celestial_Mechanics_%28Tatum%29/05%3A_Gravitational_Field_and_Potential/5.08%3A_The_Gravitational_Potentials_Near_Various_Bodies/5.8.08%3A_Hollow_Spherical_Shell).
