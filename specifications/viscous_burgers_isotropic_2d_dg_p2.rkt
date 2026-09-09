
#lang racket

(define viscous-burgers-iso-2d
  (hash
   'name "viscous-burgers-iso-2d"
   'coordinates (list `x `y)
   'state (list `f)
   'state-assumptions (list)
   'parameters (list `nu)
   'parameters-assumptions (list `(> nu 0.0))
   'fluxes (list
            (list `(* 0.5 f f))
            (list `(* 0.5 f f)))
   'wavespeeds (list
                (list `f)
                (list `f))
   'diffusive-fluxes (list
                      (list `(* nu f_x))
                      (list `(* nu f_y)))
   )
  )

(define lax-friedrichs-2d
  (hash
   'name "lax-friedrichs"
   'waves (list
           (let ([flux_f_L `(* 0.5 (* f_L f_L))]
                 [flux_f_R `(* 0.5 (* f_R f_R))]
                 [amax `(max (abs f_L) (abs f_R))])
             (list
              (list `(* 0.5 (- (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax))))
              (list `(* 0.5 (+ (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax))))
              )
             )
           (let ([flux_f_L `(* 0.5 (* f_L f_L))]
                 [flux_f_R `(* 0.5 (* f_R f_R))]
                 [amax `(max (abs f_L) (abs f_R))])
             (list
              (list `(* 0.5 (- (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax))))
              (list `(* 0.5 (+ (- f_R f_L) (/ (- ,flux_f_R ,flux_f_L) ,amax))))
              )
             )
           )
   'speeds (list
            (let ([amax `(max (abs f_L) (abs f_R))])
              (list `(- ,amax) amax))
            (let ([amax `(max (abs f_L) (abs f_R))])
              (list `(- ,amax) amax)))
   )
  )

(define p2-modal-dg-2d
  (hash
   'name "p2-modal-dg"
   'order 3
   'basis (list
           (list
            1.0
            `xi
            `(* 0.5 (- (* 3.0 xi xi) 1.0)))
           (list
            1.0
            `eta
            `(* 0.5 (- (* 3.0 eta eta) 1.0))))
   'left-reconstruction (list
                         (list
                          `(+ (+ (- f_0 f_1) f_2) (* eta (+ (- f_3 f_4) f_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (- f_6 f_7) f_8))))
                         (list
                          `(+ (+ (- f_0 f_3) f_6) (* xi (+ (- f_1 f_4) f_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (- f_2 f_5) f_8)))))
   'right-reconstruction (list
                          (list
                           `(+ (+ (+ f_0 f_1) f_2) (* eta (+ (+ f_3 f_4) f_5)) (* (* 0.5 (- (* 3.0 eta eta) 1.0)) (+ (+ f_6 f_7) f_8))))
                          (list
                           `(+ (+ (+ f_0 f_3) f_6) (* xi (+ (+ f_1 f_4) f_7)) (* (* 0.5 (- (* 3.0 xi xi) 1.0)) (+ (+ f_2 f_5) f_8)))))
   'volume-integrals (let ([f-minus-minus `(+ (+ (- f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2))
                                                (* (- (sqrt (/ 3.0 5.0))) (+ (- f_3 (* (sqrt (/ 3.0 5.0)) f_4)) (* 0.4 f_5)))
                                                (* 0.4 (+ (- f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [f-center-minus `(+ (- f_0 (* 0.5 f_2))
                                              (* (- (sqrt (/ 3.0 5.0))) (- f_3 (* 0.5 f_5)))
                                              (* 0.4 (- f_6 (* 0.5 f_8))))]
                           [f-plus-minus `(+ (+ (+ f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2))
                                             (* (- (sqrt (/ 3.0 5.0))) (+ (+ f_3 (* (sqrt (/ 3.0 5.0)) f_4)) (* 0.4 f_5)))
                                             (* 0.4 (+ (+ f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [f-minus-center `(- (+ (- f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2))
                                              (* 0.5 (+ (- f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [f-center-center `(- (- f_0 (* 0.5 f_2))
                                               (* 0.5 (- f_6 (* 0.5 f_8))))]
                           [f-plus-center `(- (+ (+ f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2))
                                             (* 0.5 (+ (+ f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [f-minus-plus `(+ (+ (- f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2))
                                            (* (sqrt (/ 3.0 5.0)) (+ (- f_3 (* (sqrt (/ 3.0 5.0)) f_4)) (* 0.4 f_5)))
                                            (* 0.4 (+ (- f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [f-center-plus `(+ (- f_0 (* 0.5 f_2))
                                             (* (sqrt (/ 3.0 5.0)) (- f_3 (* 0.5 f_5)))
                                             (* 0.4 (- f_6 (* 0.5 f_8))))]
                           [f-plus-plus `(+ (+ (+ f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2))
                                           (* (sqrt (/ 3.0 5.0)) (+ (+ f_3 (* (sqrt (/ 3.0 5.0)) f_4)) (* 0.4 f_5)))
                                           (* 0.4 (+ (+ f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))])
                       (let ([flux-x-f-minus-minus `(* 0.5 (* ,f-minus-minus ,f-minus-minus))]
                             [flux-x-f-center-minus `(* 0.5 (* ,f-center-minus ,f-center-minus))]
                             [flux-x-f-plus-minus `(* 0.5 (* ,f-plus-minus ,f-plus-minus))]
                             [flux-x-f-minus-center `(* 0.5 (* ,f-minus-center ,f-minus-center))]
                             [flux-x-f-center-center `(* 0.5 (* ,f-center-center ,f-center-center))]
                             [flux-x-f-plus-center `(* 0.5 (* ,f-plus-center ,f-plus-center))]
                             [flux-x-f-minus-plus `(* 0.5 (* ,f-minus-plus ,f-minus-plus))]
                             [flux-x-f-center-plus `(* 0.5 (* ,f-center-plus ,f-center-plus))]
                             [flux-x-f-plus-plus `(* 0.5 (* ,f-plus-plus ,f-plus-plus))]
                             [flux-y-f-minus-minus `(* 0.5 (* ,f-minus-minus ,f-minus-minus))]
                             [flux-y-f-center-minus `(* 0.5 (* ,f-center-minus ,f-center-minus))]
                             [flux-y-f-plus-minus `(* 0.5 (* ,f-plus-minus ,f-plus-minus))]
                             [flux-y-f-minus-center `(* 0.5 (* ,f-minus-center ,f-minus-center))]
                             [flux-y-f-center-center `(* 0.5 (* ,f-center-center ,f-center-center))]
                             [flux-y-f-plus-center `(* 0.5 (* ,f-plus-center ,f-plus-center))]
                             [flux-y-f-minus-plus `(* 0.5 (* ,f-minus-plus ,f-minus-plus))]
                             [flux-y-f-center-plus `(* 0.5 (* ,f-center-plus ,f-center-plus))]
                             [flux-y-f-plus-plus `(* 0.5 (* ,f-plus-plus ,f-plus-plus))])
                         (list
                          (list
                           (list
                            `0.0)
                           (list
                            `(+ (+ (* (/ 5.0 9.0)
                                      (+ (+ (* (/ 5.0 9.0) ,flux-x-f-minus-minus)
                                            (* (/ 8.0 9.0) ,flux-x-f-center-minus))
                                         (* (/ 5.0 9.0) ,flux-x-f-plus-minus)))
                                   (* (/ 8.0 9.0)
                                      (+ (+ (* (/ 5.0 9.0) ,flux-x-f-minus-center)
                                            (* (/ 8.0 9.0) ,flux-x-f-center-center))
                                         (* (/ 5.0 9.0) ,flux-x-f-plus-center))))
                                (* (/ 5.0 9.0)
                                   (+ (+ (* (/ 5.0 9.0) ,flux-x-f-minus-plus)
                                         (* (/ 8.0 9.0) ,flux-x-f-center-plus))
                                      (* (/ 5.0 9.0) ,flux-x-f-plus-plus)))))
                           (list
                            `(+ (+ (* (/ 5.0 9.0)
                                      (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                         (- ,flux-x-f-plus-minus ,flux-x-f-minus-minus)))
                                   (* (/ 8.0 9.0)
                                      (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                         (- ,flux-x-f-plus-center ,flux-x-f-minus-center))))
                                (* (/ 5.0 9.0)
                                   (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                      (- ,flux-x-f-plus-plus ,flux-x-f-minus-plus)))))
                           (list
                            `0.0)
                           (list
                            `(* (* (/ 5.0 9.0) (sqrt (/ 5.0 3.0)))
                                (- (+ (+ (* (/ 5.0 9.0) ,flux-x-f-minus-plus)
                                         (* (/ 8.0 9.0) ,flux-x-f-center-plus))
                                      (* (/ 5.0 9.0) ,flux-x-f-plus-plus))
                                   (+ (+ (* (/ 5.0 9.0) ,flux-x-f-minus-minus)
                                         (* (/ 8.0 9.0) ,flux-x-f-center-minus))
                                      (* (/ 5.0 9.0) ,flux-x-f-plus-minus)))))
                           (list
                            `(* (* (/ 5.0 9.0) (sqrt (/ 5.0 3.0)))
                                (- (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                      (- ,flux-x-f-plus-plus ,flux-x-f-minus-plus))
                                   (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                      (- ,flux-x-f-plus-minus ,flux-x-f-minus-minus)))))
                           (list
                            `0.0)
                           (list
                            `(+ (+ (* (/ 5.0 9.0)
                                      (* 0.4
                                         (+ (+ (* (/ 5.0 9.0) ,flux-x-f-minus-minus)
                                               (* (/ 8.0 9.0) ,flux-x-f-center-minus))
                                            (* (/ 5.0 9.0) ,flux-x-f-plus-minus))))
                                   (- (* (/ 8.0 9.0)
                                         (* 0.5
                                            (+ (+ (* (/ 5.0 9.0) ,flux-x-f-minus-center)
                                                  (* (/ 8.0 9.0) ,flux-x-f-center-center))
                                               (* (/ 5.0 9.0) ,flux-x-f-plus-center))))))
                                (* (/ 5.0 9.0)
                                   (* 0.4
                                      (+ (+ (* (/ 5.0 9.0) ,flux-x-f-minus-plus)
                                            (* (/ 8.0 9.0) ,flux-x-f-center-plus))
                                         (* (/ 5.0 9.0) ,flux-x-f-plus-plus))))))
                           (list
                            `(+ (+ (* (/ 5.0 9.0)
                                      (* 0.4
                                         (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                            (- ,flux-x-f-plus-minus ,flux-x-f-minus-minus))))
                                   (- (* (/ 8.0 9.0)
                                         (* 0.5
                                            (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                               (- ,flux-x-f-plus-center ,flux-x-f-minus-center))))))
                                (* (/ 5.0 9.0)
                                   (* 0.4
                                      (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                         (- ,flux-x-f-plus-plus ,flux-x-f-minus-plus)))))))
                          (list
                           (list
                            `0.0)
                           (list
                            `0.0)
                           (list
                            `0.0)
                           (list
                            `(+ (+ (* (/ 5.0 9.0)
                                      (+ (+ (* (/ 5.0 9.0) ,flux-y-f-minus-minus)
                                            (* (/ 8.0 9.0) ,flux-y-f-minus-center))
                                         (* (/ 5.0 9.0) ,flux-y-f-minus-plus)))
                                   (* (/ 8.0 9.0)
                                      (+ (+ (* (/ 5.0 9.0) ,flux-y-f-center-minus)
                                            (* (/ 8.0 9.0) ,flux-y-f-center-center))
                                         (* (/ 5.0 9.0) ,flux-y-f-center-plus))))
                                (* (/ 5.0 9.0)
                                   (+ (+ (* (/ 5.0 9.0) ,flux-y-f-plus-minus)
                                         (* (/ 8.0 9.0) ,flux-y-f-plus-center))
                                      (* (/ 5.0 9.0) ,flux-y-f-plus-plus)))))
                           (list
                            `(* (* (/ 5.0 9.0) (sqrt (/ 5.0 3.0)))
                                (- (+ (+ (* (/ 5.0 9.0) ,flux-y-f-plus-minus)
                                         (* (/ 8.0 9.0) ,flux-y-f-plus-center))
                                      (* (/ 5.0 9.0) ,flux-y-f-plus-plus))
                                   (+ (+ (* (/ 5.0 9.0) ,flux-y-f-minus-minus)
                                         (* (/ 8.0 9.0) ,flux-y-f-minus-center))
                                      (* (/ 5.0 9.0) ,flux-y-f-minus-plus)))))
                           (list
                            `(+ (+ (* (/ 5.0 9.0)
                                      (* 0.4
                                         (+ (+ (* (/ 5.0 9.0) ,flux-y-f-minus-minus)
                                               (* (/ 8.0 9.0) ,flux-y-f-minus-center))
                                            (* (/ 5.0 9.0) ,flux-y-f-minus-plus))))
                                   (- (* (/ 8.0 9.0)
                                         (* 0.5
                                            (+ (+ (* (/ 5.0 9.0) ,flux-y-f-center-minus)
                                                  (* (/ 8.0 9.0) ,flux-y-f-center-center))
                                               (* (/ 5.0 9.0) ,flux-y-f-center-plus))))))
                                (* (/ 5.0 9.0)
                                   (* 0.4
                                      (+ (+ (* (/ 5.0 9.0) ,flux-y-f-plus-minus)
                                            (* (/ 8.0 9.0) ,flux-y-f-plus-center))
                                         (* (/ 5.0 9.0) ,flux-y-f-plus-plus))))))
                           (list
                            `(+ (+ (* (/ 5.0 9.0)
                                      (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                         (- ,flux-y-f-minus-plus ,flux-y-f-minus-minus)))
                                   (* (/ 8.0 9.0)
                                      (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                         (- ,flux-y-f-center-plus ,flux-y-f-center-minus))))
                                (* (/ 5.0 9.0)
                                   (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                      (- ,flux-y-f-plus-plus ,flux-y-f-plus-minus)))))
                           (list
                            `(* (* (/ 5.0 9.0) (sqrt (/ 5.0 3.0)))
                                (- (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                      (- ,flux-y-f-plus-plus ,flux-y-f-plus-minus))
                                   (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                      (- ,flux-y-f-minus-plus ,flux-y-f-minus-minus)))))
                           (list
                            `(+ (+ (* (/ 5.0 9.0)
                                      (* 0.4
                                         (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                            (- ,flux-y-f-minus-plus ,flux-y-f-minus-minus))))
                                   (- (* (/ 8.0 9.0)
                                         (* 0.5
                                            (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                               (- ,flux-y-f-center-plus ,flux-y-f-center-minus))))))
                                (* (/ 5.0 9.0)
                                   (* 0.4
                                      (* (* (/ 5.0 3.0) (sqrt (/ 5.0 3.0)))
                                         (- ,flux-y-f-plus-plus ,flux-y-f-plus-minus))))))))))
   )
  )

(define centered-diffusion-2d
  (hash
   'name "centered-diffusion"
   'interface-state (list
                     (list `(* 0.5 (+ f_Lx f_Rx)))
                     (list `(* 0.5 (+ f_Ly f_Ry))))
   'interface-gradients (list
                         (list
                          (list `(/ (- f_Rx f_Lx) (- x_Rx x_Lx)))
                          (list `(* 0.5 (+ (/ (- f_Lx_Ry f_Lx_Ly) (- y_Lx_Ry y_Lx_Ly))
                                           (/ (- f_Rx_Ry f_Rx_Ly) (- y_Rx_Ry y_Rx_Ly))))))
                         (list
                          (list `(* 0.5 (+ (/ (- f_Ly_Rx f_Ly_Lx) (- x_Ly_Rx x_Ly_Lx))
                                           (/ (- f_Ry_Rx f_Ry_Lx) (- x_Ry_Rx x_Ry_Lx)))))
                          (list `(/ (- f_Ry f_Ly) (- y_Ry y_Ly)))))
   )
  )
                    