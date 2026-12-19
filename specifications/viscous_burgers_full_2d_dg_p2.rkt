
#lang racket

(define viscous-burgers-full-2d
  (hash
   'name "viscous-burgers-full-2d"
   'coordinates (list `x `y)
   'state (list `f)
   'state-assumptions (list)
   'parameters (list `nu_xx `nu_xy `nu_yx `nu_yy)
   'parameters-assumptions (list `(> nu_xx 0.0)
                                 `(> nu_yy 0.0))
   'fluxes (list
            (list `(* 0.5 f f))
            (list `(* 0.5 f f)))
   'wavespeeds (list
                (list `f)
                (list `f))
   'diffusive-fluxes (list
                      (list `(+ (* nu_xx f_x) (* nu_xy f_y)))
                      (list `(+ (* nu_yx f_x) (* nu_yy f_y))))
   'sources (list 0.0)
   'source-speeds (list 0.0)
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
   'volume-integrals (let ([f_minus_minus `(+ (+ (- f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2)) (* (- (sqrt (/ 3.0 5.0))) (+ (- f_3 (* (sqrt (/ 3.0 5.0)) f_4)) (* 0.4 f_5)))
                                              (* 0.4 (+ (- f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [f_center_minus `(+ (- f_0 (* 0.5 f_2)) (* (- (sqrt (/ 3.0 5.0))) (- f_3 (* 0.5 f_5))) (* 0.4 (- f_6 (* 0.5 f_8))))]
                           [f_plus_minus `(+ (+ (+ f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2)) (* (- (sqrt (/ 3.0 5.0))) (+ (+ f_3 (* (sqrt (/ 3.0 5.0)) f_4)) (* 0.4 f_5)))
                                             (* 0.4 (+ (+ f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [f_minus_center `(- (+ (- f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2)) (* 0.5 (+ (- f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [f_center_center `(- (- f_0 (* 0.5 f_2)) (* 0.5 (- f_6 (* 0.5 f_8))))]
                           [f_plus_center `(- (+ (+ f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2)) (* 0.5 (+ (+ f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [f_minus_plus `(+ (+ (- f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2)) (* (sqrt (/ 3.0 5.0)) (+ (- f_3 (* (sqrt (/ 3.0 5.0)) f_4)) (* 0.4 f_5)))
                                             (* 0.4 (+ (- f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))]
                           [f_center_plus `(+ (- f_0 (* 0.5 f_2)) (* (sqrt (/ 3.0 5.0)) (- f_3 (* 0.5 f_5))) (* 0.4 (- f_6 (* 0.5 f_8))))]
                           [f_plus_plus `(+ (+ (+ f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2)) (* (sqrt (/ 3.0 5.0)) (+ (+ f_3 (* (sqrt (/ 3.0 5.0)) f_4)) (* 0.4 f_5)))
                                            (* 0.4 (+ (+ f_6 (* (sqrt (/ 3.0 5.0)) f_7)) (* 0.4 f_8))))])
                       (let ([flux_x_f_minus_minus `(* 0.5 (* ,f_minus_minus ,f_minus_minus))]
                             [flux_x_f_center_minus `(* 0.5 (* ,f_center_minus ,f_center_minus))]
                             [flux_x_f_plus_minus `(* 0.5 (* ,f_plus_minus ,f_plus_minus))]
                             [flux_x_f_minus_center `(* 0.5 (* ,f_minus_center ,f_minus_center))]
                             [flux_x_f_center_center `(* 0.5 (* ,f_center_center ,f_center_center))]
                             [flux_x_f_plus_center `(* 0.5 (* ,f_plus_center ,f_plus_center))]
                             [flux_x_f_minus_plus `(* 0.5 (* ,f_minus_plus ,f_minus_plus))]
                             [flux_x_f_center_plus `(* 0.5 (* ,f_center_plus ,f_center_plus))]
                             [flux_x_f_plus_plus `(* 0.5 (* ,f_plus_plus ,f_plus_plus))]
                             [flux_y_f_minus_minus `(* 0.5 (* ,f_minus_minus ,f_minus_minus))]
                             [flux_y_f_center_minus `(* 0.5 (* ,f_center_minus ,f_center_minus))]
                             [flux_y_f_plus_minus `(* 0.5 (* ,f_plus_minus ,f_plus_minus))]
                             [flux_y_f_minus_center `(* 0.5 (* ,f_minus_center ,f_minus_center))]
                             [flux_y_f_center_center `(* 0.5 (* ,f_center_center ,f_center_center))]
                             [flux_y_f_plus_center `(* 0.5 (* ,f_plus_center ,f_plus_center))]
                             [flux_y_f_minus_plus `(* 0.5 (* ,f_minus_plus ,f_minus_plus))]
                             [flux_y_f_center_plus `(* 0.5 (* ,f_center_plus ,f_center_plus))]
                             [flux_y_f_plus_plus `(* 0.5 (* ,f_plus_plus ,f_plus_plus))])
                         (list
                          (list
                           (list
                            `0.0)
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_minus) (* (/ 8.0 9.0) ,flux_x_f_center_minus)) (* (/ 5.0 9.0) ,flux_x_f_plus_minus)))
                                   (* (/ 8.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_center) (* (/ 8.0 9.0) ,flux_x_f_center_center)) (* (/ 5.0 9.0) ,flux_x_f_plus_center))))
                                (* (/ 5.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_plus) (* (/ 8.0 9.0) ,flux_x_f_center_plus)) (* (/ 5.0 9.0) ,flux_x_f_plus_plus)))))
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_minus ,flux_x_f_minus_minus)))
                                   (* (/ 8.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_center ,flux_x_f_minus_center))))
                                (* (/ 5.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_plus ,flux_x_f_minus_plus)))))
                           (list
                            `0.0)
                           (list
                            `(* (* (/ 5.0 9.0) (sqrt (/ 3.0 5.0)))
                                (- (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_plus) (* (/ 8.0 9.0) ,flux_x_f_center_plus)) (* (/ 5.0 9.0) ,flux_x_f_plus_plus))
                                   (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_minus) (* (/ 8.0 9.0) ,flux_x_f_center_minus)) (* (/ 5.0 9.0) ,flux_x_f_plus_minus)))))
                           (list
                            `(* (* (/ 5.0 9.0) (sqrt (/ 3.0 5.0)))
                                (- (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_plus ,flux_x_f_minus_plus))
                                   (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_minus ,flux_x_f_minus_minus)))))
                           (list
                            `0.0)
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (* 0.4 (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_minus) (* (/ 8.0 9.0) ,flux_x_f_center_minus)) (* (/ 5.0 9.0) ,flux_x_f_plus_minus))))
                                   (- (* (/ 8.0 9.0) (* 0.5 (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_center) (* (/ 8.0 9.0) ,flux_x_f_center_center))
                                                               (* (/ 5.0 9.0) ,flux_x_f_plus_center))))))
                                (* (/ 5.0 9.0) (* 0.4 (+ (+ (* (/ 5.0 9.0) ,flux_x_f_minus_plus) (* (/ 8.0 9.0) ,flux_x_f_center_plus)) (* (/ 5.0 9.0) ,flux_x_f_plus_plus))))))
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (* 0.4 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_minus ,flux_x_f_minus_minus))))
                                   (- (* (/ 8.0 9.0) (* 0.5 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_center ,flux_x_f_minus_center))))))
                                (* (/ 5.0 9.0) (* 0.4 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_x_f_plus_plus ,flux_x_f_minus_plus)))))))
                          (list
                           (list
                            `0.0)
                           (list
                            `0.0)
                           (list
                            `0.0)
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_y_f_minus_minus) (* (/ 8.0 9.0) ,flux_y_f_minus_center)) (* (/ 5.0 9.0) ,flux_y_f_minus_plus)))
                                   (* (/ 8.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_y_f_center_minus) (* (/ 8.0 9.0) ,flux_y_f_center_center)) (* (/ 5.0 9.0) ,flux_y_f_center_plus))))
                                (* (/ 5.0 9.0) (+ (+ (* (/ 5.0 9.0) ,flux_y_f_plus_minus) (* (/ 8.0 9.0) ,flux_y_f_plus_center)) (* (/ 5.0 9.0) ,flux_y_f_plus_plus)))))
                           (list
                            `(* (* (/ 5.0 9.0) (sqrt (/ 3.0 5.0)))
                                (- (+ (+ (* (/ 5.0 9.0) ,flux_y_f_plus_minus) (* (/ 8.0 9.0) ,flux_y_f_plus_center)) (* (/ 5.0 9.0) ,flux_y_f_plus_plus))
                                   (+ (+ (* (/ 5.0 9.0) ,flux_y_f_minus_minus) (* (/ 8.0 9.0) ,flux_y_f_minus_center)) (* (/ 5.0 9.0) ,flux_y_f_minus_plus)))))
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (* 0.4 (+ (+ (* (/ 5.0 9.0) ,flux_y_f_minus_minus) (* (/ 8.0 9.0) ,flux_y_f_minus_center)) (* (/ 5.0 9.0) ,flux_y_f_minus_plus))))
                                   (- (* (/ 8.0 9.0) (* 0.5 (+ (+ (* (/ 5.0 9.0) ,flux_y_f_center_minus) (* (/ 8.0 9.0) ,flux_y_f_center_center))
                                                               (* (/ 5.0 9.0) ,flux_y_f_center_plus))))))
                                (* (/ 5.0 9.0) (* 0.4 (+ (+ (* (/ 5.0 9.0) ,flux_y_f_plus_minus) (* (/ 8.0 9.0) ,flux_y_f_plus_center)) (* (/ 5.0 9.0) ,flux_y_f_plus_plus))))))
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_y_f_minus_plus ,flux_y_f_minus_minus)))
                                   (* (/ 8.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_y_f_center_plus ,flux_y_f_center_minus))))
                                (* (/ 5.0 9.0) (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_y_f_plus_plus ,flux_y_f_plus_minus)))))
                           (list
                            `(* (* (/ 5.0 9.0) (sqrt (/ 3.0 5.0)))
                                (- (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_y_f_plus_plus ,flux_y_f_plus_minus))
                                   (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_y_f_minus_plus ,flux_y_f_minus_minus)))))
                           (list
                            `(+ (+ (* (/ 5.0 9.0) (* 0.4 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_y_f_minus_plus ,flux_y_f_minus_minus))))
                                   (- (* (/ 8.0 9.0) (* 0.5 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_y_f_center_plus ,flux_y_f_center_minus))))))
                                (* (/ 5.0 9.0) (* 0.4 (* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_y_f_plus_plus ,flux_y_f_plus_minus))))))))))
   )
  )

(define ssp-rk3-2d
  (hash
   'name "ssp-rk3"
   'order 3
   'stages (list
            (list
             (list `(+ f0 (* dt f0_rhs)))
             (list `(+ (* 0.75 f0) (* 0.25 (+ f1 (* dt f1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) f0) (* (/ 2.0 3.0) (+ f2 (* dt f2_rhs)))))
             )
            (list
             (list `(+ f0 (* dt f0_rhs)))
             (list `(+ (* 0.75 f0) (* 0.25 (+ f1 (* dt f1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) f0) (* (/ 2.0 3.0) (+ f2 (* dt f2_rhs)))))
             )
            )
   'source-stages (list
                   (list `(+ f0 (* dt f0_rhs)))
                   (list `(+ (* 0.75 f0) (* 0.25 (+ f1 (* dt f1_rhs)))))
                   (list `(+ (* (/ 1.0 3.0) f0) (* (/ 2.0 3.0) (+ f2 (* dt f2_rhs)))))
                   )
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
                            