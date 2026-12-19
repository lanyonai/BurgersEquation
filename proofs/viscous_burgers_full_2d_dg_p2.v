(* This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. *)

From Stdlib Require Import Reals.
From Stdlib Require Import Lra.
Open Scope R_scope.

Module viscous_burgers_full_2d.

Module Coordinates.
    Record t := mk {
          x : R;
  y : R;
    }.
End Coordinates.

Module State.
    Record t := mk {
          f : R;
    }.
End State.

Module Parameters.
    Record t := mk {
          nu_xx : R;
  nu_xy : R;
  nu_yx : R;
  nu_yy : R;
    }.
End Parameters.

Module Flux.
    Record t := mk {
          flux_f : R;
    }.
End Flux.

Module Fluxes2D.
    Record t := mk {
          xFlux : Flux.t;
  yFlux : Flux.t;
    }.
End Fluxes2D.

Definition xFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let f := U.(State.f) in
  let expr1 := ((1 / 2 : R) * f * f) in
  {|
    Flux.flux_f := expr1;
  |}.

Definition yFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let f := U.(State.f) in
  let expr1 := ((1 / 2 : R) * f * f) in
  {|
    Flux.flux_f := expr1;
  |}.

Definition fluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Fluxes2D.t :=
  {|
    Fluxes2D.xFlux := xFluxExprs C P U;
    Fluxes2D.yFlux := yFluxExprs C P U;
  |}.

Module WaveSpeed.
    Record t := mk {
          mu1 : R;
    }.
End WaveSpeed.

Module WaveSpeedEstimate2D.
    Record t := mk {
          xWaveSpeed : WaveSpeed.t;
  yWaveSpeed : WaveSpeed.t;
    }.
End WaveSpeedEstimate2D.

Definition xWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let f := U.(State.f) in

  {|
    WaveSpeed.mu1 := f;
  |}.

Definition yWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let f := U.(State.f) in

  {|
    WaveSpeed.mu1 := f;
  |}.

Definition wavespeeds (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeedEstimate2D.t :=
  {|
    WaveSpeedEstimate2D.xWaveSpeed := xWaveSpeedExprs C P U;
    WaveSpeedEstimate2D.yWaveSpeed := yWaveSpeedExprs C P U;
  |}.

Module StateGradient.
    Record t := mk {
          d_f : R;
    }.
End StateGradient.

Module FluxJacobian.
    Record t := mk {
          flux_f : StateGradient.t;
    }.
End FluxJacobian.

Module FluxJacobians2D.
    Record t := mk {
          xFluxJacobian : FluxJacobian.t;
  yFluxJacobian : FluxJacobian.t;
    }.
End FluxJacobians2D.

Definition xFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let f := U.(State.f) in

  {|
    FluxJacobian.flux_f :=
      {|
        StateGradient.d_f := ((0 * f * f) + ((1 / 2 : R) * 1 * f) + ((1 / 2 : R) * f * 1));
      |};
  |}.

Definition yFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let f := U.(State.f) in

  {|
    FluxJacobian.flux_f :=
      {|
        StateGradient.d_f := ((0 * f * f) + ((1 / 2 : R) * 1 * f) + ((1 / 2 : R) * f * 1));
      |};
  |}.

Definition fluxJacobians (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobians2D.t :=
  {|
    FluxJacobians2D.xFluxJacobian := xFluxJacobianExprs C P U;
    FluxJacobians2D.yFluxJacobian := yFluxJacobianExprs C P U;
  |}.

Module FluxJacobianEigen.
    Record t := mk {
          lambda1 : R;
    }.
End FluxJacobianEigen.

Module FluxJacobianEigendecomposition2D.
    Record t := mk {
          xFluxJacobianEigen : FluxJacobianEigen.t;
  yFluxJacobianEigen : FluxJacobianEigen.t;
    }.
End FluxJacobianEigendecomposition2D.

Definition xFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let f := U.(State.f) in

  {|
    FluxJacobianEigen.lambda1 := f;
  |}.

Definition yFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let f := U.(State.f) in

  {|
    FluxJacobianEigen.lambda1 := f;
  |}.

Definition fluxJacobianEigenvalues (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigendecomposition2D.t :=
  {|
    FluxJacobianEigendecomposition2D.xFluxJacobianEigen := xFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition2D.yFluxJacobianEigen := yFluxJacobianEigenExprs C P U;
  |}.

Theorem xHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)).
Proof. repeat split; [ exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity ].
Qed.

Theorem yHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)).
Proof. repeat split; [ exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity ].
Qed.

Theorem xWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu1))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu1))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module SpatialGradient.
    Record t := mk {
          f_x : R;
  f_y : R;
    }.
End SpatialGradient.

Module DiffusiveFlux.
    Record t := mk {
          diffusive_flux_f : R;
    }.
End DiffusiveFlux.

Module DiffusiveFluxes2D.
    Record t := mk {
          xDiffusiveFlux : DiffusiveFlux.t;
  yDiffusiveFlux : DiffusiveFlux.t;
    }.
End DiffusiveFluxes2D.

Definition xDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let f := U.(State.f) in
  let f_x := DU.(SpatialGradient.f_x) in
  let f_y := DU.(SpatialGradient.f_y) in

  {|
    DiffusiveFlux.diffusive_flux_f := ((nu_xx * f_x) + (nu_xy * f_y));
  |}.

Definition yDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let f := U.(State.f) in
  let f_x := DU.(SpatialGradient.f_x) in
  let f_y := DU.(SpatialGradient.f_y) in

  {|
    DiffusiveFlux.diffusive_flux_f := ((nu_yx * f_x) + (nu_yy * f_y));
  |}.

Definition diffusiveFluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFluxes2D.t :=
  {|
    DiffusiveFluxes2D.xDiffusiveFlux := xDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes2D.yDiffusiveFlux := yDiffusiveFluxExprs C P U DU;
  |}.

Theorem xDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.f_x := 0;
        SpatialGradient.f_y := 0;
      |} in
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_f)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.f_x := 0;
        SpatialGradient.f_y := 0;
      |} in
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_f)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module Source.
    Record t := mk {
          source_f : R;
    }.
End Source.

Definition SourceExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Source.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let f := U.(State.f) in

  {|
    Source.source_f := 0;
  |}.

Module SourceSpeed.
    Record t := mk {
          mu1 : R;
    }.
End SourceSpeed.

Definition SourceSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let f := U.(State.f) in

  {|
    SourceSpeed.mu1 := 0;
  |}.

Module SourceJacobian.
    Record t := mk {
          source_f : StateGradient.t;
    }.
End SourceJacobian.

Definition SourceJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let f := U.(State.f) in

  {|
    SourceJacobian.source_f :=
      {|
        StateGradient.d_f := 0;
      |};
  |}.

Module SourceJacobianEigen.
    Record t := mk {
          lambda1 : R;
    }.
End SourceJacobianEigen.

Definition SourceJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let f := U.(State.f) in

  {|
    SourceJacobianEigen.lambda1 := 0;
  |}.

Theorem SourceHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1)).
Proof. repeat split; [ exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1); reflexivity] .
Qed.

Theorem SourceStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu1))).
Proof. intros;  repeat match goal with |- _ /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End viscous_burgers_full_2d.

Module viscous_burgers_full_2d_lax_friedrichs.

Import viscous_burgers_full_2d.

Module Wave.
    Record t := mk {
          wave_f : R;
    }.
End Wave.

Module WaveFamily.
    Record t := mk {
          wave1 : Wave.t;
  wave2 : Wave.t;
    }.
End WaveFamily.

Module Waves2D.
    Record t := mk {
          xWaveFamily : WaveFamily.t;
  yWaveFamily : WaveFamily.t;
    }.
End Waves2D.

Definition xWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let expr1 := (f_R - f_L) in
  let expr2 := ((((1 / 2 : R) * (f_R * f_R)) - ((1 / 2 : R) * (f_L * f_L))) / (Rmax (Rabs f_L) (Rabs f_R))) in
  let expr3 := ((1 / 2 : R) * (expr1 - expr2)) in
  let expr4 := ((1 / 2 : R) * (expr1 + expr2)) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_f := expr3;
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_f := expr4;
      |};
  |}.

Definition yWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let expr1 := (f_R - f_L) in
  let expr2 := ((((1 / 2 : R) * (f_R * f_R)) - ((1 / 2 : R) * (f_L * f_L))) / (Rmax (Rabs f_L) (Rabs f_R))) in
  let expr3 := ((1 / 2 : R) * (expr1 - expr2)) in
  let expr4 := ((1 / 2 : R) * (expr1 + expr2)) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_f := expr3;
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_f := expr4;
      |};
  |}.

Definition waves (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Waves2D.t :=
  {|
    Waves2D.xWaveFamily := xWaveFamilyExprs CL CR UL UR P;
    Waves2D.yWaveFamily := yWaveFamilyExprs CL CR UL UR P;
  |}.

Theorem xWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_f)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_f)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem yWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_f)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_f)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module StateJump.
    Record t := mk {
          jump_f : R;
    }.
End StateJump.

Module StateJumps2D.
    Record t := mk {
          xStateJump : StateJump.t;
  yStateJump : StateJump.t;
    }.
End StateJumps2D.

Definition xStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  {|
    StateJump.jump_f := f_R - f_L;
  |}.

Definition yStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  {|
    StateJump.jump_f := f_R - f_L;
  |}.

Definition stateJumps (UL : State.t) (UR : State.t) : StateJumps2D.t :=
  {|
    StateJumps2D.xStateJump := xStateJumpExprs UL UR;
    StateJumps2D.yStateJump := yStateJumpExprs UL UR;
  |}.

Module WaveSum.
    Record t := mk {
          wave_sum_f : R;
    }.
End WaveSum.

Module WaveSums2D.
    Record t := mk {
          xWaveSum : WaveSum.t;
  yWaveSum : WaveSum.t;
    }.
End WaveSums2D.

Definition xWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_f := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f)
  |}.

Definition yWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_f := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f)
  |}.

Definition waveSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSums2D.t :=
  {|
    WaveSums2D.xWaveSum := xWaveSumExprs CL CR UL UR P;
    WaveSums2D.yWaveSum := yWaveSumExprs CL CR UL UR P;
  |}.

Theorem xWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((xStateJumpExprs UL UR).(StateJump.jump_f) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_f)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem yWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((yStateJumpExprs UL UR).(StateJump.jump_f) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_f)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module SpeedFamily.
    Record t := mk {
          speed1 : R;
  speed2 : R;
    }.
End SpeedFamily.

Module Speeds2D.
    Record t := mk {
          xSpeedFamily : SpeedFamily.t;
  ySpeedFamily : SpeedFamily.t;
    }.
End Speeds2D.

Definition xSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let expr1 := (Rmax (Rabs f_L) (Rabs f_R)) in
  let expr2 := (-(expr1)) in
  {|
    SpeedFamily.speed1 := expr2;
    SpeedFamily.speed2 := expr1;
  |}.

Definition ySpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let expr1 := (Rmax (Rabs f_L) (Rabs f_R)) in
  let expr2 := (-(expr1)) in
  {|
    SpeedFamily.speed1 := expr2;
    SpeedFamily.speed2 := expr1;
  |}.

Definition speeds (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Speeds2D.t :=
  {|
    Speeds2D.xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P;
    Speeds2D.ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P;
  |}.

Module Fluctuation.
    Record t := mk {
          fluctuation_f : R;
    }.
End Fluctuation.

Module Fluctuations2D.
    Record t := mk {
          xFluctuation : Fluctuation.t;
  yFluctuation : Fluctuation.t;
    }.
End Fluctuations2D.

Definition xLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition yLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition xRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition yRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition leftFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations2D.t :=
  {|
    Fluctuations2D.xFluctuation := xLeftFluctuationExprs CL CR UL UR P;
    Fluctuations2D.yFluctuation := yLeftFluctuationExprs CL CR UL UR P;
  |}.

Definition rightFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations2D.t :=
  {|
    Fluctuations2D.xFluctuation := xRightFluctuationExprs CL CR UL UR P;
    Fluctuations2D.yFluctuation := yRightFluctuationExprs CL CR UL UR P;
  |}.

Theorem xLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem yLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem xRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem yRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module FluxJump.
    Record t := mk {
          flux_jump_f : R;
    }.
End FluxJump.

Module FluxJumps2D.
    Record t := mk {
          xFluxJump : FluxJump.t;
  yFluxJump : FluxJump.t;
    }.
End FluxJumps2D.

Definition xFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_f := (xFluxExprs CR P UR).(Flux.flux_f) - (xFluxExprs CL P UL).(Flux.flux_f)
  |}.

Definition yFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_f := (yFluxExprs CR P UR).(Flux.flux_f) - (yFluxExprs CL P UL).(Flux.flux_f)
  |}.

Definition fluxJumps (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t): FluxJumps2D.t :=
  {|
    FluxJumps2D.xFluxJump := xFluxJumpExprs CL CR UL UR P;
    FluxJumps2D.yFluxJump := yFluxJumpExprs CL CR UL UR P;
  |}.

Module FluctuationSum.
    Record t := mk {
          fluctuation_sum_f : R;
    }.
End FluctuationSum.

Module FluctuationSums2D.
    Record t := mk {
          xFluctuationSum : FluctuationSum.t;
  yFluctuationSum : FluctuationSum.t;
    }.
End FluctuationSums2D.

Definition xFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_f := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f)
  |}.

Definition yFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_f := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f)
  |}.

Definition fluctuationSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSums2D.t :=
  {|
    FluctuationSums2D.xFluctuationSum := xFluctuationSumExprs CL CR UL UR P;
    FluctuationSums2D.yFluctuationSum := yFluctuationSumExprs CL CR UL UR P;
  |}.

Lemma two_wave_flux_jump (sL sR J F w1 w2 : R) :
  sR - sL <> 0 ->
  w1 = (1 / 2) * J + ((1 / 2) * ((sL + sR) * J) - F) / (sR - sL) ->
  w2 = (1 / 2) * J - ((1 / 2) * ((sL + sR) * J) - F) / (sR - sL) ->
  F = w1 * sL + w2 * sR.
Proof. intros gap -> ->. field. exact gap. Qed.

Lemma Rinv_sym_gap (a : R) : / (a - - a) = (1 / 2) * / a.
Proof.
  replace (a - - a) with (2 * a) by ring.
  rewrite Rinv_mult. f_equal. field.
Qed.

Theorem xFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let y_L := CL.(Coordinates.y) in
      let y_R := CR.(Coordinates.y) in
      let f_L := UL.(State.f) in
      let f_R := UR.(State.f) in
      let nu_xx := P.(Parameters.nu_xx) in
      let nu_xy := P.(Parameters.nu_xy) in
      let nu_yx := P.(Parameters.nu_yx) in
      let nu_yy := P.(Parameters.nu_yy) in
      let expr1 := (Rmax (Rabs f_L) (Rabs f_R)) in
      let expr2 := (-(expr1)) in
      (expr1 - expr2 <> 0))) :    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_f) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_f)).
Proof.
  set (sL := (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_f (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_f Fluctuation.fluctuation_f];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

Theorem yFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let y_L := CL.(Coordinates.y) in
      let y_R := CR.(Coordinates.y) in
      let f_L := UL.(State.f) in
      let f_R := UR.(State.f) in
      let nu_xx := P.(Parameters.nu_xx) in
      let nu_xy := P.(Parameters.nu_xy) in
      let nu_yx := P.(Parameters.nu_yx) in
      let nu_yy := P.(Parameters.nu_yy) in
      let expr1 := (Rmax (Rabs f_L) (Rabs f_R)) in
      let expr2 := (-(expr1)) in
      (expr1 - expr2 <> 0))) :    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_f) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_f)).
Proof.
  set (sL := (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_f (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_f Fluctuation.fluctuation_f];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

End viscous_burgers_full_2d_lax_friedrichs.

Module viscous_burgers_full_2d_p2_modal_dg.

Import viscous_burgers_full_2d.

Ltac add_new h :=
  let T := type of h in
  lazymatch goal with
  | _ : T |- _ => fail
  | _ => pose proof h
  end.

Ltac bound_h_family :=
  repeat match goal with
  | |- context[Rabs ?x] => add_new (Rabs_pos x)
  | _ : context[Rabs ?x] |- _ => add_new (Rabs_pos x)
  | |- context[Rmax ?x ?y] => add_new (Rmax_l x y) || add_new (Rmax_r x y)
  | _ : context[Rmax ?x ?y] |- _ => add_new (Rmax_l x y) || add_new (Rmax_r x y)
  | |- context[Rmin ?x ?y] => add_new (Rmin_l x y) || add_new (Rmin_r x y)
  | _ : context[Rmin ?x ?y] |- _  => add_new (Rmin_l x y) || add_new (Rmin_r x y)
  | |- context[sqrt ?x]  => add_new (sqrt_pos x)
  | _ : context[sqrt ?x] |- _ => add_new (sqrt_pos x)
  | |- context[sqrt ?x] =>
    lazymatch goal with
    | _ : 0 < sqrt x |- _ => fail
    | _ => assert (0 < sqrt x) by (apply sqrt_lt_R0; lra)
    end
  | _ : context[sqrt ?x] |- _ =>
    lazymatch goal with
    | _ : 0 < sqrt x |- _ => fail
    | _ => assert (0 < sqrt x) by (apply sqrt_lt_R0; lra)
    end
  end.

Ltac merge_inv_args :=
  unfold Rdiv;
  repeat match goal with
  | |- context [Rinv ?a] =>
      lazymatch a with IZR _ => fail | _ => idtac end;
      match goal with
      | |- context [Rinv ?b] =>
          tryif constr_eq a b then fail else idtac;
          lazymatch b with IZR _ => fail | _ => idtac end;
          replace (Rinv b) with (Rinv a) by (f_equal; ring)
      end
  end.

Ltac abstract_invs :=
  unfold Rdiv;
  repeat match goal with
  | |- context [Rinv ?t] =>
      lazymatch t with
      | IZR _ => fail
      | _ => let i := fresh "inv" in
             set (i := Rinv t) in *; clearbody i
      end
  end.

Module ModalState.
    Record t := mk {
          dg_state_f_0 : R;
  dg_state_f_1 : R;
  dg_state_f_2 : R;
  dg_state_f_3 : R;
  dg_state_f_4 : R;
  dg_state_f_5 : R;
  dg_state_f_6 : R;
  dg_state_f_7 : R;
  dg_state_f_8 : R;
    }.
End ModalState.

Module ModalBasis.
    Record t := mk {
          dg_basis_0 : R;
  dg_basis_1 : R;
  dg_basis_2 : R;
    }.
End ModalBasis.

Module ModalBasis2D.
    Record t := mk {
          xModalBasis : ModalBasis.t;
  yModalBasis : ModalBasis.t;
    }.
End ModalBasis2D.

Definition xModalBasisExprs (xi : R) : ModalBasis.t :=
  {|
    ModalBasis.dg_basis_0 := 1;
    ModalBasis.dg_basis_1 := xi;
    ModalBasis.dg_basis_2 := ((1 / 2 : R) * ((3 * xi * xi) - 1))
  |}.

Definition yModalBasisExprs (eta : R) : ModalBasis.t :=
  {|
    ModalBasis.dg_basis_0 := 1;
    ModalBasis.dg_basis_1 := eta;
    ModalBasis.dg_basis_2 := ((1 / 2 : R) * ((3 * eta * eta) - 1))
  |}.

Definition modalBasis (xi : R) (eta : R) : ModalBasis2D.t :=
  {|
    ModalBasis2D.xModalBasis := xModalBasisExprs xi;
    ModalBasis2D.yModalBasis := yModalBasisExprs eta;
  |}.

Module ModalReconstruction.
    Record t := mk {
          dg_reconstruction_f : R;
    }.
End ModalReconstruction.

Module ModalReconstruction2D.
    Record t := mk {
          xModalReconstruction : ModalReconstruction.t;
  yModalReconstruction : ModalReconstruction.t;
    }.
End ModalReconstruction2D.

Definition xLeftModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let f_0 := U_DG.(ModalState.dg_state_f_0) in
  let f_1 := U_DG.(ModalState.dg_state_f_1) in
  let f_2 := U_DG.(ModalState.dg_state_f_2) in
  let f_3 := U_DG.(ModalState.dg_state_f_3) in
  let f_4 := U_DG.(ModalState.dg_state_f_4) in
  let f_5 := U_DG.(ModalState.dg_state_f_5) in
  let f_6 := U_DG.(ModalState.dg_state_f_6) in
  let f_7 := U_DG.(ModalState.dg_state_f_7) in
  let f_8 := U_DG.(ModalState.dg_state_f_8) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  {|
    ModalReconstruction.dg_reconstruction_f := (((f_0 - f_1) + f_2) + (eta * ((f_3 - f_4) + f_5)) + (((1 / 2 : R) * ((3
      * eta * eta) - 1)) * ((f_6 - f_7) + f_8)))
  |}.

Definition yLeftModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let f_0 := U_DG.(ModalState.dg_state_f_0) in
  let f_1 := U_DG.(ModalState.dg_state_f_1) in
  let f_2 := U_DG.(ModalState.dg_state_f_2) in
  let f_3 := U_DG.(ModalState.dg_state_f_3) in
  let f_4 := U_DG.(ModalState.dg_state_f_4) in
  let f_5 := U_DG.(ModalState.dg_state_f_5) in
  let f_6 := U_DG.(ModalState.dg_state_f_6) in
  let f_7 := U_DG.(ModalState.dg_state_f_7) in
  let f_8 := U_DG.(ModalState.dg_state_f_8) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  {|
    ModalReconstruction.dg_reconstruction_f := (((f_0 - f_3) + f_6) + (xi * ((f_1 - f_4) + f_7)) + (((1 / 2 : R) * ((3 *
      xi * xi) - 1)) * ((f_2 - f_5) + f_8)))
  |}.

Definition xRightModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let f_0 := U_DG.(ModalState.dg_state_f_0) in
  let f_1 := U_DG.(ModalState.dg_state_f_1) in
  let f_2 := U_DG.(ModalState.dg_state_f_2) in
  let f_3 := U_DG.(ModalState.dg_state_f_3) in
  let f_4 := U_DG.(ModalState.dg_state_f_4) in
  let f_5 := U_DG.(ModalState.dg_state_f_5) in
  let f_6 := U_DG.(ModalState.dg_state_f_6) in
  let f_7 := U_DG.(ModalState.dg_state_f_7) in
  let f_8 := U_DG.(ModalState.dg_state_f_8) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  {|
    ModalReconstruction.dg_reconstruction_f := (((f_0 + f_1) + f_2) + (eta * ((f_3 + f_4) + f_5)) + (((1 / 2 : R) * ((3
      * eta * eta) - 1)) * ((f_6 + f_7) + f_8)))
  |}.

Definition yRightModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let f_0 := U_DG.(ModalState.dg_state_f_0) in
  let f_1 := U_DG.(ModalState.dg_state_f_1) in
  let f_2 := U_DG.(ModalState.dg_state_f_2) in
  let f_3 := U_DG.(ModalState.dg_state_f_3) in
  let f_4 := U_DG.(ModalState.dg_state_f_4) in
  let f_5 := U_DG.(ModalState.dg_state_f_5) in
  let f_6 := U_DG.(ModalState.dg_state_f_6) in
  let f_7 := U_DG.(ModalState.dg_state_f_7) in
  let f_8 := U_DG.(ModalState.dg_state_f_8) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  {|
    ModalReconstruction.dg_reconstruction_f := (((f_0 + f_3) + f_6) + (xi * ((f_1 + f_4) + f_7)) + (((1 / 2 : R) * ((3 *
      xi * xi) - 1)) * ((f_2 + f_5) + f_8)))
  |}.

Definition leftModalReconstruction (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction2D.t :=
  {|
    ModalReconstruction2D.xModalReconstruction := xLeftModalReconstructionExprs xi eta C P U_DG;
    ModalReconstruction2D.yModalReconstruction := yLeftModalReconstructionExprs xi eta C P U_DG
  |}.

Definition rightModalReconstruction (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction2D.t :=
  {|
    ModalReconstruction2D.xModalReconstruction := xRightModalReconstructionExprs xi eta C P U_DG;
    ModalReconstruction2D.yModalReconstruction := yRightModalReconstructionExprs xi eta C P U_DG
  |}.

Theorem xLeftModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem yLeftModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
      |} in
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem xRightModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
      |} in
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem yRightModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
      |} in
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem xLeftModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := D;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f) - D.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem yLeftModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := D;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
      |} in
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f) - D.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem xRightModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R):
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := D;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
      |} in
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f) + D.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem yRightModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R):
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := D;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
      |} in
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f) + D.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Module VolumeIntegral.
    Record t := mk {
          dg_volume_integral_f_0 : R;
  dg_volume_integral_f_1 : R;
  dg_volume_integral_f_2 : R;
  dg_volume_integral_f_3 : R;
  dg_volume_integral_f_4 : R;
  dg_volume_integral_f_5 : R;
  dg_volume_integral_f_6 : R;
  dg_volume_integral_f_7 : R;
  dg_volume_integral_f_8 : R;
    }.
End VolumeIntegral.

Module VolumeIntegral2D.
    Record t := mk {
          xVolumeIntegral : VolumeIntegral.t;
  yVolumeIntegral : VolumeIntegral.t;
    }.
End VolumeIntegral2D.

Definition xVolumeIntegralExprs (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let f_0 := U_DG.(ModalState.dg_state_f_0) in
  let f_1 := U_DG.(ModalState.dg_state_f_1) in
  let f_2 := U_DG.(ModalState.dg_state_f_2) in
  let f_3 := U_DG.(ModalState.dg_state_f_3) in
  let f_4 := U_DG.(ModalState.dg_state_f_4) in
  let f_5 := U_DG.(ModalState.dg_state_f_5) in
  let f_6 := U_DG.(ModalState.dg_state_f_6) in
  let f_7 := U_DG.(ModalState.dg_state_f_7) in
  let f_8 := U_DG.(ModalState.dg_state_f_8) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let expr1 := (5 / 9) in
  let expr2 := (sqrt (3 / 5)) in
  let expr3 := (expr2 * f_1) in
  let expr4 := ((2 / 5 : R) * f_2) in
  let expr5 := ((f_0 - expr3) + expr4) in
  let expr6 := (-(expr2)) in
  let expr7 := (expr2 * f_4) in
  let expr8 := ((2 / 5 : R) * f_5) in
  let expr9 := ((f_3 - expr7) + expr8) in
  let expr10 := (expr2 * f_7) in
  let expr11 := ((2 / 5 : R) * f_8) in
  let expr12 := ((f_6 - expr10) + expr11) in
  let expr13 := ((2 / 5 : R) * expr12) in
  let expr14 := (expr5 + (expr6 * expr9) + expr13) in
  let expr15 := ((1 / 2 : R) * (expr14 * expr14)) in
  let expr16 := (expr1 * expr15) in
  let expr17 := (8 / 9) in
  let expr18 := (f_0 - ((1 / 2 : R) * f_2)) in
  let expr19 := (f_3 - ((1 / 2 : R) * f_5)) in
  let expr20 := (f_6 - ((1 / 2 : R) * f_8)) in
  let expr21 := ((2 / 5 : R) * expr20) in
  let expr22 := (expr18 + (expr6 * expr19) + expr21) in
  let expr23 := ((1 / 2 : R) * (expr22 * expr22)) in
  let expr24 := ((f_0 + expr3) + expr4) in
  let expr25 := ((f_3 + expr7) + expr8) in
  let expr26 := ((f_6 + expr10) + expr11) in
  let expr27 := ((2 / 5 : R) * expr26) in
  let expr28 := (expr24 + (expr6 * expr25) + expr27) in
  let expr29 := ((1 / 2 : R) * (expr28 * expr28)) in
  let expr30 := (expr1 * expr29) in
  let expr31 := ((expr16 + (expr17 * expr23)) + expr30) in
  let expr32 := (expr5 - ((1 / 2 : R) * expr12)) in
  let expr33 := ((1 / 2 : R) * (expr32 * expr32)) in
  let expr34 := (expr18 - ((1 / 2 : R) * expr20)) in
  let expr35 := (expr17 * ((1 / 2 : R) * (expr34 * expr34))) in
  let expr36 := (expr24 - ((1 / 2 : R) * expr26)) in
  let expr37 := ((1 / 2 : R) * (expr36 * expr36)) in
  let expr38 := (((expr1 * expr33) + expr35) + (expr1 * expr37)) in
  let expr39 := (expr5 + (expr2 * expr9) + expr13) in
  let expr40 := ((1 / 2 : R) * (expr39 * expr39)) in
  let expr41 := (expr1 * expr40) in
  let expr42 := (expr18 + (expr2 * expr19) + expr21) in
  let expr43 := ((1 / 2 : R) * (expr42 * expr42)) in
  let expr44 := (expr24 + (expr2 * expr25) + expr27) in
  let expr45 := ((1 / 2 : R) * (expr44 * expr44)) in
  let expr46 := (expr1 * expr45) in
  let expr47 := ((expr41 + (expr17 * expr43)) + expr46) in
  let expr48 := ((5 / 3) * expr2) in
  let expr49 := (expr48 * (expr29 - expr15)) in
  let expr50 := (expr48 * (expr37 - expr33)) in
  let expr51 := (expr48 * (expr45 - expr40)) in
  let expr52 := (expr1 * expr2) in
  let expr53 := ((expr16 + (expr17 * expr33)) + expr41) in
  let expr54 := (((expr1 * expr23) + expr35) + (expr1 * expr43)) in
  let expr55 := ((expr30 + (expr17 * expr37)) + expr46) in
  let expr56 := (expr48 * (expr40 - expr15)) in
  let expr57 := (expr48 * (expr43 - expr23)) in
  let expr58 := (expr48 * (expr45 - expr29)) in
  {|
    VolumeIntegral.dg_volume_integral_f_0 := 0;
    VolumeIntegral.dg_volume_integral_f_1 := (((expr1 * expr31) + (expr17 * expr38)) + (expr1 * expr47));
    VolumeIntegral.dg_volume_integral_f_2 := (((expr1 * expr49) + (expr17 * expr50)) + (expr1 * expr51));
    VolumeIntegral.dg_volume_integral_f_3 := 0;
    VolumeIntegral.dg_volume_integral_f_4 := (expr52 * (expr47 - expr31));
    VolumeIntegral.dg_volume_integral_f_5 := (expr52 * (expr51 - expr49));
    VolumeIntegral.dg_volume_integral_f_6 := 0;
    VolumeIntegral.dg_volume_integral_f_7 := (((expr1 * ((2 / 5 : R) * expr31)) + (-((expr17 * ((1 / 2 : R) *
      expr38))))) + (expr1 * ((2 / 5 : R) * expr47)));
    VolumeIntegral.dg_volume_integral_f_8 := (((expr1 * ((2 / 5 : R) * expr49)) + (-((expr17 * ((1 / 2 : R) *
      expr50))))) + (expr1 * ((2 / 5 : R) * expr51)));
  |}.

Definition yVolumeIntegralExprs (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let f_0 := U_DG.(ModalState.dg_state_f_0) in
  let f_1 := U_DG.(ModalState.dg_state_f_1) in
  let f_2 := U_DG.(ModalState.dg_state_f_2) in
  let f_3 := U_DG.(ModalState.dg_state_f_3) in
  let f_4 := U_DG.(ModalState.dg_state_f_4) in
  let f_5 := U_DG.(ModalState.dg_state_f_5) in
  let f_6 := U_DG.(ModalState.dg_state_f_6) in
  let f_7 := U_DG.(ModalState.dg_state_f_7) in
  let f_8 := U_DG.(ModalState.dg_state_f_8) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let expr1 := (5 / 9) in
  let expr2 := (sqrt (3 / 5)) in
  let expr3 := (expr2 * f_1) in
  let expr4 := ((2 / 5 : R) * f_2) in
  let expr5 := ((f_0 - expr3) + expr4) in
  let expr6 := (-(expr2)) in
  let expr7 := (expr2 * f_4) in
  let expr8 := ((2 / 5 : R) * f_5) in
  let expr9 := ((f_3 - expr7) + expr8) in
  let expr10 := (expr2 * f_7) in
  let expr11 := ((2 / 5 : R) * f_8) in
  let expr12 := ((f_6 - expr10) + expr11) in
  let expr13 := ((2 / 5 : R) * expr12) in
  let expr14 := (expr5 + (expr6 * expr9) + expr13) in
  let expr15 := ((1 / 2 : R) * (expr14 * expr14)) in
  let expr16 := (expr1 * expr15) in
  let expr17 := (8 / 9) in
  let expr18 := (f_0 - ((1 / 2 : R) * f_2)) in
  let expr19 := (f_3 - ((1 / 2 : R) * f_5)) in
  let expr20 := (f_6 - ((1 / 2 : R) * f_8)) in
  let expr21 := ((2 / 5 : R) * expr20) in
  let expr22 := (expr18 + (expr6 * expr19) + expr21) in
  let expr23 := ((1 / 2 : R) * (expr22 * expr22)) in
  let expr24 := ((f_0 + expr3) + expr4) in
  let expr25 := ((f_3 + expr7) + expr8) in
  let expr26 := ((f_6 + expr10) + expr11) in
  let expr27 := ((2 / 5 : R) * expr26) in
  let expr28 := (expr24 + (expr6 * expr25) + expr27) in
  let expr29 := ((1 / 2 : R) * (expr28 * expr28)) in
  let expr30 := (expr1 * expr29) in
  let expr31 := ((expr16 + (expr17 * expr23)) + expr30) in
  let expr32 := (expr5 - ((1 / 2 : R) * expr12)) in
  let expr33 := ((1 / 2 : R) * (expr32 * expr32)) in
  let expr34 := (expr18 - ((1 / 2 : R) * expr20)) in
  let expr35 := (expr17 * ((1 / 2 : R) * (expr34 * expr34))) in
  let expr36 := (expr24 - ((1 / 2 : R) * expr26)) in
  let expr37 := ((1 / 2 : R) * (expr36 * expr36)) in
  let expr38 := (((expr1 * expr33) + expr35) + (expr1 * expr37)) in
  let expr39 := (expr5 + (expr2 * expr9) + expr13) in
  let expr40 := ((1 / 2 : R) * (expr39 * expr39)) in
  let expr41 := (expr1 * expr40) in
  let expr42 := (expr18 + (expr2 * expr19) + expr21) in
  let expr43 := ((1 / 2 : R) * (expr42 * expr42)) in
  let expr44 := (expr24 + (expr2 * expr25) + expr27) in
  let expr45 := ((1 / 2 : R) * (expr44 * expr44)) in
  let expr46 := (expr1 * expr45) in
  let expr47 := ((expr41 + (expr17 * expr43)) + expr46) in
  let expr48 := ((5 / 3) * expr2) in
  let expr49 := (expr48 * (expr29 - expr15)) in
  let expr50 := (expr48 * (expr37 - expr33)) in
  let expr51 := (expr48 * (expr45 - expr40)) in
  let expr52 := (expr1 * expr2) in
  let expr53 := ((expr16 + (expr17 * expr33)) + expr41) in
  let expr54 := (((expr1 * expr23) + expr35) + (expr1 * expr43)) in
  let expr55 := ((expr30 + (expr17 * expr37)) + expr46) in
  let expr56 := (expr48 * (expr40 - expr15)) in
  let expr57 := (expr48 * (expr43 - expr23)) in
  let expr58 := (expr48 * (expr45 - expr29)) in
  {|
    VolumeIntegral.dg_volume_integral_f_0 := 0;
    VolumeIntegral.dg_volume_integral_f_1 := 0;
    VolumeIntegral.dg_volume_integral_f_2 := 0;
    VolumeIntegral.dg_volume_integral_f_3 := (((expr1 * expr53) + (expr17 * expr54)) + (expr1 * expr55));
    VolumeIntegral.dg_volume_integral_f_4 := (expr52 * (expr55 - expr53));
    VolumeIntegral.dg_volume_integral_f_5 := (((expr1 * ((2 / 5 : R) * expr53)) + (-((expr17 * ((1 / 2 : R) *
      expr54))))) + (expr1 * ((2 / 5 : R) * expr55)));
    VolumeIntegral.dg_volume_integral_f_6 := (((expr1 * expr56) + (expr17 * expr57)) + (expr1 * expr58));
    VolumeIntegral.dg_volume_integral_f_7 := (expr52 * (expr58 - expr56));
    VolumeIntegral.dg_volume_integral_f_8 := (((expr1 * ((2 / 5 : R) * expr56)) + (-((expr17 * ((1 / 2 : R) *
      expr57))))) + (expr1 * ((2 / 5 : R) * expr58)));
  |}.

Definition volumeIntegrals (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral2D.t :=
  {|
    VolumeIntegral2D.xVolumeIntegral := xVolumeIntegralExprs C P U_DG;
    VolumeIntegral2D.yVolumeIntegral := yVolumeIntegralExprs C P U_DG;
  |}.

Theorem xVolumeIntegralConsistent (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_f_0)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem yVolumeIntegralConsistent (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
      |} in
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_f_0)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem xVolumeIntegralLinearityPreservation (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_f_1)) = 4 * (xFluxExprs C P U).(Flux.flux_f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem yVolumeIntegralLinearityPreservation (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
        ModalState.dg_state_f_3 := 0;
        ModalState.dg_state_f_4 := 0;
        ModalState.dg_state_f_5 := 0;
        ModalState.dg_state_f_6 := 0;
        ModalState.dg_state_f_7 := 0;
        ModalState.dg_state_f_8 := 0;
      |} in
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_f_3)) = 4 * (yFluxExprs C P U).(Flux.flux_f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

End viscous_burgers_full_2d_p2_modal_dg.

  Module viscous_burgers_full_2d_ssp_rk3.

Import viscous_burgers_full_2d.

Module Stage.
    Record t := mk {
        stage_f : R;
    }.
End Stage.

Module StageFamily.
    Record t := mk {
        stage1 : Stage.t;
  stage2 : Stage.t;
  stage3 : Stage.t;
    }.
End StageFamily.

Module Stages2D.
    Record t := mk {
        xStageFamily : StageFamily.t;
  yStageFamily : StageFamily.t;
  sourceStageFamily : StageFamily.t;
    }.
End Stages2D.

Definition xStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_f := (f0 + (dt * f0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_f := (((3 / 4 : R) * f0) + ((1 / 4 : R) * (f1 + (dt * f1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))));
      |};
  |}.

Definition yStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_f := (f0 + (dt * f0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_f := (((3 / 4 : R) * f0) + ((1 / 4 : R) * (f1 + (dt * f1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))));
      |};
  |}.

Definition sourceStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_f := (f0 + (dt * f0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_f := (((3 / 4 : R) * f0) + ((1 / 4 : R) * (f1 + (dt * f1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_f := (((1 / 3) * f0) + ((2 / 3) * (f2 + (dt * f2_rhs))));
      |};
  |}.

Definition stages (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t) (U0 : State.t) (U1 : State.t) (U2 : State.t)
    (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : Stages2D.t :=
  {|
    Stages2D.xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages2D.yStageFamily := yStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages2D.sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
  |}.

Theorem xStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem sourceStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem xStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.f := 0;
      |} in
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.f := 0;
      |} in
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem sourceStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.f := 0;
      |} in
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End viscous_burgers_full_2d_ssp_rk3.

Module viscous_burgers_full_2d_centered_diffusion.

Import viscous_burgers_full_2d.

Module InterfaceState.
    Record t := mk {
      interface_f : R;
    }.
End InterfaceState.

Module InterfaceState2D.
    Record t := mk {
      xInterfaceState : InterfaceState.t;
  yInterfaceState : InterfaceState.t;
    }.
End InterfaceState2D.

Definition xInterfaceStateExprs (C_Lx : Coordinates.t) (C_Rx : Coordinates.t)
    (U_Lx : State.t) (U_Rx : State.t) (P : Parameters.t) : InterfaceState.t :=
  let x_Lx := C_Lx.(Coordinates.x) in
  let x_Rx := C_Rx.(Coordinates.x) in
  let y_Lx := C_Lx.(Coordinates.y) in
  let y_Rx := C_Rx.(Coordinates.y) in
  let f_Lx := U_Lx.(State.f) in
  let f_Rx := U_Rx.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  {|
    InterfaceState.interface_f := ((1 / 2 : R) * (f_Lx + f_Rx));
  |}.

Definition yInterfaceStateExprs (C_Ly : Coordinates.t) (C_Ry : Coordinates.t)
    (U_Ly : State.t) (U_Ry : State.t) (P : Parameters.t) : InterfaceState.t :=
  let x_Ly := C_Ly.(Coordinates.x) in
  let x_Ry := C_Ry.(Coordinates.x) in
  let y_Ly := C_Ly.(Coordinates.y) in
  let y_Ry := C_Ry.(Coordinates.y) in
  let f_Ly := U_Ly.(State.f) in
  let f_Ry := U_Ry.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  {|
    InterfaceState.interface_f := ((1 / 2 : R) * (f_Ly + f_Ry));
  |}.

Definition interfaceState (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : InterfaceState2D.t :=
  {|     InterfaceState2D.xInterfaceState := xInterfaceStateExprs CL CR UL UR P;
    InterfaceState2D.yInterfaceState := yInterfaceStateExprs CL CR UL UR P; |}.

Theorem xInterfaceStateConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xInterfaceStateExprs C C U U P).(InterfaceState.interface_f)) = U.(State.f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yInterfaceStateConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yInterfaceStateExprs C C U U P).(InterfaceState.interface_f)) = U.(State.f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem xInterfaceStateSymmetric (C_Lx : Coordinates.t) (C_Rx : Coordinates.t)
    (U_Lx : State.t) (U_Rx : State.t) (P : Parameters.t) :
    ((xInterfaceStateExprs C_Lx C_Rx U_Lx U_Rx P).(InterfaceState.interface_f)) = ((xInterfaceStateExprs C_Rx C_Lx U_Rx U_Lx P).(InterfaceState.interface_f)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yInterfaceStateSymmetric (C_Ly : Coordinates.t) (C_Ry : Coordinates.t)
    (U_Ly : State.t) (U_Ry : State.t) (P : Parameters.t) :
    ((yInterfaceStateExprs C_Ly C_Ry U_Ly U_Ry P).(InterfaceState.interface_f)) = ((yInterfaceStateExprs C_Ry C_Ly U_Ry U_Ly P).(InterfaceState.interface_f)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module InterfaceGradient.
    Record t := mk {
      interface_f_x : R;
  interface_f_y : R;
    }.
End InterfaceGradient.

Module InterfaceGradients2D.
    Record t := mk {
      xInterfaceGradient : InterfaceGradient.t;
  yInterfaceGradient : InterfaceGradient.t;
    }.
End InterfaceGradients2D.

Definition xInterfaceGradientExprs (C_Lx : Coordinates.t) (C_Rx : Coordinates.t)
    (U_Lx: State.t) (U_Rx : State.t)
    (C_Lx_Ly : Coordinates.t) (C_Lx_Ry : Coordinates.t)
    (C_Rx_Ly : Coordinates.t) (C_Rx_Ry : Coordinates.t)
    (U_Lx_Ly : State.t) (U_Lx_Ry : State.t)
    (U_Rx_Ly : State.t) (U_Rx_Ry : State.t) (P : Parameters.t) : InterfaceGradient.t :=
  let x_Lx := C_Lx.(Coordinates.x) in
  let x_Rx := C_Rx.(Coordinates.x) in
  let y_Lx_Ly := C_Lx_Ly.(Coordinates.y) in
  let y_Lx_Ry := C_Lx_Ry.(Coordinates.y) in
  let y_Rx_Ly := C_Rx_Ly.(Coordinates.y) in
  let y_Rx_Ry := C_Rx_Ry.(Coordinates.y) in
  let f_Lx := U_Lx.(State.f) in
  let f_Rx := U_Rx.(State.f) in
  let f_Lx_Ly := U_Lx_Ly.(State.f) in
  let f_Lx_Ry := U_Lx_Ry.(State.f) in
  let f_Rx_Ly := U_Rx_Ly.(State.f) in
  let f_Rx_Ry := U_Rx_Ry.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  {|
    InterfaceGradient.interface_f_x := ((f_Rx - f_Lx) / (x_Rx - x_Lx));
    InterfaceGradient.interface_f_y := ((1 / 2 : R) * (((f_Lx_Ry - f_Lx_Ly) / (y_Lx_Ry - y_Lx_Ly)) + ((f_Rx_Ry -
      f_Rx_Ly) / (y_Rx_Ry - y_Rx_Ly))));
  |}.

Definition yInterfaceGradientExprs (C_Ly_Lx : Coordinates.t) (C_Ly_Rx : Coordinates.t)
    (C_Ry_Lx : Coordinates.t) (C_Ry_Rx : Coordinates.t)
    (U_Ly_Lx : State.t) (U_Ly_Rx : State.t)
    (U_Ry_Lx : State.t) (U_Ry_Rx : State.t)
    (C_Ly : Coordinates.t) (C_Ry : Coordinates.t)
    (U_Ly: State.t) (U_Ry : State.t) (P : Parameters.t) : InterfaceGradient.t :=
  let x_Ly_Lx := C_Ly_Lx.(Coordinates.x) in
  let x_Ly_Rx := C_Ly_Rx.(Coordinates.x) in
  let x_Ry_Lx := C_Ry_Lx.(Coordinates.x) in
  let x_Ry_Rx := C_Ry_Rx.(Coordinates.x) in
  let y_Ly := C_Ly.(Coordinates.y) in
  let y_Ry := C_Ry.(Coordinates.y) in
  let f_Ly_Lx := U_Ly_Lx.(State.f) in
  let f_Ly_Rx := U_Ly_Rx.(State.f) in
  let f_Ry_Lx := U_Ry_Lx.(State.f) in
  let f_Ry_Rx := U_Ry_Rx.(State.f) in
  let f_Ly := U_Ly.(State.f) in
  let f_Ry := U_Ry.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  {|
    InterfaceGradient.interface_f_x := ((1 / 2 : R) * (((f_Ly_Rx - f_Ly_Lx) / (x_Ly_Rx - x_Ly_Lx)) + ((f_Ry_Rx -
      f_Ry_Lx) / (x_Ry_Rx - x_Ry_Lx))));
    InterfaceGradient.interface_f_y := ((f_Ry - f_Ly) / (y_Ry - y_Ly));
  |}.

Theorem xInterfaceGradientConsistency (C_Lx : Coordinates.t) (C_Rx : Coordinates.t)
    (Ux: State.t)
    (C_Lx_Ly : Coordinates.t) (C_Lx_Ry : Coordinates.t)
    (C_Rx_Ly : Coordinates.t) (C_Rx_Ry : Coordinates.t) (U_Lx : State.t) (U_Rx : State.t) (P : Parameters.t) :
    ((xInterfaceGradientExprs C_Lx C_Rx Ux Ux C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx U_Lx U_Rx U_Rx
      P).(InterfaceGradient.interface_f_x)) = 0 /\
    ((xInterfaceGradientExprs C_Lx C_Rx Ux Ux C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx U_Lx U_Rx U_Rx
      P).(InterfaceGradient.interface_f_y)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yInterfaceGradientConsistency (C_Ly_Lx : Coordinates.t) (C_Ly_Rx : Coordinates.t)
    (C_Ry_Lx : Coordinates.t) (C_Ry_Rx : Coordinates.t)
    (C_Ly : Coordinates.t) (C_Ry : Coordinates.t)
    (Uy: State.t) (U_Ly : State.t) (U_Ry : State.t) (P : Parameters.t) :
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly U_Ly U_Ry U_Ry C_Ly C_Ry Uy Uy
      P).(InterfaceGradient.interface_f_x)) = 0 /\
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly U_Ly U_Ry U_Ry C_Ly C_Ry Uy Uy
      P).(InterfaceGradient.interface_f_y)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem xInterfaceGradientAntisymmetric (C_Lx : Coordinates.t) (C_Rx : Coordinates.t)
    (U_Lx : State.t) (U_Rx : State.t)
    (C_Lx_Ly : Coordinates.t) (C_Lx_Ry : Coordinates.t)
    (C_Rx_Ly : Coordinates.t) (C_Rx_Ry : Coordinates.t)
    (U_Lx_Ly : State.t) (U_Lx_Ry : State.t)
    (U_Rx_Ly : State.t) (U_Rx_Ry : State.t) (P : Parameters.t) :
    ((xInterfaceGradientExprs C_Lx C_Rx U_Lx U_Rx C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx_Ly U_Lx_Ry U_Rx_Ly U_Rx_Ry
      P).(InterfaceGradient.interface_f_x)) = -((xInterfaceGradientExprs C_Lx C_Rx U_Rx U_Lx C_Lx_Ly C_Lx_Ry C_Rx_Ly
      C_Rx_Ry U_Lx_Ry U_Lx_Ly U_Rx_Ry U_Rx_Ly P).(InterfaceGradient.interface_f_x)) /\
    ((xInterfaceGradientExprs C_Lx C_Rx U_Lx U_Rx C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx_Ly U_Lx_Ry U_Rx_Ly U_Rx_Ry
      P).(InterfaceGradient.interface_f_y)) = -((xInterfaceGradientExprs C_Lx C_Rx U_Rx U_Lx C_Lx_Ly C_Lx_Ry C_Rx_Ly
      C_Rx_Ry U_Lx_Ry U_Lx_Ly U_Rx_Ry U_Rx_Ly P).(InterfaceGradient.interface_f_y)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yInterfaceGradientAntisymmetric (C_Ly_Lx : Coordinates.t) (C_Ly_Rx : Coordinates.t)
    (C_Ry_Lx : Coordinates.t) (C_Ry_Rx : Coordinates.t)
    (U_Ly_Lx : State.t) (U_Ly_Rx : State.t)
    (U_Ry_Lx : State.t) (U_Ry_Rx : State.t)
    (C_Ly : Coordinates.t) (C_Ry : Coordinates.t)
    (U_Ly : State.t) (U_Ry : State.t) (P : Parameters.t) :
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly_Lx U_Ly_Rx U_Ry_Lx U_Ry_Rx C_Ly C_Ry U_Ly U_Ry
      P).(InterfaceGradient.interface_f_x)) = -((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly_Rx U_Ly_Lx
      U_Ry_Rx U_Ry_Lx C_Ly C_Ry U_Ry U_Ly P).(InterfaceGradient.interface_f_x)) /\
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly_Lx U_Ly_Rx U_Ry_Lx U_Ry_Rx C_Ly C_Ry U_Ly U_Ry
      P).(InterfaceGradient.interface_f_y)) = -((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly_Rx U_Ly_Lx
      U_Ry_Rx U_Ry_Lx C_Ly C_Ry U_Ry U_Ly P).(InterfaceGradient.interface_f_y)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End viscous_burgers_full_2d_centered_diffusion.