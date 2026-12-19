(* This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. *)

From Stdlib Require Import Reals.
From Stdlib Require Import Lra.
Open Scope R_scope.

Module viscous_burgers_full_3d.

Module Coordinates.
    Record t := mk {
          x : R;
  y : R;
  z : R;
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
  nu_xz : R;
  nu_yx : R;
  nu_yy : R;
  nu_yz : R;
  nu_zx : R;
  nu_zy : R;
  nu_zz : R;
    }.
End Parameters.

Module Flux.
    Record t := mk {
          flux_f : R;
    }.
End Flux.

Module Fluxes3D.
    Record t := mk {
          xFlux : Flux.t;
  yFlux : Flux.t;
  zFlux : Flux.t;
    }.
End Fluxes3D.

Definition xFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let f := U.(State.f) in
  let expr1 := ((1 / 2 : R) * f * f) in
  {|
    Flux.flux_f := expr1;
  |}.

Definition yFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let f := U.(State.f) in
  let expr1 := ((1 / 2 : R) * f * f) in
  {|
    Flux.flux_f := expr1;
  |}.

Definition zFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let f := U.(State.f) in
  let expr1 := ((1 / 2 : R) * f * f) in
  {|
    Flux.flux_f := expr1;
  |}.

Definition fluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Fluxes3D.t :=
  {|
    Fluxes3D.xFlux := xFluxExprs C P U;
    Fluxes3D.yFlux := yFluxExprs C P U;
    Fluxes3D.zFlux := zFluxExprs C P U;
  |}.

Module WaveSpeed.
    Record t := mk {
          mu1 : R;
    }.
End WaveSpeed.

Module WaveSpeedEstimate3D.
    Record t := mk {
          xWaveSpeed : WaveSpeed.t;
  yWaveSpeed : WaveSpeed.t;
  zWaveSpeed : WaveSpeed.t;
    }.
End WaveSpeedEstimate3D.

Definition xWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let f := U.(State.f) in

  {|
    WaveSpeed.mu1 := f;
  |}.

Definition yWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let f := U.(State.f) in

  {|
    WaveSpeed.mu1 := f;
  |}.

Definition zWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let f := U.(State.f) in

  {|
    WaveSpeed.mu1 := f;
  |}.

Definition wavespeeds (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeedEstimate3D.t :=
  {|
    WaveSpeedEstimate3D.xWaveSpeed := xWaveSpeedExprs C P U;
    WaveSpeedEstimate3D.yWaveSpeed := yWaveSpeedExprs C P U;
    WaveSpeedEstimate3D.zWaveSpeed := zWaveSpeedExprs C P U;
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

Module FluxJacobians3D.
    Record t := mk {
          xFluxJacobian : FluxJacobian.t;
  yFluxJacobian : FluxJacobian.t;
  zFluxJacobian : FluxJacobian.t;
    }.
End FluxJacobians3D.

Definition xFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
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
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let f := U.(State.f) in

  {|
    FluxJacobian.flux_f :=
      {|
        StateGradient.d_f := ((0 * f * f) + ((1 / 2 : R) * 1 * f) + ((1 / 2 : R) * f * 1));
      |};
  |}.

Definition zFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let f := U.(State.f) in

  {|
    FluxJacobian.flux_f :=
      {|
        StateGradient.d_f := ((0 * f * f) + ((1 / 2 : R) * 1 * f) + ((1 / 2 : R) * f * 1));
      |};
  |}.

Definition fluxJacobians (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobians3D.t :=
  {|
    FluxJacobians3D.xFluxJacobian := xFluxJacobianExprs C P U;
    FluxJacobians3D.yFluxJacobian := yFluxJacobianExprs C P U;
    FluxJacobians3D.zFluxJacobian := zFluxJacobianExprs C P U;
  |}.

Module FluxJacobianEigen.
    Record t := mk {
          lambda1 : R;
    }.
End FluxJacobianEigen.

Module FluxJacobianEigendecomposition3D.
    Record t := mk {
          xFluxJacobianEigen : FluxJacobianEigen.t;
  yFluxJacobianEigen : FluxJacobianEigen.t;
  zFluxJacobianEigen : FluxJacobianEigen.t;
    }.
End FluxJacobianEigendecomposition3D.

Definition xFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let f := U.(State.f) in

  {|
    FluxJacobianEigen.lambda1 := f;
  |}.

Definition yFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let f := U.(State.f) in

  {|
    FluxJacobianEigen.lambda1 := f;
  |}.

Definition zFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let f := U.(State.f) in

  {|
    FluxJacobianEigen.lambda1 := f;
  |}.

Definition fluxJacobianEigenvalues (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigendecomposition3D.t :=
  {|
    FluxJacobianEigendecomposition3D.xFluxJacobianEigen := xFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition3D.yFluxJacobianEigen := yFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition3D.zFluxJacobianEigen := zFluxJacobianEigenExprs C P U;
  |}.

Theorem xHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)).
Proof. repeat split; [ exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity ].
Qed.

Theorem yHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)).
Proof. repeat split; [ exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity ].
Qed.

Theorem zHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)).
Proof. repeat split; [ exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity ].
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

Theorem zWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu1))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module SpatialGradient.
    Record t := mk {
          f_x : R;
  f_y : R;
  f_z : R;
    }.
End SpatialGradient.

Module DiffusiveFlux.
    Record t := mk {
          diffusive_flux_f : R;
    }.
End DiffusiveFlux.

Module DiffusiveFluxes3D.
    Record t := mk {
          xDiffusiveFlux : DiffusiveFlux.t;
  yDiffusiveFlux : DiffusiveFlux.t;
  zDiffusiveFlux : DiffusiveFlux.t;
    }.
End DiffusiveFluxes3D.

Definition xDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let f := U.(State.f) in
  let f_x := DU.(SpatialGradient.f_x) in
  let f_y := DU.(SpatialGradient.f_y) in
  let f_z := DU.(SpatialGradient.f_z) in

  {|
    DiffusiveFlux.diffusive_flux_f := ((nu_xx * f_x) + (nu_xy * f_y) + (nu_xz * f_z));
  |}.

Definition yDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let f := U.(State.f) in
  let f_x := DU.(SpatialGradient.f_x) in
  let f_y := DU.(SpatialGradient.f_y) in
  let f_z := DU.(SpatialGradient.f_z) in

  {|
    DiffusiveFlux.diffusive_flux_f := ((nu_yx * f_x) + (nu_yy * f_y) + (nu_yz * f_z));
  |}.

Definition zDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let f := U.(State.f) in
  let f_x := DU.(SpatialGradient.f_x) in
  let f_y := DU.(SpatialGradient.f_y) in
  let f_z := DU.(SpatialGradient.f_z) in

  {|
    DiffusiveFlux.diffusive_flux_f := ((nu_zx * f_x) + (nu_zy * f_y) + (nu_zz * f_z));
  |}.

Definition diffusiveFluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFluxes3D.t :=
  {|
    DiffusiveFluxes3D.xDiffusiveFlux := xDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes3D.yDiffusiveFlux := yDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes3D.zDiffusiveFlux := zDiffusiveFluxExprs C P U DU;
  |}.

Theorem xDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.f_x := 0;
        SpatialGradient.f_y := 0;
        SpatialGradient.f_z := 0;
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
        SpatialGradient.f_z := 0;
      |} in
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_f)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem zDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.f_x := 0;
        SpatialGradient.f_y := 0;
        SpatialGradient.f_z := 0;
      |} in
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_f)) = 0.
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
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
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
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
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
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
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
  let z := C.(Coordinates.z) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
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

End viscous_burgers_full_3d.

Module viscous_burgers_full_3d_lax_friedrichs.

Import viscous_burgers_full_3d.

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

Module Waves3D.
    Record t := mk {
          xWaveFamily : WaveFamily.t;
  yWaveFamily : WaveFamily.t;
  zWaveFamily : WaveFamily.t;
    }.
End Waves3D.

Definition xWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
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
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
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

Definition zWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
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
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Waves3D.t :=
  {|
    Waves3D.xWaveFamily := xWaveFamilyExprs CL CR UL UR P;
    Waves3D.yWaveFamily := yWaveFamilyExprs CL CR UL UR P;
    Waves3D.zWaveFamily := zWaveFamilyExprs CL CR UL UR P;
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

Theorem zWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_f)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_f)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module StateJump.
    Record t := mk {
          jump_f : R;
    }.
End StateJump.

Module StateJumps3D.
    Record t := mk {
          xStateJump : StateJump.t;
  yStateJump : StateJump.t;
  zStateJump : StateJump.t;
    }.
End StateJumps3D.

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

Definition zStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  {|
    StateJump.jump_f := f_R - f_L;
  |}.

Definition stateJumps (UL : State.t) (UR : State.t) : StateJumps3D.t :=
  {|
    StateJumps3D.xStateJump := xStateJumpExprs UL UR;
    StateJumps3D.yStateJump := yStateJumpExprs UL UR;
    StateJumps3D.zStateJump := zStateJumpExprs UL UR;
  |}.

Module WaveSum.
    Record t := mk {
          wave_sum_f : R;
    }.
End WaveSum.

Module WaveSums3D.
    Record t := mk {
          xWaveSum : WaveSum.t;
  yWaveSum : WaveSum.t;
  zWaveSum : WaveSum.t;
    }.
End WaveSums3D.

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

Definition zWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_f := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f)
  |}.

Definition waveSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSums3D.t :=
  {|
    WaveSums3D.xWaveSum := xWaveSumExprs CL CR UL UR P;
    WaveSums3D.yWaveSum := yWaveSumExprs CL CR UL UR P;
    WaveSums3D.zWaveSum := zWaveSumExprs CL CR UL UR P;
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

Theorem zWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((zStateJumpExprs UL UR).(StateJump.jump_f) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_f)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module SpeedFamily.
    Record t := mk {
          speed1 : R;
  speed2 : R;
    }.
End SpeedFamily.

Module Speeds3D.
    Record t := mk {
          xSpeedFamily : SpeedFamily.t;
  ySpeedFamily : SpeedFamily.t;
  zSpeedFamily : SpeedFamily.t;
    }.
End Speeds3D.

Definition xSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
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
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let expr1 := (Rmax (Rabs f_L) (Rabs f_R)) in
  let expr2 := (-(expr1)) in
  {|
    SpeedFamily.speed1 := expr2;
    SpeedFamily.speed2 := expr1;
  |}.

Definition zSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  let expr1 := (Rmax (Rabs f_L) (Rabs f_R)) in
  let expr2 := (-(expr1)) in
  {|
    SpeedFamily.speed1 := expr2;
    SpeedFamily.speed2 := expr1;
  |}.

Definition speeds (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Speeds3D.t :=
  {|
    Speeds3D.xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P;
    Speeds3D.ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P;
    Speeds3D.zSpeedFamily := zSpeedFamilyExprs CL CR UL UR P;
  |}.

Module Fluctuation.
    Record t := mk {
          fluctuation_f : R;
    }.
End Fluctuation.

Module Fluctuations3D.
    Record t := mk {
          xFluctuation : Fluctuation.t;
  yFluctuation : Fluctuation.t;
  zFluctuation : Fluctuation.t;
    }.
End Fluctuations3D.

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

Definition zLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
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

Definition zRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition leftFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations3D.t :=
  {|
    Fluctuations3D.xFluctuation := xLeftFluctuationExprs CL CR UL UR P;
    Fluctuations3D.yFluctuation := yLeftFluctuationExprs CL CR UL UR P;
    Fluctuations3D.zFluctuation := zLeftFluctuationExprs CL CR UL UR P;
  |}.

Definition rightFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations3D.t :=
  {|
    Fluctuations3D.xFluctuation := xRightFluctuationExprs CL CR UL UR P;
    Fluctuations3D.yFluctuation := yRightFluctuationExprs CL CR UL UR P;
    Fluctuations3D.zFluctuation := zRightFluctuationExprs CL CR UL UR P;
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

Theorem zLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0.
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

Theorem zRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module FluxJump.
    Record t := mk {
          flux_jump_f : R;
    }.
End FluxJump.

Module FluxJumps3D.
    Record t := mk {
          xFluxJump : FluxJump.t;
  yFluxJump : FluxJump.t;
  zFluxJump : FluxJump.t;
    }.
End FluxJumps3D.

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

Definition zFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_f := (zFluxExprs CR P UR).(Flux.flux_f) - (zFluxExprs CL P UL).(Flux.flux_f)
  |}.

Definition fluxJumps (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t): FluxJumps3D.t :=
  {|
    FluxJumps3D.xFluxJump := xFluxJumpExprs CL CR UL UR P;
    FluxJumps3D.yFluxJump := yFluxJumpExprs CL CR UL UR P;
    FluxJumps3D.zFluxJump := zFluxJumpExprs CL CR UL UR P;
  |}.

Module FluctuationSum.
    Record t := mk {
          fluctuation_sum_f : R;
    }.
End FluctuationSum.

Module FluctuationSums3D.
    Record t := mk {
          xFluctuationSum : FluctuationSum.t;
  yFluctuationSum : FluctuationSum.t;
  zFluctuationSum : FluctuationSum.t;
    }.
End FluctuationSums3D.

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

Definition zFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_f := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f)
  |}.

Definition fluctuationSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSums3D.t :=
  {|
    FluctuationSums3D.xFluctuationSum := xFluctuationSumExprs CL CR UL UR P;
    FluctuationSums3D.yFluctuationSum := yFluctuationSumExprs CL CR UL UR P;
    FluctuationSums3D.zFluctuationSum := zFluctuationSumExprs CL CR UL UR P;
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
      let z_L := CL.(Coordinates.z) in
      let z_R := CR.(Coordinates.z) in
      let f_L := UL.(State.f) in
      let f_R := UR.(State.f) in
      let nu_xx := P.(Parameters.nu_xx) in
      let nu_xy := P.(Parameters.nu_xy) in
      let nu_xz := P.(Parameters.nu_xz) in
      let nu_yx := P.(Parameters.nu_yx) in
      let nu_yy := P.(Parameters.nu_yy) in
      let nu_yz := P.(Parameters.nu_yz) in
      let nu_zx := P.(Parameters.nu_zx) in
      let nu_zy := P.(Parameters.nu_zy) in
      let nu_zz := P.(Parameters.nu_zz) in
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
      let z_L := CL.(Coordinates.z) in
      let z_R := CR.(Coordinates.z) in
      let f_L := UL.(State.f) in
      let f_R := UR.(State.f) in
      let nu_xx := P.(Parameters.nu_xx) in
      let nu_xy := P.(Parameters.nu_xy) in
      let nu_xz := P.(Parameters.nu_xz) in
      let nu_yx := P.(Parameters.nu_yx) in
      let nu_yy := P.(Parameters.nu_yy) in
      let nu_yz := P.(Parameters.nu_yz) in
      let nu_zx := P.(Parameters.nu_zx) in
      let nu_zy := P.(Parameters.nu_zy) in
      let nu_zz := P.(Parameters.nu_zz) in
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

Theorem zFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let y_L := CL.(Coordinates.y) in
      let y_R := CR.(Coordinates.y) in
      let z_L := CL.(Coordinates.z) in
      let z_R := CR.(Coordinates.z) in
      let f_L := UL.(State.f) in
      let f_R := UR.(State.f) in
      let nu_xx := P.(Parameters.nu_xx) in
      let nu_xy := P.(Parameters.nu_xy) in
      let nu_xz := P.(Parameters.nu_xz) in
      let nu_yx := P.(Parameters.nu_yx) in
      let nu_yy := P.(Parameters.nu_yy) in
      let nu_yz := P.(Parameters.nu_yz) in
      let nu_zx := P.(Parameters.nu_zx) in
      let nu_zy := P.(Parameters.nu_zy) in
      let nu_zz := P.(Parameters.nu_zz) in
      let expr1 := (Rmax (Rabs f_L) (Rabs f_R)) in
      let expr2 := (-(expr1)) in
      (expr1 - expr2 <> 0))) :    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_f) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_f)).
Proof.
  set (sL := (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_f (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_f Fluctuation.fluctuation_f];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

End viscous_burgers_full_3d_lax_friedrichs.

Module viscous_burgers_full_3d_minmod.

Import viscous_burgers_full_3d.

Module Reconstruction.
    Record t := mk {
          reconstruction_f : R;
    }.
End Reconstruction.

Module Reconstruction3D.
    Record t := mk {
          xReconstruction : Reconstruction.t;
  yReconstruction : Reconstruction.t;
  zReconstruction : Reconstruction.t;
    }.
End Reconstruction3D.

Definition xLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in 
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in 
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let f_L := UL.(State.f) in 
  let f := U.(State.f) in
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  {|
    Reconstruction.reconstruction_f := (f - ((1 / 2 : R) * ((Rmax 0 (Rmin (f - f_L) (f_R - f))) + (Rmin 0 (Rmax (f -
      f_L) (f_R - f))))))
  |}.

Definition yLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in 
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in 
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let f_L := UL.(State.f) in 
  let f := U.(State.f) in
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  {|
    Reconstruction.reconstruction_f := (f - ((1 / 2 : R) * ((Rmax 0 (Rmin (f - f_L) (f_R - f))) + (Rmin 0 (Rmax (f -
      f_L) (f_R - f))))))
  |}.

Definition zLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in 
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in 
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let f_L := UL.(State.f) in 
  let f := U.(State.f) in
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  {|
    Reconstruction.reconstruction_f := (f - ((1 / 2 : R) * ((Rmax 0 (Rmin (f - f_L) (f_R - f))) + (Rmin 0 (Rmax (f -
      f_L) (f_R - f))))))
  |}.

Definition xRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let f_L := UL.(State.f) in
  let f := U.(State.f) in 
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in 
  let nu_xy := P.(Parameters.nu_xy) in 
  let nu_xz := P.(Parameters.nu_xz) in 
  let nu_yx := P.(Parameters.nu_yx) in 
  let nu_yy := P.(Parameters.nu_yy) in 
  let nu_yz := P.(Parameters.nu_yz) in 
  let nu_zx := P.(Parameters.nu_zx) in 
  let nu_zy := P.(Parameters.nu_zy) in 
  let nu_zz := P.(Parameters.nu_zz) in 
  {|
    Reconstruction.reconstruction_f := (f + ((1 / 2 : R) * ((Rmax 0 (Rmin (f - f_L) (f_R - f))) + (Rmin 0 (Rmax (f -
      f_L) (f_R - f))))))
  |}.

Definition yRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let f_L := UL.(State.f) in
  let f := U.(State.f) in 
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in 
  let nu_xy := P.(Parameters.nu_xy) in 
  let nu_xz := P.(Parameters.nu_xz) in 
  let nu_yx := P.(Parameters.nu_yx) in 
  let nu_yy := P.(Parameters.nu_yy) in 
  let nu_yz := P.(Parameters.nu_yz) in 
  let nu_zx := P.(Parameters.nu_zx) in 
  let nu_zy := P.(Parameters.nu_zy) in 
  let nu_zz := P.(Parameters.nu_zz) in 
  {|
    Reconstruction.reconstruction_f := (f + ((1 / 2 : R) * ((Rmax 0 (Rmin (f - f_L) (f_R - f))) + (Rmin 0 (Rmax (f -
      f_L) (f_R - f))))))
  |}.

Definition zRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let f_L := UL.(State.f) in
  let f := U.(State.f) in 
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in 
  let nu_xy := P.(Parameters.nu_xy) in 
  let nu_xz := P.(Parameters.nu_xz) in 
  let nu_yx := P.(Parameters.nu_yx) in 
  let nu_yy := P.(Parameters.nu_yy) in 
  let nu_yz := P.(Parameters.nu_yz) in 
  let nu_zx := P.(Parameters.nu_zx) in 
  let nu_zy := P.(Parameters.nu_zy) in 
  let nu_zz := P.(Parameters.nu_zz) in 
  {|
    Reconstruction.reconstruction_f := (f + ((1 / 2 : R) * ((Rmax 0 (Rmin (f - f_L) (f_R - f))) + (Rmin 0 (Rmax (f -
      f_L) (f_R - f))))))
  |}.

Definition leftReconstruction (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction3D.t :=
  {|
    Reconstruction3D.xReconstruction := xLeftReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.yReconstruction := yLeftReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.zReconstruction := zLeftReconstructionExprs CL C CR UL U UR P;
  |}.

Definition rightReconstruction (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction3D.t :=
  {|
    Reconstruction3D.xReconstruction := xRightReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.yReconstruction := yRightReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.zReconstruction := zRightReconstructionExprs CL C CR UL U UR P;
  |}.

Theorem xLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_f)) = U.(State.f).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_f)) = U.(State.f).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_f)) = U.(State.f).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_f)) = U.(State.f).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_f)) = U.(State.f).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_f)) = U.(State.f).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.f := U.(State.f) - D;
      |} in
    let UR : State.t :=
      {|
        State.f := U.(State.f) + D;
      |} in
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = U.(State.f) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.f := U.(State.f) - D;
      |} in
    let UR : State.t :=
      {|
        State.f := U.(State.f) + D;
      |} in
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = U.(State.f) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.f := U.(State.f) - D;
      |} in
    let UR : State.t :=
      {|
        State.f := U.(State.f) + D;
      |} in
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = U.(State.f) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.f := U.(State.f) - D;
      |} in
    let UR : State.t :=
      {|
        State.f := U.(State.f) + D;
      |} in
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = U.(State.f) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.f := U.(State.f) - D;
      |} in
    let UR : State.t :=
      {|
        State.f := U.(State.f) + D;
      |} in
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = U.(State.f) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.f := U.(State.f) - D;
      |} in
    let UR : State.t :=
      {|
        State.f := U.(State.f) + D;
      |} in
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = U.(State.f) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_f)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_f)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_f)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_f)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

End viscous_burgers_full_3d_minmod.

Module viscous_burgers_full_3d_ssp_rk3.

Import viscous_burgers_full_3d.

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

Module Stages3D.
    Record t := mk {
        xStageFamily : StageFamily.t;
  yStageFamily : StageFamily.t;
  zStageFamily : StageFamily.t;
  sourceStageFamily : StageFamily.t;
    }.
End Stages3D.

Definition xStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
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
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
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

Definition zStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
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
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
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
    (P : Parameters.t) (dt : R) : Stages3D.t :=
  {|
    Stages3D.xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages3D.yStageFamily := yStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages3D.zStageFamily := zStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages3D.sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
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

Theorem zStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f).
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

Theorem zStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.f := 0;
      |} in
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_f)) = U.(State.f) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_f)) = U.(State.f) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_f)) = U.(State.f).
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

End viscous_burgers_full_3d_ssp_rk3.

Module viscous_burgers_full_3d_centered_diffusion.

Import viscous_burgers_full_3d.

Module InterfaceState.
    Record t := mk {
      interface_f : R;
    }.
End InterfaceState.

Module InterfaceState3D.
    Record t := mk {
      xInterfaceState : InterfaceState.t;
  yInterfaceState : InterfaceState.t;
  zInterfaceState : InterfaceState.t;
    }.
End InterfaceState3D.

Definition xInterfaceStateExprs (C_Lx : Coordinates.t) (C_Rx : Coordinates.t)
    (U_Lx : State.t) (U_Rx : State.t) (P : Parameters.t) : InterfaceState.t :=
  let x_Lx := C_Lx.(Coordinates.x) in
  let x_Rx := C_Rx.(Coordinates.x) in
  let y_Lx := C_Lx.(Coordinates.y) in
  let y_Rx := C_Rx.(Coordinates.y) in
  let z_Lx := C_Lx.(Coordinates.z) in
  let z_Rx := C_Rx.(Coordinates.z) in
  let f_Lx := U_Lx.(State.f) in
  let f_Rx := U_Rx.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  {|
    InterfaceState.interface_f := ((1 / 2 : R) * (f_Lx + f_Rx));
  |}.

Definition yInterfaceStateExprs (C_Ly : Coordinates.t) (C_Ry : Coordinates.t)
    (U_Ly : State.t) (U_Ry : State.t) (P : Parameters.t) : InterfaceState.t :=
  let x_Ly := C_Ly.(Coordinates.x) in
  let x_Ry := C_Ry.(Coordinates.x) in
  let y_Ly := C_Ly.(Coordinates.y) in
  let y_Ry := C_Ry.(Coordinates.y) in
  let z_Ly := C_Ly.(Coordinates.z) in
  let z_Ry := C_Ry.(Coordinates.z) in
  let f_Ly := U_Ly.(State.f) in
  let f_Ry := U_Ry.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  {|
    InterfaceState.interface_f := ((1 / 2 : R) * (f_Ly + f_Ry));
  |}.

Definition zInterfaceStateExprs (C_Lz : Coordinates.t) (C_Rz : Coordinates.t)
    (U_Lz : State.t) (U_Rz : State.t) (P : Parameters.t) : InterfaceState.t :=
  let x_Lz := C_Lz.(Coordinates.x) in
  let x_Rz := C_Rz.(Coordinates.x) in
  let y_Lz := C_Lz.(Coordinates.y) in
  let y_Rz := C_Rz.(Coordinates.y) in
  let z_Lz := C_Lz.(Coordinates.z) in
  let z_Rz := C_Rz.(Coordinates.z) in
  let f_Lz := U_Lz.(State.f) in
  let f_Rz := U_Rz.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  {|
    InterfaceState.interface_f := ((1 / 2 : R) * (f_Lz + f_Rz));
  |}.

Definition interfaceState (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : InterfaceState3D.t :=
  {|     InterfaceState3D.xInterfaceState := xInterfaceStateExprs CL CR UL UR P;
    InterfaceState3D.yInterfaceState := yInterfaceStateExprs CL CR UL UR P;
    InterfaceState3D.zInterfaceState := zInterfaceStateExprs CL CR UL UR P; |}.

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

Theorem zInterfaceStateConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zInterfaceStateExprs C C U U P).(InterfaceState.interface_f)) = U.(State.f).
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

Theorem zInterfaceStateSymmetric (C_Lz : Coordinates.t) (C_Rz : Coordinates.t)
    (U_Lz : State.t) (U_Rz : State.t) (P : Parameters.t) :
    ((zInterfaceStateExprs C_Lz C_Rz U_Lz U_Rz P).(InterfaceState.interface_f)) = ((zInterfaceStateExprs C_Rz C_Lz U_Rz U_Lz P).(InterfaceState.interface_f)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module InterfaceGradient.
    Record t := mk {
      interface_f_x : R;
  interface_f_y : R;
  interface_f_z : R;
    }.
End InterfaceGradient.

Module InterfaceGradients3D.
    Record t := mk {
      xInterfaceGradient : InterfaceGradient.t;
  yInterfaceGradient : InterfaceGradient.t;
  zInterfaceGradient : InterfaceGradient.t;
    }.
End InterfaceGradients3D.

Definition xInterfaceGradientExprs (C_Lx : Coordinates.t) (C_Rx : Coordinates.t)
    (U_Lx: State.t) (U_Rx : State.t)
    (C_Lx_Ly : Coordinates.t) (C_Lx_Ry : Coordinates.t)
    (C_Rx_Ly : Coordinates.t) (C_Rx_Ry : Coordinates.t)
    (U_Lx_Ly : State.t) (U_Lx_Ry : State.t)
    (U_Rx_Ly : State.t) (U_Rx_Ry : State.t)
    (C_Lx_Lz : Coordinates.t) (C_Lx_Rz : Coordinates.t)
    (C_Rx_Lz : Coordinates.t) (C_Rx_Rz : Coordinates.t)
    (U_Lx_Lz : State.t) (U_Lx_Rz : State.t)
    (U_Rx_Lz : State.t) (U_Rx_Rz : State.t) (P : Parameters.t) : InterfaceGradient.t :=
  let x_Lx := C_Lx.(Coordinates.x) in
  let x_Rx := C_Rx.(Coordinates.x) in
  let y_Lx_Ly := C_Lx_Ly.(Coordinates.y) in
  let y_Lx_Ry := C_Lx_Ry.(Coordinates.y) in
  let y_Rx_Ly := C_Rx_Ly.(Coordinates.y) in
  let y_Rx_Ry := C_Rx_Ry.(Coordinates.y) in
  let z_Lx_Lz := C_Lx_Lz.(Coordinates.z) in
  let z_Lx_Rz := C_Lx_Rz.(Coordinates.z) in
  let z_Rx_Lz := C_Rx_Lz.(Coordinates.z) in
  let z_Rx_Rz := C_Rx_Rz.(Coordinates.z) in
  let f_Lx := U_Lx.(State.f) in
  let f_Rx := U_Rx.(State.f) in
  let f_Lx_Ly := U_Lx_Ly.(State.f) in
  let f_Lx_Ry := U_Lx_Ry.(State.f) in
  let f_Rx_Ly := U_Rx_Ly.(State.f) in
  let f_Rx_Ry := U_Rx_Ry.(State.f) in
  let f_Lx_Lz := U_Lx_Lz.(State.f) in
  let f_Lx_Rz := U_Lx_Rz.(State.f) in
  let f_Rx_Lz := U_Rx_Lz.(State.f) in
  let f_Rx_Rz := U_Rx_Rz.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  {|
    InterfaceGradient.interface_f_x := ((f_Rx - f_Lx) / (x_Rx - x_Lx));
    InterfaceGradient.interface_f_y := ((1 / 2 : R) * (((f_Lx_Ry - f_Lx_Ly) / (y_Lx_Ry - y_Lx_Ly)) + ((f_Rx_Ry -
      f_Rx_Ly) / (y_Rx_Ry - y_Rx_Ly))));
    InterfaceGradient.interface_f_z := ((1 / 2 : R) * (((f_Lx_Rz - f_Lx_Lz) / (z_Lx_Rz - z_Lx_Lz)) + ((f_Rx_Rz -
      f_Rx_Lz) / (z_Rx_Rz - z_Rx_Lz))));
  |}.

Definition yInterfaceGradientExprs (C_Ly_Lx : Coordinates.t) (C_Ly_Rx : Coordinates.t)
    (C_Ry_Lx : Coordinates.t) (C_Ry_Rx : Coordinates.t)
    (U_Ly_Lx : State.t) (U_Ly_Rx : State.t)
    (U_Ry_Lx : State.t) (U_Ry_Rx : State.t)
    (C_Ly : Coordinates.t) (C_Ry : Coordinates.t)
    (U_Ly: State.t) (U_Ry : State.t)
    (C_Ly_Lz : Coordinates.t) (C_Ly_Rz : Coordinates.t)
    (C_Ry_Lz : Coordinates.t) (C_Ry_Rz : Coordinates.t)
    (U_Ly_Lz : State.t) (U_Ly_Rz : State.t)
    (U_Ry_Lz : State.t) (U_Ry_Rz : State.t) (P : Parameters.t) : InterfaceGradient.t :=
  let x_Ly_Lx := C_Ly_Lx.(Coordinates.x) in
  let x_Ly_Rx := C_Ly_Rx.(Coordinates.x) in
  let x_Ry_Lx := C_Ry_Lx.(Coordinates.x) in
  let x_Ry_Rx := C_Ry_Rx.(Coordinates.x) in
  let y_Ly := C_Ly.(Coordinates.y) in
  let y_Ry := C_Ry.(Coordinates.y) in
  let z_Ly_Lz := C_Ly_Lz.(Coordinates.z) in
  let z_Ly_Rz := C_Ly_Rz.(Coordinates.z) in
  let z_Ry_Lz := C_Ry_Lz.(Coordinates.z) in
  let z_Ry_Rz := C_Ry_Rz.(Coordinates.z) in
  let f_Ly_Lx := U_Ly_Lx.(State.f) in
  let f_Ly_Rx := U_Ly_Rx.(State.f) in
  let f_Ry_Lx := U_Ry_Lx.(State.f) in
  let f_Ry_Rx := U_Ry_Rx.(State.f) in
  let f_Ly := U_Ly.(State.f) in
  let f_Ry := U_Ry.(State.f) in
  let f_Ly_Lz := U_Ly_Lz.(State.f) in
  let f_Ly_Rz := U_Ly_Rz.(State.f) in
  let f_Ry_Lz := U_Ry_Lz.(State.f) in
  let f_Ry_Rz := U_Ry_Rz.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  {|
    InterfaceGradient.interface_f_x := ((1 / 2 : R) * (((f_Ly_Rx - f_Ly_Lx) / (x_Ly_Rx - x_Ly_Lx)) + ((f_Ry_Rx -
      f_Ry_Lx) / (x_Ry_Rx - x_Ry_Lx))));
    InterfaceGradient.interface_f_y := ((f_Ry - f_Ly) / (y_Ry - y_Ly));
    InterfaceGradient.interface_f_z := ((1 / 2 : R) * (((f_Ly_Rz - f_Ly_Lz) / (z_Ly_Rz - z_Ly_Lz)) + ((f_Ry_Rz -
      f_Ry_Lz) / (z_Ry_Rz - z_Ry_Lz))));
  |}.

Definition zInterfaceGradientExprs (C_Lz_Lx : Coordinates.t) (C_Lz_Rx : Coordinates.t)
    (C_Rz_Lx : Coordinates.t) (C_Rz_Rx : Coordinates.t)
    (U_Lz_Lx : State.t) (U_Lz_Rx : State.t)
    (U_Rz_Lx : State.t) (U_Rz_Rx : State.t)
    (C_Lz_Ly : Coordinates.t) (C_Lz_Ry : Coordinates.t)
    (C_Rz_Ly : Coordinates.t) (C_Rz_Ry : Coordinates.t)
    (U_Lz_Ly : State.t) (U_Lz_Ry : State.t)
    (U_Rz_Ly : State.t) (U_Rz_Ry : State.t)
    (C_Lz : Coordinates.t) (C_Rz : Coordinates.t)
    (U_Lz: State.t) (U_Rz : State.t) (P : Parameters.t) : InterfaceGradient.t :=
  let x_Lz_Lx := C_Lz_Lx.(Coordinates.x) in
  let x_Lz_Rx := C_Lz_Rx.(Coordinates.x) in
  let x_Rz_Lx := C_Rz_Lx.(Coordinates.x) in
  let x_Rz_Rx := C_Rz_Rx.(Coordinates.x) in
  let y_Lz_Ly := C_Lz_Ly.(Coordinates.y) in
  let y_Lz_Ry := C_Lz_Ry.(Coordinates.y) in
  let y_Rz_Ly := C_Rz_Ly.(Coordinates.y) in
  let y_Rz_Ry := C_Rz_Ry.(Coordinates.y) in
  let z_Lz := C_Lz.(Coordinates.z) in
  let z_Rz := C_Rz.(Coordinates.z) in
  let f_Lz_Lx := U_Lz_Lx.(State.f) in
  let f_Lz_Rx := U_Lz_Rx.(State.f) in
  let f_Rz_Lx := U_Rz_Lx.(State.f) in
  let f_Rz_Rx := U_Rz_Rx.(State.f) in
  let f_Lz_Ly := U_Lz_Ly.(State.f) in
  let f_Lz_Ry := U_Lz_Ry.(State.f) in
  let f_Rz_Ly := U_Rz_Ly.(State.f) in
  let f_Rz_Ry := U_Rz_Ry.(State.f) in
  let f_Lz := U_Lz.(State.f) in
  let f_Rz := U_Rz.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let nu_xy := P.(Parameters.nu_xy) in
  let nu_xz := P.(Parameters.nu_xz) in
  let nu_yx := P.(Parameters.nu_yx) in
  let nu_yy := P.(Parameters.nu_yy) in
  let nu_yz := P.(Parameters.nu_yz) in
  let nu_zx := P.(Parameters.nu_zx) in
  let nu_zy := P.(Parameters.nu_zy) in
  let nu_zz := P.(Parameters.nu_zz) in
  {|
    InterfaceGradient.interface_f_x := ((1 / 2 : R) * (((f_Lz_Rx - f_Lz_Lx) / (x_Lz_Rx - x_Lz_Lx)) + ((f_Rz_Rx -
      f_Rz_Lx) / (x_Rz_Rx - x_Rz_Lx))));
    InterfaceGradient.interface_f_y := ((1 / 2 : R) * (((f_Lz_Ry - f_Lz_Ly) / (y_Lz_Ry - y_Lz_Ly)) + ((f_Rz_Ry -
      f_Rz_Ly) / (y_Rz_Ry - y_Rz_Ly))));
    InterfaceGradient.interface_f_z := ((f_Rz - f_Lz) / (z_Rz - z_Lz));
  |}.

Theorem xInterfaceGradientConsistency (C_Lx : Coordinates.t) (C_Rx : Coordinates.t)
    (Ux: State.t)
    (C_Lx_Ly : Coordinates.t) (C_Lx_Ry : Coordinates.t)
    (C_Rx_Ly : Coordinates.t) (C_Rx_Ry : Coordinates.t)
    (C_Lx_Lz : Coordinates.t) (C_Lx_Rz : Coordinates.t)
    (C_Rx_Lz : Coordinates.t) (C_Rx_Rz : Coordinates.t) (U_Lx : State.t) (U_Rx : State.t) (P : Parameters.t) :
    ((xInterfaceGradientExprs C_Lx C_Rx Ux Ux C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx U_Lx U_Rx U_Rx C_Lx_Lz C_Lx_Rz
      C_Rx_Lz C_Rx_Rz U_Lx U_Lx U_Rx U_Rx P).(InterfaceGradient.interface_f_x)) = 0 /\
    ((xInterfaceGradientExprs C_Lx C_Rx Ux Ux C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx U_Lx U_Rx U_Rx C_Lx_Lz C_Lx_Rz
      C_Rx_Lz C_Rx_Rz U_Lx U_Lx U_Rx U_Rx P).(InterfaceGradient.interface_f_y)) = 0 /\
    ((xInterfaceGradientExprs C_Lx C_Rx Ux Ux C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx U_Lx U_Rx U_Rx C_Lx_Lz C_Lx_Rz
      C_Rx_Lz C_Rx_Rz U_Lx U_Lx U_Rx U_Rx P).(InterfaceGradient.interface_f_z)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yInterfaceGradientConsistency (C_Ly_Lx : Coordinates.t) (C_Ly_Rx : Coordinates.t)
    (C_Ry_Lx : Coordinates.t) (C_Ry_Rx : Coordinates.t)
    (C_Ly : Coordinates.t) (C_Ry : Coordinates.t)
    (Uy: State.t)
    (C_Ly_Lz : Coordinates.t) (C_Ly_Rz : Coordinates.t)
    (C_Ry_Lz : Coordinates.t) (C_Ry_Rz : Coordinates.t) (U_Ly : State.t) (U_Ry : State.t) (P : Parameters.t) :
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly U_Ly U_Ry U_Ry C_Ly C_Ry Uy Uy C_Ly_Lz C_Ly_Rz
      C_Ry_Lz C_Ry_Rz U_Ly U_Ly U_Ry U_Ry P).(InterfaceGradient.interface_f_x)) = 0 /\
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly U_Ly U_Ry U_Ry C_Ly C_Ry Uy Uy C_Ly_Lz C_Ly_Rz
      C_Ry_Lz C_Ry_Rz U_Ly U_Ly U_Ry U_Ry P).(InterfaceGradient.interface_f_y)) = 0 /\
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly U_Ly U_Ry U_Ry C_Ly C_Ry Uy Uy C_Ly_Lz C_Ly_Rz
      C_Ry_Lz C_Ry_Rz U_Ly U_Ly U_Ry U_Ry P).(InterfaceGradient.interface_f_z)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem zInterfaceGradientConsistency (C_Lz_Lx : Coordinates.t) (C_Lz_Rx : Coordinates.t)
    (C_Rz_Lx : Coordinates.t) (C_Rz_Rx : Coordinates.t)
    (C_Lz_Ly : Coordinates.t) (C_Lz_Ry : Coordinates.t)
    (C_Rz_Ly : Coordinates.t) (C_Rz_Ry : Coordinates.t)
    (C_Lz : Coordinates.t) (C_Rz : Coordinates.t)
    (Uz: State.t) (U_Lz : State.t) (U_Rz : State.t) (P : Parameters.t) :
    ((zInterfaceGradientExprs C_Lz_Lx C_Lz_Rx C_Rz_Lx C_Rz_Rx U_Lz U_Lz U_Rz U_Rz C_Lz_Ly C_Lz_Ry C_Rz_Ly C_Rz_Ry U_Lz
      U_Lz U_Rz U_Rz C_Lz C_Rz Uz Uz P).(InterfaceGradient.interface_f_x)) = 0 /\
    ((zInterfaceGradientExprs C_Lz_Lx C_Lz_Rx C_Rz_Lx C_Rz_Rx U_Lz U_Lz U_Rz U_Rz C_Lz_Ly C_Lz_Ry C_Rz_Ly C_Rz_Ry U_Lz
      U_Lz U_Rz U_Rz C_Lz C_Rz Uz Uz P).(InterfaceGradient.interface_f_y)) = 0 /\
    ((zInterfaceGradientExprs C_Lz_Lx C_Lz_Rx C_Rz_Lx C_Rz_Rx U_Lz U_Lz U_Rz U_Rz C_Lz_Ly C_Lz_Ry C_Rz_Ly C_Rz_Ry U_Lz
      U_Lz U_Rz U_Rz C_Lz C_Rz Uz Uz P).(InterfaceGradient.interface_f_z)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem xInterfaceGradientAntisymmetric (C_Lx : Coordinates.t) (C_Rx : Coordinates.t)
    (U_Lx : State.t) (U_Rx : State.t)
    (C_Lx_Ly : Coordinates.t) (C_Lx_Ry : Coordinates.t)
    (C_Rx_Ly : Coordinates.t) (C_Rx_Ry : Coordinates.t)
    (U_Lx_Ly : State.t) (U_Lx_Ry : State.t)
    (U_Rx_Ly : State.t) (U_Rx_Ry : State.t)
    (C_Lx_Lz : Coordinates.t) (C_Lx_Rz : Coordinates.t)
    (C_Rx_Lz : Coordinates.t) (C_Rx_Rz : Coordinates.t)
    (U_Lx_Lz : State.t) (U_Lx_Rz : State.t)
    (U_Rx_Lz : State.t) (U_Rx_Rz : State.t) (P : Parameters.t) :
    ((xInterfaceGradientExprs C_Lx C_Rx U_Lx U_Rx C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx_Ly U_Lx_Ry U_Rx_Ly U_Rx_Ry
      C_Lx_Lz C_Lx_Rz C_Rx_Lz C_Rx_Rz U_Lx_Lz U_Lx_Rz U_Rx_Lz U_Rx_Rz P).(InterfaceGradient.interface_f_x)) =
      -((xInterfaceGradientExprs C_Lx C_Rx U_Rx U_Lx C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx_Ry U_Lx_Ly U_Rx_Ry U_Rx_Ly
      C_Lx_Lz C_Lx_Rz C_Rx_Lz C_Rx_Rz U_Lx_Rz U_Lx_Lz U_Rx_Rz U_Rx_Lz P).(InterfaceGradient.interface_f_x)) /\
    ((xInterfaceGradientExprs C_Lx C_Rx U_Lx U_Rx C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx_Ly U_Lx_Ry U_Rx_Ly U_Rx_Ry
      C_Lx_Lz C_Lx_Rz C_Rx_Lz C_Rx_Rz U_Lx_Lz U_Lx_Rz U_Rx_Lz U_Rx_Rz P).(InterfaceGradient.interface_f_y)) =
      -((xInterfaceGradientExprs C_Lx C_Rx U_Rx U_Lx C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx_Ry U_Lx_Ly U_Rx_Ry U_Rx_Ly
      C_Lx_Lz C_Lx_Rz C_Rx_Lz C_Rx_Rz U_Lx_Rz U_Lx_Lz U_Rx_Rz U_Rx_Lz P).(InterfaceGradient.interface_f_y)) /\
    ((xInterfaceGradientExprs C_Lx C_Rx U_Lx U_Rx C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx_Ly U_Lx_Ry U_Rx_Ly U_Rx_Ry
      C_Lx_Lz C_Lx_Rz C_Rx_Lz C_Rx_Rz U_Lx_Lz U_Lx_Rz U_Rx_Lz U_Rx_Rz P).(InterfaceGradient.interface_f_z)) =
      -((xInterfaceGradientExprs C_Lx C_Rx U_Rx U_Lx C_Lx_Ly C_Lx_Ry C_Rx_Ly C_Rx_Ry U_Lx_Ry U_Lx_Ly U_Rx_Ry U_Rx_Ly
      C_Lx_Lz C_Lx_Rz C_Rx_Lz C_Rx_Rz U_Lx_Rz U_Lx_Lz U_Rx_Rz U_Rx_Lz P).(InterfaceGradient.interface_f_z)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yInterfaceGradientAntisymmetric (C_Ly_Lx : Coordinates.t) (C_Ly_Rx : Coordinates.t)
    (C_Ry_Lx : Coordinates.t) (C_Ry_Rx : Coordinates.t)
    (U_Ly_Lx : State.t) (U_Ly_Rx : State.t)
    (U_Ry_Lx : State.t) (U_Ry_Rx : State.t)
    (C_Ly : Coordinates.t) (C_Ry : Coordinates.t)
    (U_Ly : State.t) (U_Ry : State.t)
    (C_Ly_Lz : Coordinates.t) (C_Ly_Rz : Coordinates.t)
    (C_Ry_Lz : Coordinates.t) (C_Ry_Rz : Coordinates.t)
    (U_Ly_Lz : State.t) (U_Ly_Rz : State.t)
    (U_Ry_Lz : State.t) (U_Ry_Rz : State.t) (P : Parameters.t) :
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly_Lx U_Ly_Rx U_Ry_Lx U_Ry_Rx C_Ly C_Ry U_Ly U_Ry
      C_Ly_Lz C_Ly_Rz C_Ry_Lz C_Ry_Rz U_Ly_Lz U_Ly_Rz U_Ry_Lz U_Ry_Rz P).(InterfaceGradient.interface_f_x)) =
      -((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly_Rx U_Ly_Lx U_Ry_Rx U_Ry_Lx C_Ly C_Ry U_Ry U_Ly
      C_Ly_Lz C_Ly_Rz C_Ry_Lz C_Ry_Rz U_Ly_Rz U_Ly_Lz U_Ry_Rz U_Ry_Lz P).(InterfaceGradient.interface_f_x)) /\
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly_Lx U_Ly_Rx U_Ry_Lx U_Ry_Rx C_Ly C_Ry U_Ly U_Ry
      C_Ly_Lz C_Ly_Rz C_Ry_Lz C_Ry_Rz U_Ly_Lz U_Ly_Rz U_Ry_Lz U_Ry_Rz P).(InterfaceGradient.interface_f_y)) =
      -((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly_Rx U_Ly_Lx U_Ry_Rx U_Ry_Lx C_Ly C_Ry U_Ry U_Ly
      C_Ly_Lz C_Ly_Rz C_Ry_Lz C_Ry_Rz U_Ly_Rz U_Ly_Lz U_Ry_Rz U_Ry_Lz P).(InterfaceGradient.interface_f_y)) /\
    ((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly_Lx U_Ly_Rx U_Ry_Lx U_Ry_Rx C_Ly C_Ry U_Ly U_Ry
      C_Ly_Lz C_Ly_Rz C_Ry_Lz C_Ry_Rz U_Ly_Lz U_Ly_Rz U_Ry_Lz U_Ry_Rz P).(InterfaceGradient.interface_f_z)) =
      -((yInterfaceGradientExprs C_Ly_Lx C_Ly_Rx C_Ry_Lx C_Ry_Rx U_Ly_Rx U_Ly_Lx U_Ry_Rx U_Ry_Lx C_Ly C_Ry U_Ry U_Ly
      C_Ly_Lz C_Ly_Rz C_Ry_Lz C_Ry_Rz U_Ly_Rz U_Ly_Lz U_Ry_Rz U_Ry_Lz P).(InterfaceGradient.interface_f_z)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem zInterfaceGradientAntisymmetric (C_Lz_Lx : Coordinates.t) (C_Lz_Rx : Coordinates.t)
    (C_Rz_Lx : Coordinates.t) (C_Rz_Rx : Coordinates.t)
    (U_Lz_Lx : State.t) (U_Lz_Rx : State.t)
    (U_Rz_Lx : State.t) (U_Rz_Rx : State.t)
    (C_Lz_Ly : Coordinates.t) (C_Lz_Ry : Coordinates.t)
    (C_Rz_Ly : Coordinates.t) (C_Rz_Ry : Coordinates.t)
    (U_Lz_Ly : State.t) (U_Lz_Ry : State.t)
    (U_Rz_Ly : State.t) (U_Rz_Ry : State.t)
    (C_Lz : Coordinates.t) (C_Rz : Coordinates.t)
    (U_Lz : State.t) (U_Rz : State.t) (P : Parameters.t) :
    ((zInterfaceGradientExprs C_Lz_Lx C_Lz_Rx C_Rz_Lx C_Rz_Rx U_Lz_Lx U_Lz_Rx U_Rz_Lx U_Rz_Rx C_Lz_Ly C_Lz_Ry C_Rz_Ly
      C_Rz_Ry U_Lz_Ly U_Lz_Ry U_Rz_Ly U_Rz_Ry C_Lz C_Rz U_Lz U_Rz P).(InterfaceGradient.interface_f_x)) =
      -((zInterfaceGradientExprs C_Lz_Lx C_Lz_Rx C_Rz_Lx C_Rz_Rx U_Lz_Rx U_Lz_Lx U_Rz_Rx U_Rz_Lx C_Lz_Ly C_Lz_Ry C_Rz_Ly
      C_Rz_Ry U_Lz_Ry U_Lz_Ly U_Rz_Ry U_Rz_Ly C_Lz C_Rz U_Rz U_Lz P).(InterfaceGradient.interface_f_x)) /\
    ((zInterfaceGradientExprs C_Lz_Lx C_Lz_Rx C_Rz_Lx C_Rz_Rx U_Lz_Lx U_Lz_Rx U_Rz_Lx U_Rz_Rx C_Lz_Ly C_Lz_Ry C_Rz_Ly
      C_Rz_Ry U_Lz_Ly U_Lz_Ry U_Rz_Ly U_Rz_Ry C_Lz C_Rz U_Lz U_Rz P).(InterfaceGradient.interface_f_y)) =
      -((zInterfaceGradientExprs C_Lz_Lx C_Lz_Rx C_Rz_Lx C_Rz_Rx U_Lz_Rx U_Lz_Lx U_Rz_Rx U_Rz_Lx C_Lz_Ly C_Lz_Ry C_Rz_Ly
      C_Rz_Ry U_Lz_Ry U_Lz_Ly U_Rz_Ry U_Rz_Ly C_Lz C_Rz U_Rz U_Lz P).(InterfaceGradient.interface_f_y)) /\
    ((zInterfaceGradientExprs C_Lz_Lx C_Lz_Rx C_Rz_Lx C_Rz_Rx U_Lz_Lx U_Lz_Rx U_Rz_Lx U_Rz_Rx C_Lz_Ly C_Lz_Ry C_Rz_Ly
      C_Rz_Ry U_Lz_Ly U_Lz_Ry U_Rz_Ly U_Rz_Ry C_Lz C_Rz U_Lz U_Rz P).(InterfaceGradient.interface_f_z)) =
      -((zInterfaceGradientExprs C_Lz_Lx C_Lz_Rx C_Rz_Lx C_Rz_Rx U_Lz_Rx U_Lz_Lx U_Rz_Rx U_Rz_Lx C_Lz_Ly C_Lz_Ry C_Rz_Ly
      C_Rz_Ry U_Lz_Ry U_Lz_Ly U_Rz_Ry U_Rz_Ly C_Lz C_Rz U_Rz U_Lz P).(InterfaceGradient.interface_f_z)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End viscous_burgers_full_3d_centered_diffusion.