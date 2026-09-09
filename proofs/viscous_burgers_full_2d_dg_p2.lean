import Mathlib

set_option linter.unusedVariables false
set_option linter.unusedTactic false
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
  {
    flux_f := ((1 / 2 : Real) * f * f)
  }

noncomputable def yFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let nu_xx := P.nu_xx
  let nu_xy := P.nu_xy
  let nu_yx := P.nu_yx
  let nu_yy := P.nu_yy
  let f := U.f
  {
    flux_f := ((1 / 2 : Real) * f * f)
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
        d_f := ((0.0 * f * f) + ((1 / 2 : Real) * 1 * f) + ((1 / 2 : Real) * f * 1))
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
        d_f := ((0.0 * f * f) + ((1 / 2 : Real) * 1 * f) + ((1 / 2 : Real) * f * 1))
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
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]

theorem yWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (yWaveSpeedExprs C P U).mu1) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda1)) := by
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs]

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
  . simp only [xDiffusiveFluxExprs]
    norm_num

theorem yDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        f_x := 0
        f_y := 0
      }
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_f) = 0 := by
  . simp only [yDiffusiveFluxExprs]
    norm_num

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
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * ((f_R - f_L) - ((((1 / 2 : Real) * (f_R * f_R)) - ((1 / 2 : Real) * (f_L * f_L))) /
          (max (abs f_L) (abs f_R)))))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * ((f_R - f_L) + ((((1 / 2 : Real) * (f_R * f_R)) - ((1 / 2 : Real) * (f_L * f_L))) /
          (max (abs f_L) (abs f_R)))))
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
  {
    wave1 :=
      {
        wave_f := ((1 / 2 : Real) * ((f_R - f_L) - ((((1 / 2 : Real) * (f_R * f_R)) - ((1 / 2 : Real) * (f_L * f_L))) /
          (max (abs f_L) (abs f_R)))))
      }
    wave2 :=
      {
        wave_f := ((1 / 2 : Real) * ((f_R - f_L) + ((((1 / 2 : Real) * (f_R * f_R)) - ((1 / 2 : Real) * (f_L * f_L))) /
          (max (abs f_L) (abs f_R)))))
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves2D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
    yWaveFamily := yWaveFamilyExprs CL CR UL UR P
  }

theorem xWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((xWaveFamilyExprs C C U U P).wave1.wave_f) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_f) = 0.0 := by
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp

theorem yWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((yWaveFamilyExprs C C U U P).wave1.wave_f) = 0.0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_f) = 0.0 := by
  constructor
  . simp [yWaveFamilyExprs]
    ring_nf
    field_simp
  . simp [yWaveFamilyExprs]
    ring_nf
    field_simp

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
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf

theorem yWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((yStateJumpExprs UL UR).jump_f = (yWaveSumExprs CL CR UL UR P).wave_sum_f) := by
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs]
    ring_nf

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
  {
    speed1 := -((max (abs f_L) (abs f_R)))
    speed2 := (max (abs f_L) (abs f_R))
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
  {
    speed1 := -((max (abs f_L) (abs f_R)))
    speed2 := (max (abs f_L) (abs f_R))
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
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))
  }

noncomputable def yLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0.0))
  }

noncomputable def xRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))
  }

noncomputable def yRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_f := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_f * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_f * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0.0))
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
    ((xLeftFluctuationExprs C C U U P).fluctuation_f) = 0.0 := by
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp

theorem yLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yLeftFluctuationExprs C C U U P).fluctuation_f) = 0.0 := by
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs]
    ring_nf
    field_simp

theorem xRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightFluctuationExprs C C U U P).fluctuation_f) = 0.0 := by
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp

theorem yRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yRightFluctuationExprs C C U U P).fluctuation_f) = 0.0 := by
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs]
    ring_nf
    field_simp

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

theorem xFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters)
    (Speed1Nondegenerate : (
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
      (-((max (abs f_L) (abs f_R))) ≠ 0)))
    (Speed2Nondegenerate : (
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
      ((max (abs f_L) (abs f_R)) ≠ 0))) : 
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_f = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) := by
  . simp [xFluxJumpExprs, xFluctuationSumExprs]
    simp [xFluxExprs, xLeftFluctuationExprs, xRightFluctuationExprs]
    ring_nf
    simp [xWaveFamilyExprs, xSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]

theorem yFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters)
    (Speed1Nondegenerate : (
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
      (-((max (abs f_L) (abs f_R))) ≠ 0)))
    (Speed2Nondegenerate : (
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
      ((max (abs f_L) (abs f_R)) ≠ 0))) : 
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_f = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_f) := by
  . simp [yFluxJumpExprs, yFluctuationSumExprs]
    simp [yFluxExprs, yLeftFluctuationExprs, yRightFluctuationExprs]
    ring_nf
    simp [yWaveFamilyExprs, ySpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]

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
  . simp [xLeftModalReconstructionExprs]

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
  . simp [yLeftModalReconstructionExprs]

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
  . simp [xRightModalReconstructionExprs]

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
  . simp [yRightModalReconstructionExprs]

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
  . simp [xLeftModalReconstructionExprs]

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
  . simp [yLeftModalReconstructionExprs]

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
  . simp [xRightModalReconstructionExprs]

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
  . simp [yRightModalReconstructionExprs]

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
  {
    dg_volume_integral_f_0 := 0.0
    dg_volume_integral_f_1 := ((((5 / 9) * ((((5 / 9) * ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4
      * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 -
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 /
      5)) * f_7)) + (0.4 * f_8))))))) + ((8 / 9) * ((1 / 2 : Real) * (((f_0 - ((1 / 2 : Real) * f_2)) + (-((Real.sqrt (3
      / 5))) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))) * ((f_0 - ((1 / 2 : Real) *
      f_2)) + (-((Real.sqrt (3 / 5))) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))))))) +
      ((5 / 9) * ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) *
      ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3
      / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8))))))))) + ((8 / 9) *
      ((((5 / 9) * ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 -
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 :
      Real) * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8))))))) + ((8 / 9) * ((1 / 2 : Real) * (((f_0 - ((1 / 2 :
      Real) * f_2)) - ((1 / 2 : Real) * (f_6 - ((1 / 2 : Real) * f_8)))) * ((f_0 - ((1 / 2 : Real) * f_2)) - ((1 / 2 :
      Real) * (f_6 - ((1 / 2 : Real) * f_8)))))))) + ((5 / 9) * ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1))
      + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3
      / 5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))))) + ((5
      / 9) * ((((5 / 9) * ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5))
      * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 /
      5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8))))))) + ((8 / 9) * ((1 / 2
      : Real) * (((f_0 - ((1 / 2 : Real) * f_2)) + ((Real.sqrt (3 / 5)) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6
      - ((1 / 2 : Real) * f_8)))) * ((f_0 - ((1 / 2 : Real) * f_2)) + ((Real.sqrt (3 / 5)) * (f_3 - ((1 / 2 : Real) *
      f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))))))) + ((5 / 9) * ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5))
      * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 *
      ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5))
      * f_7)) + (0.4 * f_8))))))))))
    dg_volume_integral_f_2 := ((((5 / 9) * (((5 / 3) * (Real.sqrt (5 / 3))) * (((1 / 2 : Real) * ((((f_0 + ((Real.sqrt
      (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) +
      (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 *
      f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 +
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))) - ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4
      * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 -
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 /
      5)) * f_7)) + (0.4 * f_8))))))))) + ((8 / 9) * (((5 / 3) * (Real.sqrt (5 / 3))) * (((1 / 2 : Real) * ((((f_0 +
      ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 + ((Real.sqrt (3 / 5)) *
      f_7)) + (0.4 * f_8)))))) - ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 :
      Real) * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 *
      f_2)) - ((1 / 2 : Real) * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))))) + ((5 / 9) * (((5 / 3) *
      (Real.sqrt (5 / 3))) * (((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 /
      5)) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 /
      5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))) - ((1 / 2 : Real) *
      ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) *
      f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 /
      5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 *
      ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8))))))))))
    dg_volume_integral_f_3 := 0.0
    dg_volume_integral_f_4 := (((5 / 9) * (Real.sqrt (5 / 3))) * (((((5 / 9) * ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt
      (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) +
      (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 *
      f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt
      (3 / 5)) * f_7)) + (0.4 * f_8))))))) + ((8 / 9) * ((1 / 2 : Real) * (((f_0 - ((1 / 2 : Real) * f_2)) + ((Real.sqrt
      (3 / 5)) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))) * ((f_0 - ((1 / 2 : Real) *
      f_2)) + ((Real.sqrt (3 / 5)) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))))))) + ((5
      / 9) * ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 +
      ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) *
      (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4))
      + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))) - ((((5 / 9) * ((1 / 2 : Real)
      * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) *
      f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 /
      5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4
      * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8))))))) + ((8 / 9) * ((1 / 2 : Real) * (((f_0 - ((1 / 2 : Real)
      * f_2)) + (-((Real.sqrt (3 / 5))) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))) *
      ((f_0 - ((1 / 2 : Real) * f_2)) + (-((Real.sqrt (3 / 5))) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 /
      2 : Real) * f_8)))))))) + ((5 / 9) * ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 /
      5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) *
      ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8))))))))))
    dg_volume_integral_f_5 := (((5 / 9) * (Real.sqrt (5 / 3))) * ((((5 / 3) * (Real.sqrt (5 / 3))) * (((1 / 2 : Real) *
      ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 / 5)) *
      f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 /
      5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 *
      ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))) - ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1))
      + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 -
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt
      (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) +
      (0.4 * f_8)))))))) - (((5 / 3) * (Real.sqrt (5 / 3))) * (((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1))
      + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 +
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 /
      5)) * f_7)) + (0.4 * f_8)))))) - ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 /
      5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) *
      ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8))))))))))
    dg_volume_integral_f_6 := 0.0
    dg_volume_integral_f_7 := ((((5 / 9) * (0.4 * ((((5 / 9) * ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1))
      + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 -
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 /
      5)) * f_7)) + (0.4 * f_8))))))) + ((8 / 9) * ((1 / 2 : Real) * (((f_0 - ((1 / 2 : Real) * f_2)) + (-((Real.sqrt (3
      / 5))) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))) * ((f_0 - ((1 / 2 : Real) *
      f_2)) + (-((Real.sqrt (3 / 5))) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))))))) +
      ((5 / 9) * ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) *
      ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3
      / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))))) + -(((8 / 9) *
      ((1 / 2 : Real) * ((((5 / 9) * ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 :
      Real) * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 *
      f_2)) - ((1 / 2 : Real) * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8))))))) + ((8 / 9) * ((1 / 2 : Real) *
      (((f_0 - ((1 / 2 : Real) * f_2)) - ((1 / 2 : Real) * (f_6 - ((1 / 2 : Real) * f_8)))) * ((f_0 - ((1 / 2 : Real) *
      f_2)) - ((1 / 2 : Real) * (f_6 - ((1 / 2 : Real) * f_8)))))))) + ((5 / 9) * ((1 / 2 : Real) * ((((f_0 +
      ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 + ((Real.sqrt (3 / 5)) *
      f_7)) + (0.4 * f_8)))))))))))) + ((5 / 9) * (0.4 * ((((5 / 9) * ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) *
      f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6
      - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5))
      * f_7)) + (0.4 * f_8))))))) + ((8 / 9) * ((1 / 2 : Real) * (((f_0 - ((1 / 2 : Real) * f_2)) + ((Real.sqrt (3 / 5))
      * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))) * ((f_0 - ((1 / 2 : Real) * f_2)) +
      ((Real.sqrt (3 / 5)) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))))))) + ((5 / 9) *
      ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 +
      ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) *
      (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4))
      + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))))))
    dg_volume_integral_f_8 := ((((5 / 9) * (0.4 * (((5 / 3) * (Real.sqrt (5 / 3))) * (((1 / 2 : Real) * ((((f_0 +
      ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) +
      (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) *
      f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 *
      ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))) - ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1))
      + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 -
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 /
      5)) * f_7)) + (0.4 * f_8)))))))))) + -(((8 / 9) * ((1 / 2 : Real) * (((5 / 3) * (Real.sqrt (5 / 3))) * (((1 / 2 :
      Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 + ((Real.sqrt (3 / 5)) *
      f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 +
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))) - ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4
      * f_2)) - ((1 / 2 : Real) * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5))
      * f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))))))) + ((5 /
      9) * (0.4 * (((5 / 3) * (Real.sqrt (5 / 3))) * (((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 *
      f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt
      (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) *
      ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8)))))) - ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3
      - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) *
      (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4))
      + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))))))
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
  {
    dg_volume_integral_f_0 := 0.0
    dg_volume_integral_f_1 := 0.0
    dg_volume_integral_f_2 := 0.0
    dg_volume_integral_f_3 := ((((5 / 9) * ((((5 / 9) * ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4
      * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 -
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 /
      5)) * f_7)) + (0.4 * f_8))))))) + ((8 / 9) * ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 *
      f_2)) - ((1 / 2 : Real) * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) *
      f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))) + ((5 / 9) *
      ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 -
      ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) *
      (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4))
      + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8))))))))) + ((8 / 9) * ((((5 / 9) * ((1
      / 2 : Real) * (((f_0 - ((1 / 2 : Real) * f_2)) + (-((Real.sqrt (3 / 5))) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4
      * (f_6 - ((1 / 2 : Real) * f_8)))) * ((f_0 - ((1 / 2 : Real) * f_2)) + (-((Real.sqrt (3 / 5))) * (f_3 - ((1 / 2 :
      Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8))))))) + ((8 / 9) * ((1 / 2 : Real) * (((f_0 - ((1 / 2 :
      Real) * f_2)) - ((1 / 2 : Real) * (f_6 - ((1 / 2 : Real) * f_8)))) * ((f_0 - ((1 / 2 : Real) * f_2)) - ((1 / 2 :
      Real) * (f_6 - ((1 / 2 : Real) * f_8)))))))) + ((5 / 9) * ((1 / 2 : Real) * (((f_0 - ((1 / 2 : Real) * f_2)) +
      ((Real.sqrt (3 / 5)) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))) * ((f_0 - ((1 / 2
      : Real) * f_2)) + ((Real.sqrt (3 / 5)) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) *
      f_8)))))))))) + ((5 / 9) * ((((5 / 9) * ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 /
      5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) *
      ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8))))))) + ((8 / 9) * ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 : Real)
      * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) -
      ((1 / 2 : Real) * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))) + ((5 / 9) * ((1 / 2 : Real) * ((((f_0
      + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4
      * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) +
      (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 +
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8))))))))))
    dg_volume_integral_f_4 := (((5 / 9) * (Real.sqrt (5 / 3))) * (((((5 / 9) * ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt
      (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) +
      (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 *
      f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 +
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8))))))) + ((8 / 9) * ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) *
      f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 +
      ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8)))))))) + ((5 / 9) * ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3
      / 5)) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4
      * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 /
      5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))) - ((((5 / 9) * ((1
      / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 -
      ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) *
      (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) *
      f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8))))))) + ((8 / 9) * ((1 / 2 :
      Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 - ((Real.sqrt (3 / 5)) *
      f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 -
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))) + ((5 / 9) * ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) *
      f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6
      - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5))
      * f_7)) + (0.4 * f_8))))))))))
    dg_volume_integral_f_5 := ((((5 / 9) * (0.4 * ((((5 / 9) * ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1))
      + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 -
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 /
      5)) * f_7)) + (0.4 * f_8))))))) + ((8 / 9) * ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 *
      f_2)) - ((1 / 2 : Real) * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) *
      f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))) + ((5 / 9) *
      ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 -
      ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) *
      (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4))
      + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))))) + -(((8 / 9) * ((1 / 2 :
      Real) * ((((5 / 9) * ((1 / 2 : Real) * (((f_0 - ((1 / 2 : Real) * f_2)) + (-((Real.sqrt (3 / 5))) * (f_3 - ((1 / 2
      : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))) * ((f_0 - ((1 / 2 : Real) * f_2)) + (-((Real.sqrt (3 /
      5))) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8))))))) + ((8 / 9) * ((1 / 2 : Real) *
      (((f_0 - ((1 / 2 : Real) * f_2)) - ((1 / 2 : Real) * (f_6 - ((1 / 2 : Real) * f_8)))) * ((f_0 - ((1 / 2 : Real) *
      f_2)) - ((1 / 2 : Real) * (f_6 - ((1 / 2 : Real) * f_8)))))))) + ((5 / 9) * ((1 / 2 : Real) * (((f_0 - ((1 / 2 :
      Real) * f_2)) + ((Real.sqrt (3 / 5)) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))) *
      ((f_0 - ((1 / 2 : Real) * f_2)) + ((Real.sqrt (3 / 5)) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 :
      Real) * f_8)))))))))))) + ((5 / 9) * (0.4 * ((((5 / 9) * ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1))
      + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 +
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 /
      5)) * f_7)) + (0.4 * f_8))))))) + ((8 / 9) * ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 *
      f_2)) - ((1 / 2 : Real) * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) *
      f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))) + ((5 / 9) *
      ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 +
      ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) *
      (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4))
      + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))))))
    dg_volume_integral_f_6 := ((((5 / 9) * (((5 / 3) * (Real.sqrt (5 / 3))) * (((1 / 2 : Real) * ((((f_0 - ((Real.sqrt
      (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) +
      (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 *
      f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt
      (3 / 5)) * f_7)) + (0.4 * f_8)))))) - ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 /
      5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) *
      ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8))))))))) + ((8 / 9) * (((5 / 3) * (Real.sqrt (5 / 3))) * (((1 / 2 : Real) * (((f_0 - ((1 / 2 : Real) * f_2)) +
      ((Real.sqrt (3 / 5)) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))) * ((f_0 - ((1 / 2
      : Real) * f_2)) + ((Real.sqrt (3 / 5)) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) *
      f_8)))))) - ((1 / 2 : Real) * (((f_0 - ((1 / 2 : Real) * f_2)) + (-((Real.sqrt (3 / 5))) * (f_3 - ((1 / 2 : Real)
      * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))) * ((f_0 - ((1 / 2 : Real) * f_2)) + (-((Real.sqrt (3 / 5))) *
      (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))))))))) + ((5 / 9) * (((5 / 3) *
      (Real.sqrt (5 / 3))) * (((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 /
      5)) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 /
      5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))) - ((1 / 2 : Real) *
      ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) *
      f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 /
      5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4
      * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8))))))))))
    dg_volume_integral_f_7 := (((5 / 9) * (Real.sqrt (5 / 3))) * ((((5 / 3) * (Real.sqrt (5 / 3))) * (((1 / 2 : Real) *
      ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 / 5)) *
      f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 /
      5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 *
      ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))) - ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1))
      + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 +
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 /
      5)) * f_7)) + (0.4 * f_8)))))))) - (((5 / 3) * (Real.sqrt (5 / 3))) * (((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3
      / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4
      * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5))
      * f_7)) + (0.4 * f_8)))))) - ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 /
      5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) *
      ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8))))))))))
    dg_volume_integral_f_8 := ((((5 / 9) * (0.4 * (((5 / 3) * (Real.sqrt (5 / 3))) * (((1 / 2 : Real) * ((((f_0 -
      ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 *
      f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) +
      (0.4 * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 -
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))) - ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4
      * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 -
      ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) +
      (-((Real.sqrt (3 / 5))) * ((f_3 - ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - ((Real.sqrt (3 /
      5)) * f_7)) + (0.4 * f_8)))))))))) + -(((8 / 9) * ((1 / 2 : Real) * (((5 / 3) * (Real.sqrt (5 / 3))) * (((1 / 2 :
      Real) * (((f_0 - ((1 / 2 : Real) * f_2)) + ((Real.sqrt (3 / 5)) * (f_3 - ((1 / 2 : Real) * f_5))) + (0.4 * (f_6 -
      ((1 / 2 : Real) * f_8)))) * ((f_0 - ((1 / 2 : Real) * f_2)) + ((Real.sqrt (3 / 5)) * (f_3 - ((1 / 2 : Real) *
      f_5))) + (0.4 * (f_6 - ((1 / 2 : Real) * f_8)))))) - ((1 / 2 : Real) * ((((f_0 - ((Real.sqrt (3 / 5)) * f_1)) +
      (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 - ((Real.sqrt (3 /
      5)) * f_1)) + (0.4 * f_2)) - ((1 / 2 : Real) * ((f_6 - ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))))))) + ((5
      / 9) * (0.4 * (((5 / 3) * (Real.sqrt (5 / 3))) * (((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4
      * f_2)) + ((Real.sqrt (3 / 5)) * ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt
      (3 / 5)) * f_7)) + (0.4 * f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + ((Real.sqrt (3 / 5)) *
      ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8)))))) - ((1 / 2 : Real) * ((((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) *
      ((f_3 + ((Real.sqrt (3 / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 *
      f_8)))) * (((f_0 + ((Real.sqrt (3 / 5)) * f_1)) + (0.4 * f_2)) + (-((Real.sqrt (3 / 5))) * ((f_3 + ((Real.sqrt (3
      / 5)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + ((Real.sqrt (3 / 5)) * f_7)) + (0.4 * f_8)))))))))))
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
  . simp [xVolumeIntegralExprs]
    ring_nf
    simp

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
  . simp [yVolumeIntegralExprs]
    ring_nf
    simp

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
  . simp [xVolumeIntegralExprs, xFluxExprs]
    ring_nf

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
  . simp [yVolumeIntegralExprs, yFluxExprs]
    ring_nf

end viscous_burgers_full_2d_p2_modal_dg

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
  . simp [xInterfaceStateExprs]
    ring_nf

theorem yInterfaceStateConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yInterfaceStateExprs C C U U P).interface_f) = U.f := by
  . simp [yInterfaceStateExprs]
    ring_nf

theorem xInterfaceStateSymmetric (C_Lx : Coordinates) (C_Rx : Coordinates)
    (U_Lx : State) (U_Rx : State) (P : Parameters) :
    ((xInterfaceStateExprs C_Lx C_Rx U_Lx U_Rx P).interface_f) = ((xInterfaceStateExprs C_Rx C_Lx U_Rx U_Lx P).interface_f) := by
  . simp [xInterfaceStateExprs]
    ring_nf

theorem yInterfaceStateSymmetric (C_Ly : Coordinates) (C_Ry : Coordinates)
    (U_Ly : State) (U_Ry : State) (P : Parameters) :
    ((yInterfaceStateExprs C_Ly C_Ry U_Ly U_Ry P).interface_f) = ((yInterfaceStateExprs C_Ry C_Ly U_Ry U_Ly P).interface_f) := by
  . simp [yInterfaceStateExprs]
    ring_nf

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
    ((xInterfaceGradientExprs C_Lx C_Rx Ux Ux C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx U_Lx U_Rx U_Rx P).interface_f_x) =
      0.0 ∧
    ((xInterfaceGradientExprs C_Lx C_Rx Ux Ux C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx U_Lx U_Rx U_Rx P).interface_f_y) =
      0.0 := by
  constructor
  . simp [xInterfaceGradientExprs]
    ring_nf
    field_simp
  . simp [xInterfaceGradientExprs]
    ring_nf
    field_simp

theorem yInterfaceGradientConsistency (C_Ly_Lx : Coordinates) (C_Ly_Rx : Coordinates)
    (C_Ry_Lx : Coordinates) (C_Ry_Rx : Coordinates)
    (U_Ly : State) (U_Ry : State)
    (C_Ly : Coordinates) (C_Ry : Coordinates)
    (Uy: State) (P : Parameters) :
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly U_Ly U_Ry U_Ry C_Ly C_Ry Uy Uy P).interface_f_x) =
      0.0 ∧
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly U_Ly U_Ry U_Ry C_Ly C_Ry Uy Uy P).interface_f_y) =
      0.0 := by
  constructor
  . simp [yInterfaceGradientExprs]
    ring_nf
    field_simp
  . simp [yInterfaceGradientExprs]
    ring_nf
    field_simp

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
  . simp [xInterfaceGradientExprs]
    ring_nf
  . simp [xInterfaceGradientExprs]
    ring_nf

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
  . simp [yInterfaceGradientExprs]
    ring_nf
  . simp [yInterfaceGradientExprs]
    ring_nf

end viscous_burgers_full_2d_centered_diffusion
                    