(* This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. *)

From Stdlib Require Import Reals.
From Stdlib Require Import Lra.
Open Scope R_scope.

Module viscous_burgers_full_1d.

Module Coordinates.
    Record t := mk {
          x : R;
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
    }.
End Parameters.

Module Flux.
    Record t := mk {
          flux_f : R;
    }.
End Flux.

Module Fluxes1D.
    Record t := mk {
          xFlux : Flux.t;
    }.
End Fluxes1D.

Definition xFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let nu_xx := P.(Parameters.nu_xx) in
  let f := U.(State.f) in

  {|
    Flux.flux_f := ((1 / 2 : R) * f * f);
  |}.

Definition fluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Fluxes1D.t :=
  {|
    Fluxes1D.xFlux := xFluxExprs C P U;
  |}.

Module WaveSpeed.
    Record t := mk {
          mu1 : R;
    }.
End WaveSpeed.

Module WaveSpeedEstimate1D.
    Record t := mk {
          xWaveSpeed : WaveSpeed.t;
    }.
End WaveSpeedEstimate1D.

Definition xWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let nu_xx := P.(Parameters.nu_xx) in
  let f := U.(State.f) in

  {|
    WaveSpeed.mu1 := f;
  |}.

Definition wavespeeds (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeedEstimate1D.t :=
  {|
    WaveSpeedEstimate1D.xWaveSpeed := xWaveSpeedExprs C P U;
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

Module FluxJacobians1D.
    Record t := mk {
          xFluxJacobian : FluxJacobian.t;
    }.
End FluxJacobians1D.

Definition xFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let nu_xx := P.(Parameters.nu_xx) in
  let f := U.(State.f) in

  {|
    FluxJacobian.flux_f :=
      {|
        StateGradient.d_f := ((0 * f * f) + ((1 / 2 : R) * 1 * f) + ((1 / 2 : R) * f * 1));
      |};
  |}.

Definition fluxJacobians (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobians1D.t :=
  {|
    FluxJacobians1D.xFluxJacobian := xFluxJacobianExprs C P U;
  |}.

Module FluxJacobianEigen.
    Record t := mk {
          lambda1 : R;
    }.
End FluxJacobianEigen.

Module FluxJacobianEigendecomposition1D.
    Record t := mk {
          xFluxJacobianEigen : FluxJacobianEigen.t;
    }.
End FluxJacobianEigendecomposition1D.

Definition xFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let nu_xx := P.(Parameters.nu_xx) in
  let f := U.(State.f) in

  {|
    FluxJacobianEigen.lambda1 := f;
  |}.

Definition fluxJacobianEigenvalues (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigendecomposition1D.t :=
  {|
    FluxJacobianEigendecomposition1D.xFluxJacobianEigen := xFluxJacobianEigenExprs C P U;
  |}.

Theorem xHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)).
Proof. repeat split; [ exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity ].
Qed.

Theorem xWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu1))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module SpatialGradient.
    Record t := mk {
          f_x : R;
    }.
End SpatialGradient.

Module DiffusiveFlux.
    Record t := mk {
          diffusive_flux_f : R;
    }.
End DiffusiveFlux.

Module DiffusiveFluxes1D.
    Record t := mk {
          xDiffusiveFlux : DiffusiveFlux.t;
    }.
End DiffusiveFluxes1D.

Definition xDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let nu_xx := P.(Parameters.nu_xx) in
  let f := U.(State.f) in
  let f_x := DU.(SpatialGradient.f_x) in

  {|
    DiffusiveFlux.diffusive_flux_f := (nu_xx * f_x);
  |}.

Definition diffusiveFluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFluxes1D.t :=
  {|
    DiffusiveFluxes1D.xDiffusiveFlux := xDiffusiveFluxExprs C P U DU;
  |}.

Theorem xDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.f_x := 0;
      |} in
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_f)) = 0.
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
  let nu_xx := P.(Parameters.nu_xx) in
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
  let nu_xx := P.(Parameters.nu_xx) in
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
  let nu_xx := P.(Parameters.nu_xx) in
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
  let nu_xx := P.(Parameters.nu_xx) in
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

End viscous_burgers_full_1d.

Module viscous_burgers_full_1d_lax_friedrichs.

Import viscous_burgers_full_1d.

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

Module Waves1D.
    Record t := mk {
          xWaveFamily : WaveFamily.t;
    }.
End Waves1D.

Definition xWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let expr1 := (f_R - f_L) in
  let expr2 := ((((1 / 2 : R) * (f_R * f_R)) - ((1 / 2 : R) * (f_L * f_L))) / (Rmax (Rabs f_L) (Rabs f_R))) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_f := ((1 / 2 : R) * (expr1 - expr2));
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_f := ((1 / 2 : R) * (expr1 + expr2));
      |};
  |}.

Definition waves (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Waves1D.t :=
  {|
    Waves1D.xWaveFamily := xWaveFamilyExprs CL CR UL UR P;
  |}.

Theorem xWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_f)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_f)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module StateJump.
    Record t := mk {
          jump_f : R;
    }.
End StateJump.

Module StateJumps1D.
    Record t := mk {
          xStateJump : StateJump.t;
    }.
End StateJumps1D.

Definition xStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  {|
    StateJump.jump_f := f_R - f_L;
  |}.

Definition stateJumps (UL : State.t) (UR : State.t) : StateJumps1D.t :=
  {|
    StateJumps1D.xStateJump := xStateJumpExprs UL UR;
  |}.

Module WaveSum.
    Record t := mk {
          wave_sum_f : R;
    }.
End WaveSum.

Module WaveSums1D.
    Record t := mk {
          xWaveSum : WaveSum.t;
    }.
End WaveSums1D.

Definition xWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_f := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f)
  |}.

Definition waveSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSums1D.t :=
  {|
    WaveSums1D.xWaveSum := xWaveSumExprs CL CR UL UR P;
  |}.

Theorem xWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((xStateJumpExprs UL UR).(StateJump.jump_f) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_f)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module SpeedFamily.
    Record t := mk {
          speed1 : R;
  speed2 : R;
    }.
End SpeedFamily.

Module Speeds1D.
    Record t := mk {
          xSpeedFamily : SpeedFamily.t;
    }.
End Speeds1D.

Definition xSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let f_L := UL.(State.f) in
  let f_R := UR.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  let expr1 := (Rmax (Rabs f_L) (Rabs f_R)) in
  {|
    SpeedFamily.speed1 := (-(expr1));
    SpeedFamily.speed2 := expr1;
  |}.

Definition speeds (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Speeds1D.t :=
  {|
    Speeds1D.xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P;
  |}.

Module Fluctuation.
    Record t := mk {
          fluctuation_f : R;
    }.
End Fluctuation.

Module Fluctuations1D.
    Record t := mk {
          xFluctuation : Fluctuation.t;
    }.
End Fluctuations1D.

Definition xLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition xRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_f := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_f) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_f) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition leftFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations1D.t :=
  {|
    Fluctuations1D.xFluctuation := xLeftFluctuationExprs CL CR UL UR P;
  |}.

Definition rightFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations1D.t :=
  {|
    Fluctuations1D.xFluctuation := xRightFluctuationExprs CL CR UL UR P;
  |}.

Theorem xLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem xRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_f)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module FluxJump.
    Record t := mk {
          flux_jump_f : R;
    }.
End FluxJump.

Module FluxJumps1D.
    Record t := mk {
          xFluxJump : FluxJump.t;
    }.
End FluxJumps1D.

Definition xFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_f := (xFluxExprs CR P UR).(Flux.flux_f) - (xFluxExprs CL P UL).(Flux.flux_f)
  |}.

Definition fluxJumps (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t): FluxJumps1D.t :=
  {|
    FluxJumps1D.xFluxJump := xFluxJumpExprs CL CR UL UR P;
  |}.

Module FluctuationSum.
    Record t := mk {
          fluctuation_sum_f : R;
    }.
End FluctuationSum.

Module FluctuationSums1D.
    Record t := mk {
          xFluctuationSum : FluctuationSum.t;
    }.
End FluctuationSums1D.

Definition xFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_f := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_f)
  |}.

Definition fluctuationSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSums1D.t :=
  {|
    FluctuationSums1D.xFluctuationSum := xFluctuationSumExprs CL CR UL UR P;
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
      let f_L := UL.(State.f) in
      let f_R := UR.(State.f) in
      let nu_xx := P.(Parameters.nu_xx) in
      let expr1 := (Rmax (Rabs f_L) (Rabs f_R)) in
      (expr1 - (-(expr1)) <> 0))) :    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_f) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_f)).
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

End viscous_burgers_full_1d_lax_friedrichs.

Module viscous_burgers_full_1d_p2_modal_dg.

Import viscous_burgers_full_1d.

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
    }.
End ModalState.

Module ModalBasis.
    Record t := mk {
          dg_basis_0 : R;
  dg_basis_1 : R;
  dg_basis_2 : R;
    }.
End ModalBasis.

Module ModalBasis1D.
    Record t := mk {
          xModalBasis : ModalBasis.t;
    }.
End ModalBasis1D.

Definition xModalBasisExprs (xi : R) : ModalBasis.t :=
  {|
    ModalBasis.dg_basis_0 := 1;
    ModalBasis.dg_basis_1 := xi;
    ModalBasis.dg_basis_2 := ((1 / 2 : R) * ((3 * xi * xi) - 1))
  |}.

Definition modalBasis (xi : R) : ModalBasis1D.t :=
  {|
    ModalBasis1D.xModalBasis := xModalBasisExprs xi;
  |}.

Module ModalReconstruction.
    Record t := mk {
          dg_reconstruction_f : R;
    }.
End ModalReconstruction.

Module ModalReconstruction1D.
    Record t := mk {
          xModalReconstruction : ModalReconstruction.t;
    }.
End ModalReconstruction1D.

Definition xLeftModalReconstructionExprs (xi : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let f_0 := U_DG.(ModalState.dg_state_f_0) in
  let f_1 := U_DG.(ModalState.dg_state_f_1) in
  let f_2 := U_DG.(ModalState.dg_state_f_2) in
  let nu_xx := P.(Parameters.nu_xx) in
  {|
    ModalReconstruction.dg_reconstruction_f := ((f_0 - f_1) + f_2)
  |}.

Definition xRightModalReconstructionExprs (xi : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let f_0 := U_DG.(ModalState.dg_state_f_0) in
  let f_1 := U_DG.(ModalState.dg_state_f_1) in
  let f_2 := U_DG.(ModalState.dg_state_f_2) in
  let nu_xx := P.(Parameters.nu_xx) in
  {|
    ModalReconstruction.dg_reconstruction_f := ((f_0 + f_1) + f_2)
  |}.

Definition leftModalReconstruction (xi : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction1D.t :=
  {|
    ModalReconstruction1D.xModalReconstruction := xLeftModalReconstructionExprs xi C P U_DG
  |}.

Definition rightModalReconstruction (xi : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction1D.t :=
  {|
    ModalReconstruction1D.xModalReconstruction := xRightModalReconstructionExprs xi C P U_DG
  |}.

Theorem xLeftModalReconstructionConsistent (xi : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem xRightModalReconstructionConsistent (xi : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
      |} in
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem xLeftModalReconstructionLinearityPreservation (xi : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := D;
        ModalState.dg_state_f_2 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f) - D.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem xRightModalReconstructionLinearityPreservation (xi : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R):
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := D;
        ModalState.dg_state_f_2 := 0;
      |} in
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_f)) = U.(State.f) + D.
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
    }.
End VolumeIntegral.

Module VolumeIntegral1D.
    Record t := mk {
          xVolumeIntegral : VolumeIntegral.t;
    }.
End VolumeIntegral1D.

Definition xVolumeIntegralExprs (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral.t :=
  let x := C.(Coordinates.x) in
  let f_0 := U_DG.(ModalState.dg_state_f_0) in
  let f_1 := U_DG.(ModalState.dg_state_f_1) in
  let f_2 := U_DG.(ModalState.dg_state_f_2) in
  let nu_xx := P.(Parameters.nu_xx) in
  let expr1 := (5 / 9) in
  let expr2 := (sqrt (3 / 5)) in
  let expr3 := (expr2 * f_1) in
  let expr4 := ((2 / 5 : R) * f_2) in
  let expr5 := ((f_0 - expr3) + expr4) in
  let expr6 := ((1 / 2 : R) * (expr5 * expr5)) in
  let expr7 := (f_0 - ((1 / 2 : R) * f_2)) in
  let expr8 := ((f_0 + expr3) + expr4) in
  let expr9 := ((1 / 2 : R) * (expr8 * expr8)) in
  {|
    VolumeIntegral.dg_volume_integral_f_0 := 0;
    VolumeIntegral.dg_volume_integral_f_1 := (((expr1 * expr6) + ((8 / 9) * ((1 / 2 : R) * (expr7 * expr7)))) + (expr1 *
      expr9));
    VolumeIntegral.dg_volume_integral_f_2 := (((5 / 3) * expr2) * (expr9 - expr6));
  |}.

Definition volumeIntegrals (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral1D.t :=
  {|
    VolumeIntegral1D.xVolumeIntegral := xVolumeIntegralExprs C P U_DG;
  |}.

Theorem xVolumeIntegralConsistent (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_f_0 := U.(State.f);
        ModalState.dg_state_f_1 := 0;
        ModalState.dg_state_f_2 := 0;
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_f_0)) = 0.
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
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_f_1)) = 2 * (xFluxExprs C P U).(Flux.flux_f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

End viscous_burgers_full_1d_p2_modal_dg.

  Module viscous_burgers_full_1d_ssp_rk3.

Import viscous_burgers_full_1d.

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

Module Stages1D.
    Record t := mk {
        xStageFamily : StageFamily.t;
  sourceStageFamily : StageFamily.t;
    }.
End Stages1D.

Definition xStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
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
  let f0 := U0.(State.f) in
  let f1 := U1.(State.f) in
  let f2 := U2.(State.f) in
  let f0_rhs := U0_RHS.(State.f) in
  let f1_rhs := U1_RHS.(State.f) in
  let f2_rhs := U2_RHS.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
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
    (P : Parameters.t) (dt : R) : Stages1D.t :=
  {|
    Stages1D.xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages1D.sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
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

End viscous_burgers_full_1d_ssp_rk3.

Module viscous_burgers_full_1d_centered_diffusion.

Import viscous_burgers_full_1d.

Module InterfaceState.
    Record t := mk {
      interface_f : R;
    }.
End InterfaceState.

Module InterfaceState1D.
    Record t := mk {
      xInterfaceState : InterfaceState.t;
    }.
End InterfaceState1D.

Definition xInterfaceStateExprs (C_Lx : Coordinates.t) (C_Rx : Coordinates.t)
    (U_Lx : State.t) (U_Rx : State.t) (P : Parameters.t) : InterfaceState.t :=
  let x_Lx := C_Lx.(Coordinates.x) in
  let x_Rx := C_Rx.(Coordinates.x) in
  let f_Lx := U_Lx.(State.f) in
  let f_Rx := U_Rx.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  {|
    InterfaceState.interface_f := ((1 / 2 : R) * (f_Lx + f_Rx));
  |}.

Definition interfaceState (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : InterfaceState1D.t :=
  {|     InterfaceState1D.xInterfaceState := xInterfaceStateExprs CL CR UL UR P; |}.

Theorem xInterfaceStateConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xInterfaceStateExprs C C U U P).(InterfaceState.interface_f)) = U.(State.f).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem xInterfaceStateSymmetric (C_Lx : Coordinates.t) (C_Rx : Coordinates.t)
    (U_Lx : State.t) (U_Rx : State.t) (P : Parameters.t) :
    ((xInterfaceStateExprs C_Lx C_Rx U_Lx U_Rx P).(InterfaceState.interface_f)) = ((xInterfaceStateExprs C_Rx C_Lx U_Rx U_Lx P).(InterfaceState.interface_f)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module InterfaceGradient.
    Record t := mk {
      interface_f_x : R;
    }.
End InterfaceGradient.

Module InterfaceGradients1D.
    Record t := mk {
      xInterfaceGradient : InterfaceGradient.t;
    }.
End InterfaceGradients1D.

Definition xInterfaceGradientExprs (C_Lx : Coordinates.t) (C_Rx : Coordinates.t)
    (U_Lx: State.t) (U_Rx : State.t) (P : Parameters.t) : InterfaceGradient.t :=
  let x_Lx := C_Lx.(Coordinates.x) in
  let x_Rx := C_Rx.(Coordinates.x) in
  let f_Lx := U_Lx.(State.f) in
  let f_Rx := U_Rx.(State.f) in
  let nu_xx := P.(Parameters.nu_xx) in
  {|
    InterfaceGradient.interface_f_x := ((f_Rx - f_Lx) / (x_Rx - x_Lx));
  |}.

Theorem xInterfaceGradientConsistency (C_Lx : Coordinates.t) (C_Rx : Coordinates.t)
    (Ux: State.t) (U_Lx : State.t) (U_Rx : State.t) (P : Parameters.t) :
    ((xInterfaceGradientExprs C_Lx C_Rx Ux Ux P).(InterfaceGradient.interface_f_x)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem xInterfaceGradientAntisymmetric (C_Lx : Coordinates.t) (C_Rx : Coordinates.t)
    (U_Lx : State.t) (U_Rx : State.t) (P : Parameters.t) :
    ((xInterfaceGradientExprs C_Lx C_Rx U_Lx U_Rx P).(InterfaceGradient.interface_f_x)) = -((xInterfaceGradientExprs
      C_Lx C_Rx U_Rx U_Lx P).(InterfaceGradient.interface_f_x)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End viscous_burgers_full_1d_centered_diffusion.