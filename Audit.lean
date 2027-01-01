/-
Copyright (c) 2026 G. D. Partin. All rights reserved.
Released under MIT license as described in the file LICENSE.
Authors: G. D. Partin
-/

import Mathlib.Util.AssertNoSorry
import LeanGravityDerivation
import LeanGravityDerivation.Stage1
import LeanGravityDerivation.Stage1.Histories
import LeanGravityDerivation.Stage1.RadialProfile
import LeanGravityDerivation.Stage2
import LeanGravityDerivation.Stage2.BodyContinuum
import LeanGravityDerivation.Stage2.C19Green
import LeanGravityDerivation.Stage2.C19GreenAsymptotic
import LeanGravityDerivation.Stage2.C19GreenLimit
import LeanGravityDerivation.Stage2.C19GreenSlices
import LeanGravityDerivation.Stage2.C19GreenSymmetry
import LeanGravityDerivation.Stage2.C19PoissonIntegral
import LeanGravityDerivation.Stage2.Extended
import LeanGravityDerivation.Stage2.PointSource
import LeanGravityDerivation.Stage2.PopulatedFamily
import LeanGravityDerivation.Stage2.MeasuredBalance
import LeanGravityDerivation.Stage2.SolidBallClock
import LeanGravityDerivation.Stage2.SolidBody
import LeanGravityDerivation.Stage2.SourceAudit
import LeanGravityDerivation.Stage2.Stencil
import LeanGravityDerivation.NewtonShell.Angular
import LeanGravityDerivation.NewtonShell.Cone
import LeanGravityDerivation.NewtonShell.Consequences
import LeanGravityDerivation.NewtonShell.Error
import LeanGravityDerivation.NewtonShell.Native
import LeanGravityDerivation.NewtonShell.Observers
import LeanGravityDerivation.NewtonShell.Potential
import LeanGravityDerivation.NewtonShell.Surface
import LeanGravityDerivation.NewtonShell.Theorem

open Lean Meta Elab Command

private meta def allowedFoundationAxiom (name : Name) : Bool :=
  name == ``propext || name == ``Classical.choice || name == ``Quot.sound

run_cmd do
  let expected : List String := ["LeanGravityDerivation",
    "LeanGravityDerivation.Stage1",
    "LeanGravityDerivation.Stage1.Histories",
    "LeanGravityDerivation.Stage1.RadialProfile",
    "LeanGravityDerivation.Stage2",
    "LeanGravityDerivation.Stage2.BodyContinuum",
    "LeanGravityDerivation.Stage2.C19Green",
    "LeanGravityDerivation.Stage2.C19GreenAsymptotic",
    "LeanGravityDerivation.Stage2.C19GreenLimit",
    "LeanGravityDerivation.Stage2.C19GreenSlices",
    "LeanGravityDerivation.Stage2.C19GreenSymmetry",
    "LeanGravityDerivation.Stage2.C19PoissonIntegral",
    "LeanGravityDerivation.Stage2.Extended",
    "LeanGravityDerivation.Stage2.PointSource",
    "LeanGravityDerivation.Stage2.PopulatedFamily",
    "LeanGravityDerivation.Stage2.MeasuredBalance",
    "LeanGravityDerivation.Stage2.SolidBallClock",
    "LeanGravityDerivation.Stage2.SolidBody",
    "LeanGravityDerivation.Stage2.SourceAudit",
    "LeanGravityDerivation.Stage2.Stencil",
    "LeanGravityDerivation.NewtonShell.Angular",
    "LeanGravityDerivation.NewtonShell.Cone",
    "LeanGravityDerivation.NewtonShell.Consequences",
    "LeanGravityDerivation.NewtonShell.Error",
    "LeanGravityDerivation.NewtonShell.Native",
    "LeanGravityDerivation.NewtonShell.Observers",
    "LeanGravityDerivation.NewtonShell.Potential",
    "LeanGravityDerivation.NewtonShell.Surface",
    "LeanGravityDerivation.NewtonShell.Theorem",
    "LeanGravityDerivation.NewtonShell.TauCetiPotential"]
  let env ← getEnv
  for m in expected do
    unless env.header.moduleNames.any (fun n => n.toString == m) do
      throwError "missing module {m}"
  for h : moduleIdx in *...env.header.moduleNames.size do
    let moduleName := env.header.moduleNames[moduleIdx]
    if expected.contains moduleName.toString then
      logInfo m!"LeanGravityDerivation_AUDITED_MODULE {moduleName}"
      let moduleData := env.header.moduleData[moduleIdx]!
      for h : declarationIdx in *...moduleData.constNames.size do
        let name := moduleData.constNames[declarationIdx]
        let some _info := env.find? name |
          throwError "production declaration missing from environment: {name}"
        let axioms ← Lean.collectAxioms name
        if axioms.contains name then
          throwError "custom axiom declaration in production module: {name}"
        if axioms.contains ``sorryAx then
          throwError "production declaration contains sorry: {name}"
        for axiomName in axioms do
          unless allowedFoundationAxiom axiomName do
            throwError
              "production declaration {name} depends on nonstandard axiom: {axiomName}"
  logInfo "LeanGravityDerivation_ENVIRONMENT_AUDIT_PASS"

#print axioms LeanEinstein.Stage2.massive_ball_clock
#print axioms LeanEinstein.Stage2.NewtonShell.newton_shell
#print axioms LeanEinstein.Stage2.NewtonShell.uniform_shell_clock
#print axioms LeanEinstein.Stage2.NewtonShell.radial_field
