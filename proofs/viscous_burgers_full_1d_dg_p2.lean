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

namespace viscous_burgers_full_1d

structure Coordinates where
  x : Real

structure State where
  f : Real

structure Parameters where
  nu_xx : Real

structure Flux where
  flux_f : Real

structure Fluxes1D where
  xFlux : Flux

noncomputable def xFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let nu_xx := P.nu_xx
  let f := U.f

  {
    flux_f := ((1 / 2 : Real) * f * f)
  }

noncomputable def fluxes (C : Coordinates) (P : Parameters) (U : State) : Fluxes1D :=
  {
    xFlux := xFluxExprs C P U
  }

structure WaveSpeed where
  mu1 : Real

structure WaveSpeedEstimate1D where
  xWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let nu_xx := P.nu_xx
  let f := U.f

  {
    mu1 := f
  }

noncomputable def wavespeeds (C : Coordinates) (P : Parameters) (U : State) : WaveSpeedEstimate1D :=
  {
    xWaveSpeed := xWaveSpeedExprs C P U
  }

structure StateGradient where
  d_f : Real

structure FluxJacobian where
  flux_f : StateGradient

structure FluxJacobians1D where
  xFluxJacobian : FluxJacobian

noncomputable def xFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let nu_xx := P.nu_xx
  let f := U.f

  {
    flux_f :=
      {
        d_f := ((0 * f * f) + ((1 / 2 : Real) * 1 * f) + ((1 / 2 : Real) * f * 1))
      }
  }

noncomputable def fluxJacobians (C : Coordinates) (P : Parameters) (U : State) : FluxJacobians1D :=
  {
    xFluxJacobian := xFluxJacobianExprs C P U
  }

structure FluxJacobianEigen where
  lambda1 : Real

structure FluxJacobianEigendecomposition1D where
  xFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let nu_xx := P.nu_xx
  let f := U.f

  {
    lambda1 := f
  }

noncomputable def fluxJacobianEigenvalues (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigendecomposition1D :=
  {
    xFluxJacobianEigen := xFluxJacobianEigenExprs C P U
  }

theorem xHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (xFluxJacobianEigenExprs C P U).lambda1) := by
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda1, rfl⟩

theorem xWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (xWaveSpeedExprs C P U).mu1) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda1)) := by
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf

structure SpatialGradient where
  f_x : Real

structure DiffusiveFlux where
  diffusive_flux_f : Real

structure DiffusiveFluxes1D where
  xDiffusiveFlux : DiffusiveFlux

noncomputable def xDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let nu_xx := P.nu_xx
  let f := U.f
  let f_x := DU.f_x

  {
    diffusive_flux_f := (nu_xx * f_x)
  }

noncomputable def diffusiveFluxes (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFluxes1D :=
  {
    xDiffusiveFlux := xDiffusiveFluxExprs C P U DU
  }

theorem xDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        f_x := 0
      }
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 := by
  . simp only [xDiffusiveFluxExprs] <;> ring_nf

structure Source where
  source_f : Real

noncomputable def SourceExprs (C : Coordinates) (P : Parameters) (U : State) : Source :=
  let x := C.x
  let nu_xx := P.nu_xx
  let f := U.f

  {
    source_f := 0
  }

structure SourceSpeed where
  mu1 : Real

noncomputable def SourceSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : SourceSpeed :=
  let x := C.x
  let nu_xx := P.nu_xx
  let f := U.f

  {
    mu1 := 0
  }

structure SourceJacobian where
  source_f : StateGradient

noncomputable def SourceJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobian :=
  let x := C.x
  let nu_xx := P.nu_xx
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
  let nu_xx := P.nu_xx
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

end viscous_burgers_full_1d

namespace viscous_burgers_full_1d_lax_friedrichs

open viscous_burgers_full_1d

structure Wave where
  wave_f : Real

structure WaveFamily where
  wave1 : Wave
  wave2 : Wave

structure Waves1D where
  xWaveFamily : WaveFamily

noncomputable def xWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let f_L := UL.f
  let f_R := UR.f
  let nu_xx := P.nu_xx
  let expr1 := (f_R - f_L)
  let expr2 := ((((1 / 2 : Real) * (f_R * f_R)) - ((1 / 2 : Real) * (f_L * f_L))) / (max (abs f_L) (abs f_R)))
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 - expr2))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * (expr1 + expr2))
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves1D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
  }

theorem xWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((xWaveFamilyExprs C C U U P).wave1.wave_f) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_f) = 0 := by
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp

structure StateJump where
  jump_f : Real

structure StateJumps1D where
  xStateJump : StateJump

noncomputable def xStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let f_L := UL.f
  let f_R := UR.f
  {
    jump_f := f_R - f_L
  }

noncomputable def stateJumps (UL : State) (UR : State) : StateJumps1D :=
  {
    xStateJump := xStateJumpExprs UL UR
  }

structure WaveSum where
  wave_sum_f : Real

structure WaveSums1D where
  xWaveSum : WaveSum

noncomputable def xWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_f := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_f + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_f
  }

noncomputable def waveSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSums1D :=
  {
    xWaveSum := xWaveSumExprs CL CR UL UR P
  }

theorem xWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((xStateJumpExprs UL UR).jump_f = (xWaveSumExprs CL CR UL UR P).wave_sum_f) := by
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)

structure SpeedFamily where
  speed1 : Real
  speed2 : Real

structure Speeds1D where
  xSpeedFamily : SpeedFamily

noncomputable def xSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let f_L := UL.f
  let f_R := UR.f
  let nu_xx := P.nu_xx
  let expr1 := (max (abs f_L) (abs f_R))
  {
    speed1 := (-(expr1))
    speed2 := expr1
  }

noncomputable def speeds (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Speeds1D :=
  {
    xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P
  }

structure Fluctuation where
  fluctuation_f : Real

structure Fluctuations1D where
  xFluctuation : Fluctuation

noncomputable def xLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def xRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def leftFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations1D :=
  {
    xFluctuation := xLeftFluctuationExprs CL CR UL UR P
  }

noncomputable def rightFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations1D :=
  {
    xFluctuation := xRightFluctuationExprs CL CR UL UR P
  }

theorem xLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftFluctuationExprs C C U U P).fluctuation_f) = 0 := by
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem xRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightFluctuationExprs C C U U P).fluctuation_f) = 0 := by
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

structure FluxJump where
  flux_jump_f : Real

structure FluxJumps1D where
  xFluxJump : FluxJump

noncomputable def xFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_f := (xFluxExprs CR P UR).flux_f - (xFluxExprs CL P UL).flux_f
  }

noncomputable def fluxJumps (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters): FluxJumps1D :=
  {
    xFluxJump := xFluxJumpExprs CL CR UL UR P
  }

structure FluctuationSum where
  fluctuation_sum_f : Real

structure FluctuationSums1D where
  xFluctuationSum : FluctuationSum

noncomputable def xFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_f := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_f + (xRightFluctuationExprs CL CR UL UR P).fluctuation_f
  }

noncomputable def fluctuationSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSums1D :=
  {
    xFluctuationSum := xFluctuationSumExprs CL CR UL UR P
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
      let f_L := UL.f
      let f_R := UR.f
      let nu_xx := P.nu_xx
      let expr1 := (max (abs f_L) (abs f_R))
      (expr1 - (-(expr1)) ≠ 0))) :    ((xFluxJumpExprs CL CR UL UR P).flux_jump_f = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) := by 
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

end viscous_burgers_full_1d_lax_friedrichs

namespace viscous_burgers_full_1d_p2_modal_dg

open viscous_burgers_full_1d

structure ModalState where
  dg_state_f_0 : Real
  dg_state_f_1 : Real
  dg_state_f_2 : Real

structure ModalBasis where
  dg_basis_0 : Real
  dg_basis_1 : Real
  dg_basis_2 : Real

structure ModalBasis1D where
  xModalBasis : ModalBasis

noncomputable def xModalBasisExprs (xi : Real) : ModalBasis :=
  {
    dg_basis_0 := 1
    dg_basis_1 := xi
    dg_basis_2 := ((1 / 2 : Real) * ((3 * xi * xi) - 1))
  }

noncomputable def modalBasis (xi : Real) : ModalBasis1D :=
  {
    xModalBasis := xModalBasisExprs xi
  }

structure ModalReconstruction where
  dg_reconstruction_f : Real

structure ModalReconstruction1D where
  xModalReconstruction : ModalReconstruction

noncomputable def xLeftModalReconstructionExprs (xi : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let f_0 := U_DG.dg_state_f_0
  let f_1 := U_DG.dg_state_f_1
  let f_2 := U_DG.dg_state_f_2
  let nu_xx := P.nu_xx
  {
    dg_reconstruction_f := ((f_0 - f_1) + f_2)
  }

noncomputable def xRightModalReconstructionExprs (xi : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let f_0 := U_DG.dg_state_f_0
  let f_1 := U_DG.dg_state_f_1
  let f_2 := U_DG.dg_state_f_2
  let nu_xx := P.nu_xx
  {
    dg_reconstruction_f := ((f_0 + f_1) + f_2)
  }

noncomputable def leftModalReconstruction (xi : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction1D :=
  {
    xModalReconstruction := xLeftModalReconstructionExprs xi C P U_DG
  }

noncomputable def rightModalReconstruction (xi : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction1D :=
  {
    xModalReconstruction := xRightModalReconstructionExprs xi C P U_DG
  }

theorem xLeftModalReconstructionConsistent (xi : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
      }
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_f) = U.f := by
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xRightModalReconstructionConsistent (xi : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
      }
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_f) = U.f := by
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xLeftModalReconstructionLinearityPreservation (xi : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := D
        dg_state_f_2 := 0
      }
    ((xLeftModalReconstructionExprs xi C P U_DG).dg_reconstruction_f) = U.f - D := by
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xRightModalReconstructionLinearityPreservation (xi : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := D
        dg_state_f_2 := 0
      }
    ((xRightModalReconstructionExprs xi C P U_DG).dg_reconstruction_f) = U.f + D := by
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp

structure VolumeIntegral where
  dg_volume_integral_f_0 : Real
  dg_volume_integral_f_1 : Real
  dg_volume_integral_f_2 : Real

structure VolumeIntegral1D where
  xVolumeIntegral : VolumeIntegral

noncomputable def xVolumeIntegralExprs  (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral :=
  let x := C.x
  let f_0 := U_DG.dg_state_f_0
  let f_1 := U_DG.dg_state_f_1
  let f_2 := U_DG.dg_state_f_2
  let nu_xx := P.nu_xx
  let expr1 := (5 / 9)
  let expr2 := (Real.sqrt (3 / 5))
  let expr3 := (expr2 * f_1)
  let expr4 := ((2 / 5 : Real) * f_2)
  let expr5 := ((f_0 - expr3) + expr4)
  let expr6 := ((1 / 2 : Real) * (expr5 * expr5))
  let expr7 := (f_0 - ((1 / 2 : Real) * f_2))
  let expr8 := ((f_0 + expr3) + expr4)
  let expr9 := ((1 / 2 : Real) * (expr8 * expr8))
  {
    dg_volume_integral_f_0 := 0
    dg_volume_integral_f_1 := (((expr1 * expr6) + ((8 / 9) * ((1 / 2 : Real) * (expr7 * expr7)))) + (expr1 * expr9))
    dg_volume_integral_f_2 := (((5 / 3) * expr2) * (expr9 - expr6))
  }

noncomputable def volumeIntegrals (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral1D :=
  {
    xVolumeIntegral := xVolumeIntegralExprs C P U_DG
  }

theorem xVolumeIntegralConsistent (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_f_0) = 0 := by
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp

theorem xVolumeIntegralLinearityPreservation (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_f_0 := U.f
        dg_state_f_1 := 0
        dg_state_f_2 := 0
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_f_1) = 2 * (xFluxExprs C P U).flux_f := by
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp

end viscous_burgers_full_1d_p2_modal_dg

  namespace viscous_burgers_full_1d_ssp_rk3

open viscous_burgers_full_1d

structure Stage where
  stage_f : Real

structure StageFamily where
  stage1 : Stage
  stage2 : Stage
  stage3 : Stage

structure Stages1D where
  xStageFamily : StageFamily
  sourceStageFamily : StageFamily

noncomputable def xStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let nu_xx := P.nu_xx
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
  let f0 := U0.f
  let f1 := U1.f
  let f2 := U2.f
  let f0_rhs := U0_RHS.f
  let f1_rhs := U1_RHS.f
  let f2_rhs := U2_RHS.f
  let nu_xx := P.nu_xx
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
    (P : Parameters) (dt : Real) : Stages1D :=
  {
    xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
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

end viscous_burgers_full_1d_ssp_rk3

namespace viscous_burgers_full_1d_centered_diffusion

open viscous_burgers_full_1d

structure InterfaceState where
  interface_f : Real

structure InterfaceState1D where
  xInterfaceState : InterfaceState

noncomputable def xInterfaceStateExprs (C_Lx : Coordinates) (C_Rx : Coordinates)
    (U_Lx : State) (U_Rx : State) (P : Parameters) : InterfaceState :=
  let x_Lx := C_Lx.x
  let x_Rx := C_Rx.x
  let f_Lx := U_Lx.f
  let f_Rx := U_Rx.f
  let nu_xx := P.nu_xx
  {
    interface_f := ((1 / 2 : Real) * (f_Lx + f_Rx))
  }

noncomputable def interfaceState (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : InterfaceState1D :=
  {
    xInterfaceState := xInterfaceStateExprs CL CR UL UR P
  }

theorem xInterfaceStateConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xInterfaceStateExprs C C U U P).interface_f) = U.f := by
  . simp [xInterfaceStateExprs] <;> (ring_nf)

theorem xInterfaceStateSymmetric (C_Lx : Coordinates) (C_Rx : Coordinates)
    (U_Lx : State) (U_Rx : State) (P : Parameters) :
    ((xInterfaceStateExprs C_Lx C_Rx U_Lx U_Rx P).interface_f) = ((xInterfaceStateExprs C_Rx C_Lx U_Rx U_Lx P).interface_f) := by
  . simp [xInterfaceStateExprs] <;> (ring_nf)

structure InterfaceGradient where
  interface_f_x : Real

structure InterfaceGradients1D where
  xInterfaceGradient : InterfaceGradient

noncomputable def xInterfaceGradientExprs (C_Lx : Coordinates) (C_Rx : Coordinates)
    (U_Lx: State) (U_Rx : State) (P : Parameters) : InterfaceGradient :=
  let x_Lx := C_Lx.x
  let x_Rx := C_Rx.x
  let f_Lx := U_Lx.f
  let f_Rx := U_Rx.f
  let nu_xx := P.nu_xx
  {
    interface_f_x := ((f_Rx - f_Lx) / (x_Rx - x_Lx))
  }

theorem xInterfaceGradientConsistency (C_Lx : Coordinates) (C_Rx : Coordinates)
    (Ux: State) (P : Parameters) :
    ((xInterfaceGradientExprs C_Lx C_Rx Ux Ux P).interface_f_x) = 0 := by
  . simp [xInterfaceGradientExprs] <;> ring_nf <;> field_simp

theorem xInterfaceGradientAntisymmetric (C_Lx : Coordinates) (C_Rx : Coordinates)
    (U_Lx : State) (U_Rx : State) (P : Parameters) :
    ((xInterfaceGradientExprs C_Lx C_Rx U_Lx U_Rx P).interface_f_x) = -((xInterfaceGradientExprs C_Lx C_Rx U_Rx U_Lx
      P).interface_f_x) := by
  . simp [xInterfaceGradientExprs] <;> (ring_nf)

end viscous_burgers_full_1d_centered_diffusion