/- This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. -/

import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.Group.Unbundled.Abs
import Mathlib.Algebra.Order.Monoid.Unbundled.MinMax
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.SpecialFunctions.Pow.Real

set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 1000000

namespace viscous_burgers_full_2d

structure Coordinates where
  x : Real
  y : Real

structure State where
  f : Real

structure Parameters where
  nu_xx : Real
  nu_xy : Real
  nu_yx : Real
  nu_yy : Real

structure Flux where
  flux_f : Real

structure Fluxes2D where
  xFlux : Flux
  yFlux : Flux

noncomputable def xFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let f := U.f
  let expr1 := ((1 / 2 : Real) * f * f)
  {
    flux_f := expr1
  }

noncomputable def yFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let f := U.f
  let expr1 := ((1 / 2 : Real) * f * f)
  {
    flux_f := expr1
  }

noncomputable def fluxes (C : Coordinates) (P : Parameters) (U : State) : Fluxes2D :=
  {
    xFlux := xFluxExprs C P U
    yFlux := yFluxExprs C P U
  }

structure WaveSpeed where
  mu1 : Real

structure WaveSpeedEstimate2D where
  xWaveSpeed : WaveSpeed
  yWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let f := U.f

  {
    mu1 := f
  }

noncomputable def yWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let f := U.f

  {
    mu1 := f
  }

noncomputable def wavespeeds (C : Coordinates) (P : Parameters) (U : State) : WaveSpeedEstimate2D :=
  {
    xWaveSpeed := xWaveSpeedExprs C P U
    yWaveSpeed := yWaveSpeedExprs C P U
  }

structure StateGradient where
  d_f : Real

structure FluxJacobian where
  flux_f : StateGradient

structure FluxJacobians2D where
  xFluxJacobian : FluxJacobian
  yFluxJacobian : FluxJacobian

noncomputable def xFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let f := U.f

  {
    flux_f :=
      {
        d_f := ((0 * f * f) + ((1 / 2 : Real) * 1 * f) + ((1 / 2 : Real) * f * 1))
      }
  }

noncomputable def yFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let f := U.f

  {
    flux_f :=
      {
        d_f := ((0 * f * f) + ((1 / 2 : Real) * 1 * f) + ((1 / 2 : Real) * f * 1))
      }
  }

noncomputable def fluxJacobians (C : Coordinates) (P : Parameters) (U : State) : FluxJacobians2D :=
  {
    xFluxJacobian := xFluxJacobianExprs C P U
    yFluxJacobian := yFluxJacobianExprs C P U
  }

structure FluxJacobianEigen where
  lambda1 : Real

structure FluxJacobianEigendecomposition2D where
  xFluxJacobianEigen : FluxJacobianEigen
  yFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let f := U.f

  {
    lambda1 := f
  }

noncomputable def yFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let f := U.f

  {
    lambda1 := f
  }

noncomputable def fluxJacobianEigenvalues (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigendecomposition2D :=
  {
    xFluxJacobianEigen := xFluxJacobianEigenExprs C P U
    yFluxJacobianEigen := yFluxJacobianEigenExprs C P U
  }

theorem xHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (xFluxJacobianEigenExprs C P U).lambda1) := by
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda1, rfl⟩

theorem yHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (yFluxJacobianEigenExprs C P U).lambda1) := by
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda1, rfl⟩

theorem xWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (xWaveSpeedExprs C P U).mu1) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda1)) := by
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf

theorem yWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (yWaveSpeedExprs C P U).mu1) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda1)) := by
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf

structure SpatialGradient where
  f_x : Real
  f_y : Real

structure DiffusiveFlux where
  diffusive_flux_f : Real

structure DiffusiveFluxes2D where
  xDiffusiveFlux : DiffusiveFlux
  yDiffusiveFlux : DiffusiveFlux

noncomputable def xDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let f := U.f
  let f_x := DU.f_x
  let f_y := DU.f_y

  {
    diffusive_flux_f := ((nu_xx * f_x) + (nu_xy * f_y))
  }

noncomputable def yDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let f := U.f
  let f_x := DU.f_x
  let f_y := DU.f_y

  {
    diffusive_flux_f := ((nu_yx * f_x) + (nu_yy * f_y))
  }

noncomputable def diffusiveFluxes (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFluxes2D :=
  {
    xDiffusiveFlux := xDiffusiveFluxExprs C P U DU
    yDiffusiveFlux := yDiffusiveFluxExprs C P U DU
  }

theorem xDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        f_x := 0
        f_y := 0
      }
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 := by
  . simp only [xDiffusiveFluxExprs] <;> ring_nf

theorem yDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        f_x := 0
        f_y := 0
      }
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 := by
  . simp only [yDiffusiveFluxExprs] <;> ring_nf

structure Source where
  source_f : Real

noncomputable def SourceExprs (C : Coordinates) (P : Parameters) (U : State) : Source :=
  let x := C.x
  let y := C.y
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let f := U.f

  {
    source_f := 0
  }

structure SourceSpeed where
  mu1 : Real

noncomputable def SourceSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : SourceSpeed :=
  let x := C.x
  let y := C.y
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let f := U.f

  {
    mu1 := 0
  }

structure SourceJacobian where
  source_f : StateGradient

noncomputable def SourceJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobian :=
  let x := C.x
  let y := C.y
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let f := U.f

  {
    source_f :=
      {
        d_f := 0
      }
  }

structure SourceJacobianEigen where
  lambda1 : Real

noncomputable def SourceJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobianEigen :=
  let x := C.x
  let y := C.y
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let f := U.f

  {
    lambda1 := 0
  }

theorem SourceHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (SourceJacobianEigenExprs C P U).lambda1) := by
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda1, rfl⟩

theorem SourceStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (SourceSpeedExprs C P U).mu1) ≥ (abs (SourceJacobianEigenExprs C P U).lambda1)) := by
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf

end viscous_burgers_full_2d

namespace viscous_burgers_full_2d_lax_friedrichs

open viscous_burgers_full_2d

structure Wave where
  wave_f : Real

structure WaveFamily where
  wave1 : Wave
  wave2 : Wave

structure Waves2D where
  xWaveFamily : WaveFamily
  yWaveFamily : WaveFamily

noncomputable def xWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let f_L := UL.f
  let f_R := UR.f
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let expr1 := (f_R - f_L)
  let expr2 := ((((1 / 2 : Real) * (f_R * f_R)) - ((1 / 2 : Real) * (f_L * f_L))) / (max (abs f_L) (abs f_R)))
  let expr3 := ((1 / 2 : Real) * (expr1 - expr2))
  let expr4 := ((1 / 2 : Real) * (expr1 + expr2))
  {
    wave1 :=
      {
        wave_f := expr3
      }
    wave2 :=
      {
        wave_f := expr4
      }
  }

noncomputable def yWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let f_L := UL.f
  let f_R := UR.f
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let expr1 := (f_R - f_L)
  let expr2 := ((((1 / 2 : Real) * (f_R * f_R)) - ((1 / 2 : Real) * (f_L * f_L))) / (max (abs f_L) (abs f_R)))
  let expr3 := ((1 / 2 : Real) * (expr1 - expr2))
  let expr4 := ((1 / 2 : Real) * (expr1 + expr2))
  {
    wave1 :=
      {
        wave_f := expr3
      }
    wave2 :=
      {
        wave_f := expr4
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves2D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
    yWaveFamily := yWaveFamilyExprs CL CR UL UR P
  }

theorem xWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((xWaveFamilyExprs C C U U P).wave1.wave_f) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_f) = 0 := by
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp

theorem yWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((yWaveFamilyExprs C C U U P).wave1.wave_f) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_f) = 0 := by
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp

structure StateJump where
  jump_f : Real

structure StateJumps2D where
  xStateJump : StateJump
  yStateJump : StateJump

noncomputable def xStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let f_L := UL.f
  let f_R := UR.f
  {
    jump_f := f_R - f_L
  }

noncomputable def yStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let f_L := UL.f
  let f_R := UR.f
  {
    jump_f := f_R - f_L
  }

noncomputable def stateJumps (UL : State) (UR : State) : StateJumps2D :=
  {
    xStateJump := xStateJumpExprs UL UR
    yStateJump := yStateJumpExprs UL UR
  }

structure WaveSum where
  wave_sum_f : Real

structure WaveSums2D where
  xWaveSum : WaveSum
  yWaveSum : WaveSum

noncomputable def xWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_f := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_f + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_f
  }

noncomputable def yWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_f := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_f + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_f
  }

noncomputable def waveSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSums2D :=
  {
    xWaveSum := xWaveSumExprs CL CR UL UR P
    yWaveSum := yWaveSumExprs CL CR UL UR P
  }

theorem xWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((xStateJumpExprs UL UR).jump_f = (xWaveSumExprs CL CR UL UR P).wave_sum_f) := by
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)

theorem yWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((yStateJumpExprs UL UR).jump_f = (yWaveSumExprs CL CR UL UR P).wave_sum_f) := by
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)

structure SpeedFamily where
  speed1 : Real
  speed2 : Real

structure Speeds2D where
  xSpeedFamily : SpeedFamily
  ySpeedFamily : SpeedFamily

noncomputable def xSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let f_L := UL.f
  let f_R := UR.f
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let expr1 := (max (abs f_L) (abs f_R))
  let expr2 := (-(expr1))
  {
    speed1 := expr2
    speed2 := expr1
  }

noncomputable def ySpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let f_L := UL.f
  let f_R := UR.f
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let expr1 := (max (abs f_L) (abs f_R))
  let expr2 := (-(expr1))
  {
    speed1 := expr2
    speed2 := expr1
  }

noncomputable def speeds (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Speeds2D :=
  {
    xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P
    ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P
  }

structure Fluctuation where
  fluctuation_f : Real

structure Fluctuations2D where
  xFluctuation : Fluctuation
  yFluctuation : Fluctuation

noncomputable def xLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def yLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def xRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def yRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def leftFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations2D :=
  {
    xFluctuation := xLeftFluctuationExprs CL CR UL UR P
    yFluctuation := yLeftFluctuationExprs CL CR UL UR P
  }

noncomputable def rightFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations2D :=
  {
    xFluctuation := xRightFluctuationExprs CL CR UL UR P
    yFluctuation := yRightFluctuationExprs CL CR UL UR P
  }

theorem xLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftFluctuationExprs C C U U P).fluctuation_f) = 0 := by
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem yLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yLeftFluctuationExprs C C U U P).fluctuation_f) = 0 := by
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem xRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightFluctuationExprs C C U U P).fluctuation_f) = 0 := by
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem yRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yRightFluctuationExprs C C U U P).fluctuation_f) = 0 := by
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp

structure FluxJump where
  flux_jump_f : Real

structure FluxJumps2D where
  xFluxJump : FluxJump
  yFluxJump : FluxJump

noncomputable def xFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_f := (xFluxExprs CR P UR).flux_f - (xFluxExprs CL P UL).flux_f
  }

noncomputable def yFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_f := (yFluxExprs CR P UR).flux_f - (yFluxExprs CL P UL).flux_f
  }

noncomputable def fluxJumps (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters): FluxJumps2D :=
  {
    xFluxJump := xFluxJumpExprs CL CR UL UR P
    yFluxJump := yFluxJumpExprs CL CR UL UR P
  }

structure FluctuationSum where
  fluctuation_sum_f : Real

structure FluctuationSums2D where
  xFluctuationSum : FluctuationSum
  yFluctuationSum : FluctuationSum

noncomputable def xFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_f := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_f + (xRightFluctuationExprs CL CR UL UR P).fluctuation_f
  }

noncomputable def yFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_f := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_f + (yRightFluctuationExprs CL CR UL UR P).fluctuation_f
  }

noncomputable def fluctuationSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSums2D :=
  {
    xFluctuationSum := xFluctuationSumExprs CL CR UL UR P
    yFluctuationSum := yFluctuationSumExprs CL CR UL UR P
  }

lemma two_wave_flux_jump (sL sR J F w1 w2 : Real) (gap : sR - sL ≠ 0)
    (h1 : w1 = (1 / 2 : Real) * J + ((1 / 2 : Real) * ((sL + sR) * J) - F) / (sR - sL))
    (h2 : w2 = (1 / 2 : Real) * J - ((1 / 2 : Real) * ((sL + sR) * J) - F) / (sR - sL)) :
    F = w1 * sL + w2 * sR := by
  subst h1 h2
  field_simp
  ring

lemma Rinv_sym_gap (a : Real) : (a - -a)⁻¹ = (1 / 2 : Real) * a⁻¹ := by
  rw [show a - -a = 2 * a by ring, mul_inv]
  ring

theorem xFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let f_L := UL.f
      let f_R := UR.f
      let nu_xx := P.nu_xx
      let nu_xy := P.nu_xy
      let nu_yx := P.nu_yx
      let nu_yy := P.nu_yy
      let expr1 := (max (abs f_L) (abs f_R))
      let expr2 := (-(expr1))
      (expr1 - expr2 ≠ 0))) :    ((xFluxJumpExprs CL CR UL UR P).flux_jump_f = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) := by 
    set sL := (xSpeedFamilyExprs CL CR UL UR P).speed1 with hsL
    set sR := (xSpeedFamilyExprs CL CR UL UR P).speed2 with hsR
    have gap : sR - sL ≠ 0 := by simpa only [hsL, hsR, xSpeedFamilyExprs]
      using SpeedGapNondegenerate
    have fluctuationSum : ∀ w1 w2 : ℝ,
      w1 * min sL 0 + w2 * min sR 0 + (w1 * max sL 0 + w2 * max sR 0)
      = w1 * sL + w2 * sR := by
      intro w1 w2
      linear_combination w1 * min_add_max sL 0 + w2 * min_add_max sR 0
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_f
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_f * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_f * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_f _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f :=
                  (fluctuationSum _ _).symm

theorem yFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let f_L := UL.f
      let f_R := UR.f
      let nu_xx := P.nu_xx
      let nu_xy := P.nu_xy
      let nu_yx := P.nu_yx
      let nu_yy := P.nu_yy
      let expr1 := (max (abs f_L) (abs f_R))
      let expr2 := (-(expr1))
      (expr1 - expr2 ≠ 0))) :    ((yFluxJumpExprs CL CR UL UR P).flux_jump_f = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) := by 
    set sL := (ySpeedFamilyExprs CL CR UL UR P).speed1 with hsL
    set sR := (ySpeedFamilyExprs CL CR UL UR P).speed2 with hsR
    have gap : sR - sL ≠ 0 := by simpa only [hsL, hsR, ySpeedFamilyExprs]
      using SpeedGapNondegenerate
    have fluctuationSum : ∀ w1 w2 : ℝ,
      w1 * min sL 0 + w2 * min sR 0 + (w1 * max sL 0 + w2 * max sR 0)
      = w1 * sL + w2 * sR := by
      intro w1 w2
      linear_combination w1 * min_add_max sL 0 + w2 * min_add_max sR 0
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_f
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_f * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_f * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_f _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f :=
                  (fluctuationSum _ _).symm

end viscous_burgers_full_2d_lax_friedrichs

namespace viscous_burgers_full_2d_p2_modal_dg

open viscous_burgers_full_2d

structure ModalState where
  dg_state_f_0 : Real
  dg_state_f_1 : Real
  dg_state_f_2 : Real
  dg_state_f_3 : Real
  dg_state_f_4 : Real
  dg_state_f_5 : Real
  dg_state_f_6 : Real
  dg_state_f_7 : Real
  dg_state_f_8 : Real

structure ModalBasis where
  dg_basis_0 : Real
  dg_basis_1 : Real
  dg_basis_2 : Real

structure ModalBasis2D where
  xModalBasis : ModalBasis
  yModalBasis : ModalBasis

noncomputable def xModalBasisExprs (xi : Real) : ModalBasis :=
  {
    dg_basis_0 := 1
    dg_basis_1 := xi
    dg_basis_2 := ((1 / 2 : Real) * ((3 * xi * xi) - 1))
  }

noncomputable def yModalBasisExprs (eta : Real) : ModalBasis :=
  {
    dg_basis_0 := 1
    dg_basis_1 := eta
    dg_basis_2 := ((1 / 2 : Real) * ((3 * eta * eta) - 1))
  }

noncomputable def modalBasis (xi : Real) (eta : Real) : ModalBasis2D :=
  {
    xModalBasis := xModalBasisExprs xi
    yModalBasis := yModalBasisExprs eta
  }

structure ModalReconstruction where
  dg_reconstruction_f : Real

structure ModalReconstruction2D where
  xModalReconstruction : ModalReconstruction
  yModalReconstruction : ModalReconstruction

noncomputable def xLeftModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let f_0 := U_DG.dg_state_f_0
  let f_1 := U_DG.dg_state_f_1
  let f_2 := U_DG.dg_state_f_2
  let f_3 := U_DG.dg_state_f_3
  let f_4 := U_DG.dg_state_f_4
  let f_5 := U_DG.dg_state_f_5
  let f_6 := U_DG.dg_state_f_6
  let f_7 := U_DG.dg_state_f_7
  let f_8 := U_DG.dg_state_f_8
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  {
    dg_reconstruction_f := (((f_0 - f_1) + f_2) + (eta * ((f_3 - f_4) + f_5)) + (((1 / 2 : Real) * ((3 * eta * eta) -
      1)) * ((f_6 - f_7) + f_8)))
  }

noncomputable def yLeftModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let f_0 := U_DG.dg_state_f_0
  let f_1 := U_DG.dg_state_f_1
  let f_2 := U_DG.dg_state_f_2
  let f_3 := U_DG.dg_state_f_3
  let f_4 := U_DG.dg_state_f_4
  let f_5 := U_DG.dg_state_f_5
  let f_6 := U_DG.dg_state_f_6
  let f_7 := U_DG.dg_state_f_7
  let f_8 := U_DG.dg_state_f_8
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  {
    dg_reconstruction_f := (((f_0 - f_3) + f_6) + (xi * ((f_1 - f_4) + f_7)) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) *
      ((f_2 - f_5) + f_8)))
  }

noncomputable def xRightModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let f_0 := U_DG.dg_state_f_0
  let f_1 := U_DG.dg_state_f_1
  let f_2 := U_DG.dg_state_f_2
  let f_3 := U_DG.dg_state_f_3
  let f_4 := U_DG.dg_state_f_4
  let f_5 := U_DG.dg_state_f_5
  let f_6 := U_DG.dg_state_f_6
  let f_7 := U_DG.dg_state_f_7
  let f_8 := U_DG.dg_state_f_8
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  {
    dg_reconstruction_f := (((f_0 + f_1) + f_2) + (eta * ((f_3 + f_4) + f_5)) + (((1 / 2 : Real) * ((3 * eta * eta) -
      1)) * ((f_6 + f_7) + f_8)))
  }

noncomputable def yRightModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let f_0 := U_DG.dg_state_f_0
  let f_1 := U_DG.dg_state_f_1
  let f_2 := U_DG.dg_state_f_2
  let f_3 := U_DG.dg_state_f_3
  let f_4 := U_DG.dg_state_f_4
  let f_5 := U_DG.dg_state_f_5
  let f_6 := U_DG.dg_state_f_6
  let f_7 := U_DG.dg_state_f_7
  let f_8 := U_DG.dg_state_f_8
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  {
    dg_reconstruction_f := (((f_0 + f_3) + f_6) + (xi * ((f_1 + f_4) + f_7)) + (((1 / 2 : Real) * ((3 * xi * xi) - 1)) *
      ((f_2 + f_5) + f_8)))
  }

noncomputable def leftModalReconstruction (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction2D :=
  {
    xModalReconstruction := xLeftModalReconstructionExprs xi eta C P U_DG
    yModalReconstruction := yLeftModalReconstructionExprs xi eta C P U_DG
  }

noncomputable def rightModalReconstruction (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction2D :=
  {
    xModalReconstruction := xRightModalReconstructionExprs xi eta C P U_DG
    yModalReconstruction := yRightModalReconstructionExprs xi eta C P U_DG
  }

theorem xLeftModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
      }
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f := by
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yLeftModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
      }
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f := by
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xRightModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
      }
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f := by
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yRightModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
      }
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f := by
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xLeftModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := D
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
      }
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f - D := by
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yLeftModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := D
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
      }
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f - D := by
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xRightModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := D
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
      }
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f + D := by
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yRightModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := D
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
      }
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_f) = U.f + D := by
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp

structure VolumeIntegral where
  dg_volume_integral_f_0 : Real
  dg_volume_integral_f_1 : Real
  dg_volume_integral_f_2 : Real
  dg_volume_integral_f_3 : Real
  dg_volume_integral_f_4 : Real
  dg_volume_integral_f_5 : Real
  dg_volume_integral_f_6 : Real
  dg_volume_integral_f_7 : Real
  dg_volume_integral_f_8 : Real

structure VolumeIntegral2D where
  xVolumeIntegral : VolumeIntegral
  yVolumeIntegral : VolumeIntegral

noncomputable def xVolumeIntegralExprs  (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral :=
  let x := C.x
  let y := C.y
  let f_0 := U_DG.dg_state_f_0
  let f_1 := U_DG.dg_state_f_1
  let f_2 := U_DG.dg_state_f_2
  let f_3 := U_DG.dg_state_f_3
  let f_4 := U_DG.dg_state_f_4
  let f_5 := U_DG.dg_state_f_5
  let f_6 := U_DG.dg_state_f_6
  let f_7 := U_DG.dg_state_f_7
  let f_8 := U_DG.dg_state_f_8
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let expr1 := (5 / 9)
  let expr2 := (Real.sqrt (3 / 5))
  let expr3 := (expr2 * f_1)
  let expr4 := ((2 / 5 : Real) * f_2)
  let expr5 := ((f_0 - expr3) + expr4)
  let expr6 := (-(expr2))
  let expr7 := (expr2 * f_4)
  let expr8 := ((2 / 5 : Real) * f_5)
  let expr9 := ((f_3 - expr7) + expr8)
  let expr10 := (expr2 * f_7)
  let expr11 := ((2 / 5 : Real) * f_8)
  let expr12 := ((f_6 - expr10) + expr11)
  let expr13 := ((2 / 5 : Real) * expr12)
  let expr14 := (expr5 + (expr6 * expr9) + expr13)
  let expr15 := ((1 / 2 : Real) * (expr14 * expr14))
  let expr16 := (expr1 * expr15)
  let expr17 := (8 / 9)
  let expr18 := (f_0 - ((1 / 2 : Real) * f_2))
  let expr19 := (f_3 - ((1 / 2 : Real) * f_5))
  let expr20 := (f_6 - ((1 / 2 : Real) * f_8))
  let expr21 := ((2 / 5 : Real) * expr20)
  let expr22 := (expr18 + (expr6 * expr19) + expr21)
  let expr23 := ((1 / 2 : Real) * (expr22 * expr22))
  let expr24 := ((f_0 + expr3) + expr4)
  let expr25 := ((f_3 + expr7) + expr8)
  let expr26 := ((f_6 + expr10) + expr11)
  let expr27 := ((2 / 5 : Real) * expr26)
  let expr28 := (expr24 + (expr6 * expr25) + expr27)
  let expr29 := ((1 / 2 : Real) * (expr28 * expr28))
  let expr30 := (expr1 * expr29)
  let expr31 := ((expr16 + (expr17 * expr23)) + expr30)
  let expr32 := (expr5 - ((1 / 2 : Real) * expr12))
  let expr33 := ((1 / 2 : Real) * (expr32 * expr32))
  let expr34 := (expr18 - ((1 / 2 : Real) * expr20))
  let expr35 := (expr17 * ((1 / 2 : Real) * (expr34 * expr34)))
  let expr36 := (expr24 - ((1 / 2 : Real) * expr26))
  let expr37 := ((1 / 2 : Real) * (expr36 * expr36))
  let expr38 := (((expr1 * expr33) + expr35) + (expr1 * expr37))
  let expr39 := (expr5 + (expr2 * expr9) + expr13)
  let expr40 := ((1 / 2 : Real) * (expr39 * expr39))
  let expr41 := (expr1 * expr40)
  let expr42 := (expr18 + (expr2 * expr19) + expr21)
  let expr43 := ((1 / 2 : Real) * (expr42 * expr42))
  let expr44 := (expr24 + (expr2 * expr25) + expr27)
  let expr45 := ((1 / 2 : Real) * (expr44 * expr44))
  let expr46 := (expr1 * expr45)
  let expr47 := ((expr41 + (expr17 * expr43)) + expr46)
  let expr48 := ((5 / 3) * expr2)
  let expr49 := (expr48 * (expr29 - expr15))
  let expr50 := (expr48 * (expr37 - expr33))
  let expr51 := (expr48 * (expr45 - expr40))
  let expr52 := (expr1 * expr2)
  let expr53 := ((expr16 + (expr17 * expr33)) + expr41)
  let expr54 := (((expr1 * expr23) + expr35) + (expr1 * expr43))
  let expr55 := ((expr30 + (expr17 * expr37)) + expr46)
  let expr56 := (expr48 * (expr40 - expr15))
  let expr57 := (expr48 * (expr43 - expr23))
  let expr58 := (expr48 * (expr45 - expr29))
  {
    dg_volume_integral_f_0 := 0
    dg_volume_integral_f_1 := (((expr1 * expr31) + (expr17 * expr38)) + (expr1 * expr47))
    dg_volume_integral_f_2 := (((expr1 * expr49) + (expr17 * expr50)) + (expr1 * expr51))
    dg_volume_integral_f_3 := 0
    dg_volume_integral_f_4 := (expr52 * (expr47 - expr31))
    dg_volume_integral_f_5 := (expr52 * (expr51 - expr49))
    dg_volume_integral_f_6 := 0
    dg_volume_integral_f_7 := (((expr1 * ((2 / 5 : Real) * expr31)) + (-((expr17 * ((1 / 2 : Real) * expr38))))) +
      (expr1 * ((2 / 5 : Real) * expr47)))
    dg_volume_integral_f_8 := (((expr1 * ((2 / 5 : Real) * expr49)) + (-((expr17 * ((1 / 2 : Real) * expr50))))) +
      (expr1 * ((2 / 5 : Real) * expr51)))
  }

noncomputable def yVolumeIntegralExprs  (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral :=
  let x := C.x
  let y := C.y
  let f_0 := U_DG.dg_state_f_0
  let f_1 := U_DG.dg_state_f_1
  let f_2 := U_DG.dg_state_f_2
  let f_3 := U_DG.dg_state_f_3
  let f_4 := U_DG.dg_state_f_4
  let f_5 := U_DG.dg_state_f_5
  let f_6 := U_DG.dg_state_f_6
  let f_7 := U_DG.dg_state_f_7
  let f_8 := U_DG.dg_state_f_8
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let expr1 := (5 / 9)
  let expr2 := (Real.sqrt (3 / 5))
  let expr3 := (expr2 * f_1)
  let expr4 := ((2 / 5 : Real) * f_2)
  let expr5 := ((f_0 - expr3) + expr4)
  let expr6 := (-(expr2))
  let expr7 := (expr2 * f_4)
  let expr8 := ((2 / 5 : Real) * f_5)
  let expr9 := ((f_3 - expr7) + expr8)
  let expr10 := (expr2 * f_7)
  let expr11 := ((2 / 5 : Real) * f_8)
  let expr12 := ((f_6 - expr10) + expr11)
  let expr13 := ((2 / 5 : Real) * expr12)
  let expr14 := (expr5 + (expr6 * expr9) + expr13)
  let expr15 := ((1 / 2 : Real) * (expr14 * expr14))
  let expr16 := (expr1 * expr15)
  let expr17 := (8 / 9)
  let expr18 := (f_0 - ((1 / 2 : Real) * f_2))
  let expr19 := (f_3 - ((1 / 2 : Real) * f_5))
  let expr20 := (f_6 - ((1 / 2 : Real) * f_8))
  let expr21 := ((2 / 5 : Real) * expr20)
  let expr22 := (expr18 + (expr6 * expr19) + expr21)
  let expr23 := ((1 / 2 : Real) * (expr22 * expr22))
  let expr24 := ((f_0 + expr3) + expr4)
  let expr25 := ((f_3 + expr7) + expr8)
  let expr26 := ((f_6 + expr10) + expr11)
  let expr27 := ((2 / 5 : Real) * expr26)
  let expr28 := (expr24 + (expr6 * expr25) + expr27)
  let expr29 := ((1 / 2 : Real) * (expr28 * expr28))
  let expr30 := (expr1 * expr29)
  let expr31 := ((expr16 + (expr17 * expr23)) + expr30)
  let expr32 := (expr5 - ((1 / 2 : Real) * expr12))
  let expr33 := ((1 / 2 : Real) * (expr32 * expr32))
  let expr34 := (expr18 - ((1 / 2 : Real) * expr20))
  let expr35 := (expr17 * ((1 / 2 : Real) * (expr34 * expr34)))
  let expr36 := (expr24 - ((1 / 2 : Real) * expr26))
  let expr37 := ((1 / 2 : Real) * (expr36 * expr36))
  let expr38 := (((expr1 * expr33) + expr35) + (expr1 * expr37))
  let expr39 := (expr5 + (expr2 * expr9) + expr13)
  let expr40 := ((1 / 2 : Real) * (expr39 * expr39))
  let expr41 := (expr1 * expr40)
  let expr42 := (expr18 + (expr2 * expr19) + expr21)
  let expr43 := ((1 / 2 : Real) * (expr42 * expr42))
  let expr44 := (expr24 + (expr2 * expr25) + expr27)
  let expr45 := ((1 / 2 : Real) * (expr44 * expr44))
  let expr46 := (expr1 * expr45)
  let expr47 := ((expr41 + (expr17 * expr43)) + expr46)
  let expr48 := ((5 / 3) * expr2)
  let expr49 := (expr48 * (expr29 - expr15))
  let expr50 := (expr48 * (expr37 - expr33))
  let expr51 := (expr48 * (expr45 - expr40))
  let expr52 := (expr1 * expr2)
  let expr53 := ((expr16 + (expr17 * expr33)) + expr41)
  let expr54 := (((expr1 * expr23) + expr35) + (expr1 * expr43))
  let expr55 := ((expr30 + (expr17 * expr37)) + expr46)
  let expr56 := (expr48 * (expr40 - expr15))
  let expr57 := (expr48 * (expr43 - expr23))
  let expr58 := (expr48 * (expr45 - expr29))
  {
    dg_volume_integral_f_0 := 0
    dg_volume_integral_f_1 := 0
    dg_volume_integral_f_2 := 0
    dg_volume_integral_f_3 := (((expr1 * expr53) + (expr17 * expr54)) + (expr1 * expr55))
    dg_volume_integral_f_4 := (expr52 * (expr55 - expr53))
    dg_volume_integral_f_5 := (((expr1 * ((2 / 5 : Real) * expr53)) + (-((expr17 * ((1 / 2 : Real) * expr54))))) +
      (expr1 * ((2 / 5 : Real) * expr55)))
    dg_volume_integral_f_6 := (((expr1 * expr56) + (expr17 * expr57)) + (expr1 * expr58))
    dg_volume_integral_f_7 := (expr52 * (expr58 - expr56))
    dg_volume_integral_f_8 := (((expr1 * ((2 / 5 : Real) * expr56)) + (-((expr17 * ((1 / 2 : Real) * expr57))))) +
      (expr1 * ((2 / 5 : Real) * expr58)))
  }

noncomputable def volumeIntegrals (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral2D :=
  {
    xVolumeIntegral := xVolumeIntegralExprs C P U_DG
    yVolumeIntegral := yVolumeIntegralExprs C P U_DG
  }

theorem xVolumeIntegralConsistent (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_f_0) = 0 := by
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp

theorem yVolumeIntegralConsistent (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
      }
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_f_0) = 0 := by
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp

theorem xVolumeIntegralLinearityPreservation (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_f_1) = 4 * (xFluxExprs C P U).flux_f := by
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp

theorem yVolumeIntegralLinearityPreservation (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
        dg_state_f_3 := 0
        dg_state_f_4 := 0
        dg_state_f_5 := 0
        dg_state_f_6 := 0
        dg_state_f_7 := 0
        dg_state_f_8 := 0
      }
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_f_3) = 4 * (yFluxExprs C P U).flux_f := by
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp

end viscous_burgers_full_2d_p2_modal_dg

  namespace viscous_burgers_full_2d_ssp_rk3

open viscous_burgers_full_2d

structure Stage where
  stage_f : Real

structure StageFamily where
  stage1 : Stage
  stage2 : Stage
  stage3 : Stage

structure Stages2D where
  xStageFamily : StageFamily
  yStageFamily : StageFamily
  sourceStageFamily : StageFamily

noncomputable def xStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
      }
  }

noncomputable def yStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
      }
  }

noncomputable def sourceStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  {
    stage1 :=
      {
        stage_f := (f0 + (dt * f0_rhs))
      }
    stage2 :=
      {
        stage_f := (((3 / 4 : Real) * f0) + ((1 / 4 : Real) * (f1 + (dt * f1_rhs))))
      }
    stage3 :=
      {
        stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))))
      }
  }

noncomputable def stages (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates) (U0 : State) (U1 : State) (U2 : State)
    (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : Stages2D :=
  {
    xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    yStageFamily := yStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
  }

theorem xStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_f) = U.f := by
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  . simp [xStageFamilyExprs] <;> ring_nf

theorem yStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_f) = U.f ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_f) = U.f ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_f) = U.f := by
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  . simp [yStageFamilyExprs] <;> ring_nf

theorem sourceStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_f) = U.f := by
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  . simp [sourceStageFamilyExprs] <;> ring_nf

theorem xStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        f := 0
      }
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f := by
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  . simp [xStageFamilyExprs] <;> ring_nf

theorem yStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        f := 0
      }
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f := by
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  . simp [yStageFamilyExprs] <;> ring_nf

theorem sourceStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        f := 0
      }
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_f) = U.f ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_f) = U.f := by
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  . simp [sourceStageFamilyExprs] <;> ring_nf

end viscous_burgers_full_2d_ssp_rk3

namespace viscous_burgers_full_2d_centered_diffusion

open viscous_burgers_full_2d

structure InterfaceState where
  interface_f : Real

structure InterfaceState2D where
  xInterfaceState : InterfaceState
  yInterfaceState : InterfaceState

noncomputable def xInterfaceStateExprs (C_Lx : Coordinates) (C_Rx : Coordinates)
    (U_Lx : State) (U_Rx : State) (P : Parameters) : InterfaceState :=
  let x_Lx := C_Lx.x
  let x_Rx := C_Rx.x
  let y_Lx := C_Lx.y
  let y_Rx := C_Rx.y
  let f_Lx := U_Lx.f
  let f_Rx := U_Rx.f
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  {
    interface_f := ((1 / 2 : Real) * (f_Lx + f_Rx))
  }

noncomputable def yInterfaceStateExprs (C_Ly : Coordinates) (C_Ry : Coordinates)
    (U_Ly : State) (U_Ry : State) (P : Parameters) : InterfaceState :=
  let x_Ly := C_Ly.x
  let x_Ry := C_Ry.x
  let y_Ly := C_Ly.y
  let y_Ry := C_Ry.y
  let f_Ly := U_Ly.f
  let f_Ry := U_Ry.f
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  {
    interface_f := ((1 / 2 : Real) * (f_Ly + f_Ry))
  }

noncomputable def interfaceState (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : InterfaceState2D :=
  {
    xInterfaceState := xInterfaceStateExprs CL CR UL UR P
    yInterfaceState := yInterfaceStateExprs CL CR UL UR P
  }

theorem xInterfaceStateConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xInterfaceStateExprs C C U U P).interface_f) = U.f := by
  . simp [xInterfaceStateExprs] <;> (ring_nf)

theorem yInterfaceStateConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yInterfaceStateExprs C C U U P).interface_f) = U.f := by
  . simp [yInterfaceStateExprs] <;> (ring_nf)

theorem xInterfaceStateSymmetric (C_Lx : Coordinates) (C_Rx : Coordinates)
    (U_Lx : State) (U_Rx : State) (P : Parameters) :
    ((xInterfaceStateExprs C_Lx C_Rx U_Lx U_Rx P).interface_f) = ((xInterfaceStateExprs C_Rx C_Lx U_Rx U_Lx P).interface_f) := by
  . simp [xInterfaceStateExprs] <;> (ring_nf)

theorem yInterfaceStateSymmetric (C_Ly : Coordinates) (C_Ry : Coordinates)
    (U_Ly : State) (U_Ry : State) (P : Parameters) :
    ((yInterfaceStateExprs C_Ly C_Ry U_Ly U_Ry P).interface_f) = ((yInterfaceStateExprs C_Ry C_Ly U_Ry U_Ly P).interface_f) := by
  . simp [yInterfaceStateExprs] <;> (ring_nf)

structure InterfaceGradient where
  interface_f_x : Real
  interface_f_y : Real

structure InterfaceGradients2D where
  xInterfaceGradient : InterfaceGradient
  yInterfaceGradient : InterfaceGradient

noncomputable def xInterfaceGradientExprs (C_Lx : Coordinates) (C_Rx : Coordinates)
    (U_Lx: State) (U_Rx : State)
    (C_Lx_Ly : Coordinates) (C_Lx_Ry : Coordinates)
    (C_Rx_Ly : Coordinates) (C_Rx_Ry : Coordinates)
    (U_Lx_Ly : State) (U_Lx_Ry : State)
    (U_Rx_Ly : State) (U_Rx_Ry : State) (P : Parameters) : InterfaceGradient :=
  let x_Lx := C_Lx.x
  let x_Rx := C_Rx.x
  let y_Lx_Ly := C_Lx_Ly.y
  let y_Lx_Ry := C_Lx_Ry.y
  let y_Rx_Ly := C_Rx_Ly.y
  let y_Rx_Ry := C_Rx_Ry.y
  let f_Lx := U_Lx.f
  let f_Rx := U_Rx.f
  let f_Lx_Ly := U_Lx_Ly.f
  let f_Lx_Ry := U_Lx_Ry.f
  let f_Rx_Ly := U_Rx_Ly.f
  let f_Rx_Ry := U_Rx_Ry.f
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  {
    interface_f_x := ((f_Rx - f_Lx) / (x_Rx - x_Lx))
    interface_f_y := ((1 / 2 : Real) * (((f_Lx_Ry - f_Lx_Ly) / (y_Lx_Ry - y_Lx_Ly)) + ((f_Rx_Ry - f_Rx_Ly) / (y_Rx_Ry -
      y_Rx_Ly))))
  }

noncomputable def yInterfaceGradientExprs (C_Ly_Lx : Coordinates) (C_Ly_Rx : Coordinates)
    (C_Ry_Lx : Coordinates) (C_Ry_Rx : Coordinates)
    (U_Ly_Lx : State) (U_Ly_Rx : State)
    (U_Ry_Lx : State) (U_Ry_Rx : State)
    (C_Ly : Coordinates) (C_Ry : Coordinates)
    (U_Ly: State) (U_Ry : State) (P : Parameters) : InterfaceGradient :=
  let x_Ly_Lx := C_Ly_Lx.x
  let x_Ly_Rx := C_Ly_Rx.x
  let x_Ry_Lx := C_Ry_Lx.x
  let x_Ry_Rx := C_Ry_Rx.x
  let y_Ly := C_Ly.y
  let y_Ry := C_Ry.y
  let f_Ly_Lx := U_Ly_Lx.f
  let f_Ly_Rx := U_Ly_Rx.f
  let f_Ry_Lx := U_Ry_Lx.f
  let f_Ry_Rx := U_Ry_Rx.f
  let f_Ly := U_Ly.f
  let f_Ry := U_Ry.f
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  {
    interface_f_x := ((1 / 2 : Real) * (((f_Ly_Rx - f_Ly_Lx) / (x_Ly_Rx - x_Ly_Lx)) + ((f_Ry_Rx - f_Ry_Lx) / (x_Ry_Rx -
      x_Ry_Lx))))
    interface_f_y := ((f_Ry - f_Ly) / (y_Ry - y_Ly))
  }

theorem xInterfaceGradientConsistency (C_Lx : Coordinates) (C_Rx : Coordinates)
    (Ux: State)
    (C_Lx_Ly : Coordinates) (C_Lx_Ry : Coordinates)
    (C_Rx_Ly : Coordinates) (C_Rx_Ry : Coordinates)
    (U_Lx : State) (U_Rx : State) (P : Parameters) :
    ((xInterfaceGradientExprs C_Lx C_Rx Ux Ux C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx U_Lx U_Rx U_Rx P).interface_f_x) = 0 ∧
    ((xInterfaceGradientExprs C_Lx C_Rx Ux Ux C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx U_Lx U_Rx U_Rx P).interface_f_y) = 0 := by
  constructor
  . simp [xInterfaceGradientExprs] <;> ring_nf <;> field_simp
  . simp [xInterfaceGradientExprs] <;> ring_nf <;> field_simp

theorem yInterfaceGradientConsistency (C_Ly_Lx : Coordinates) (C_Ly_Rx : Coordinates)
    (C_Ry_Lx : Coordinates) (C_Ry_Rx : Coordinates)
    (U_Ly : State) (U_Ry : State)
    (C_Ly : Coordinates) (C_Ry : Coordinates)
    (Uy: State) (P : Parameters) :
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly U_Ly U_Ry U_Ry C_Ly C_Ry Uy Uy P).interface_f_x) = 0 ∧
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly U_Ly U_Ry U_Ry C_Ly C_Ry Uy Uy P).interface_f_y) = 0 := by
  constructor
  . simp [yInterfaceGradientExprs] <;> ring_nf <;> field_simp
  . simp [yInterfaceGradientExprs] <;> ring_nf <;> field_simp

theorem xInterfaceGradientAntisymmetric (C_Lx : Coordinates) (C_Rx : Coordinates)
    (U_Lx : State) (U_Rx : State)
    (C_Lx_Ly : Coordinates) (C_Lx_Ry : Coordinates)
    (C_Rx_Ly : Coordinates) (C_Rx_Ry : Coordinates)
    (U_Lx_Ly : State) (U_Lx_Ry : State)
    (U_Rx_Ly : State) (U_Rx_Ry : State) (P : Parameters) :
    ((xInterfaceGradientExprs C_Lx C_Rx U_Lx U_Rx C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx_Ly U_Lx_Ry U_Rx_Ly U_Rx_Ry
      P).interface_f_x) = -((xInterfaceGradientExprs C_Lx C_Rx U_Rx U_Lx C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx_Ry U_Lx_Ly
      U_Rx_Ry U_Rx_Ly P).interface_f_x) ∧
    ((xInterfaceGradientExprs C_Lx C_Rx U_Lx U_Rx C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx_Ly U_Lx_Ry U_Rx_Ly U_Rx_Ry
      P).interface_f_y) = -((xInterfaceGradientExprs C_Lx C_Rx U_Rx U_Lx C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx_Ry U_Lx_Ly
      U_Rx_Ry U_Rx_Ly P).interface_f_y) := by
  constructor
  . simp [xInterfaceGradientExprs] <;> (ring_nf)
  . simp [xInterfaceGradientExprs] <;> (ring_nf)

theorem yInterfaceGradientAntisymmetric (C_Ly_Lx : Coordinates) (C_Ly_Rx : Coordinates)
    (C_Ry_Lx : Coordinates) (C_Ry_Rx : Coordinates)
    (U_Ly_Lx : State) (U_Ly_Rx : State)
    (U_Ry_Lx : State) (U_Ry_Rx : State)
    (C_Ly : Coordinates) (C_Ry : Coordinates)
    (U_Ly : State) (U_Ry : State) (P : Parameters) :
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly_Lx U_Ly_Rx U_Ry_Lx U_Ry_Rx C_Ly C_Ry U_Ly U_Ry
      P).interface_f_x) = -((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly_Rx U_Ly_Lx U_Ry_Rx U_Ry_Lx
      C_Ly C_Ry U_Ry U_Ly P).interface_f_x) ∧
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly_Lx U_Ly_Rx U_Ry_Lx U_Ry_Rx C_Ly C_Ry U_Ly U_Ry
      P).interface_f_y) = -((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly_Rx U_Ly_Lx U_Ry_Rx U_Ry_Lx
      C_Ly C_Ry U_Ry U_Ly P).interface_f_y) := by
  constructor
  . simp [yInterfaceGradientExprs] <;> (ring_nf)
  . simp [yInterfaceGradientExprs] <;> (ring_nf)

end viscous_burgers_full_2d_centered_diffusion