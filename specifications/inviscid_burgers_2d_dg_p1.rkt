
#lang racket

(define inviscid-burgers-2d
  (hash
   'name "inviscid-burgers-2d"
   'coordinates (list `x `y)
   'state (list `f)
   'state-assumptions (list)
   'parameters (list)
   'parameters-assumptions (list)
   'fluxes (list
            (list `(* 0.5 f f))
            (list `(* 0.5 f f)))
   'wavespeeds (list
                (list `f)
                (list `f))
   'diffusive-fluxes (list
                      (list 0.0)
                      (list 0.0))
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

(define p1-modal-dg-2d
  (hash
   'name "p1-modal-dg"
   'order 2
   'basis (list
           (list
            1.0
            `xi)
           (list
            1.0
            `eta))
   'left-reconstruction (list
                         (list
                          `(+ (- f_0 f_1) (* eta (- f_2 f_3))))
                         (list
                          `(+ (- f_0 f_2) (* xi (- f_1 f_3)))))
   'right-reconstruction (list
                          (list
                           `(+ (+ f_0 f_1) (* eta (+ f_2 f_3))))
                          (list
                           `(+ (+ f_0 f_2) (* xi (+ f_1 f_3)))))
   'volume-integrals (let ([f_minus_minus `(+ (- (- f_0 (* (/ 1.0 (sqrt 3.0)) f_1)) (* (/ 1.0 (sqrt 3.0)) f_2)) (* (/ 1.0 3.0) f_3))]
                           [f_plus_minus `(- (+ (- f_0 (* (/ 1.0 (sqrt 3.0)) f_2)) (* (/ 1.0 (sqrt 3.0)) f_1)) (* (/ 1.0 3.0) f_3))]
                           [f_minus_plus `(- (+ (- f_0 (* (/ 1.0 (sqrt 3.0)) f_1)) (* (/ 1.0 (sqrt 3.0)) f_2)) (* (/ 1.0 3.0) f_3))]
                           [f_plus_plus `(+ (+ (+ f_0 (* (/ 1.0 (sqrt 3.0)) f_1)) (* (/ 1.0 (sqrt 3.0)) f_2)) (* (/ 1.0 3.0) f_3))])
                       (let ([flux_x_f_minus_minus `(* 0.5 (* ,f_minus_minus ,f_minus_minus))]
                             [flux_x_f_plus_minus `(* 0.5 (* ,f_plus_minus ,f_plus_minus))]
                             [flux_x_f_minus_plus `(* 0.5 (* ,f_minus_plus ,f_minus_plus))]
                             [flux_x_f_plus_plus `(* 0.5 (* ,f_plus_plus ,f_plus_plus))]
                             [flux_y_f_minus_minus `(* 0.5 (* ,f_minus_minus ,f_minus_minus))]
                             [flux_y_f_plus_minus `(* 0.5 (* ,f_plus_minus ,f_plus_minus))]
                             [flux_y_f_minus_plus `(* 0.5 (* ,f_minus_plus ,f_minus_plus))]
                             [flux_y_f_plus_plus `(* 0.5 (* ,f_plus_plus ,f_plus_plus))])
                         (list
                          (list
                           (list
                            `0.0)
                           (list
                            `(+ (+ (+ ,flux_x_f_minus_minus ,flux_x_f_plus_minus) ,flux_x_f_minus_plus) ,flux_x_f_plus_plus))
                           (list
                            `0.0)
                           (list
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_x_f_minus_plus ,flux_x_f_plus_plus) (+ ,flux_x_f_minus_minus ,flux_x_f_plus_minus)))))
                          (list
                           (list
                            `0.0)
                           (list
                            `0.0)
                           (list
                            `(+ (+ (+ ,flux_y_f_minus_minus ,flux_y_f_plus_minus) ,flux_y_f_minus_plus) ,flux_y_f_plus_plus))
                           (list
                            `(* (/ 1.0 (sqrt 3.0)) (- (+ ,flux_y_f_plus_minus ,flux_y_f_plus_plus) (+ ,flux_y_f_minus_minus ,flux_y_f_minus_plus))))))))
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
                            