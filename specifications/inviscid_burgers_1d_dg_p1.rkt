
#lang racket

(define inviscid-burgers-1d
  (hash
   'name "inviscid-burgers-1d"
   'coordinates (list `x)
   'state (list `f)
   'state-assumptions (list)
   'parameters (list)
   'parameters-assumptions (list)
   'fluxes (list
            (list `(* 0.5 f f)))
   'wavespeeds (list
                (list `f))
   'diffusive-fluxes (list
                      (list 0.0))
   'sources (list 0.0)
   'source-speeds (list 0.0)
   )
  )

(define lax-friedrichs-1d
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
           )
   'speeds (list
            (let ([amax `(max (abs f_L) (abs f_R))])
              (list `(- ,amax) amax)))
   )
  )

(define p1-modal-dg-1d
  (hash
   'name "p1-modal-dg"
   'order 2
   'basis (list
           (list
            1.0
            `xi))
   'left-reconstruction (list
                         (list
                          `(- f_0 f_1)))
   'right-reconstruction (list
                          (list
                           `(+ f_0 f_1)))
   'volume-integrals (let ([f_minus `(- f_0 (* (/ 1.0 (sqrt 3.0)) f_1))]
                           [f_plus `(+ f_0 (* (/ 1.0 (sqrt 3.0)) f_1))])
                       (let ([flux_f_minus `(* 0.5 (* ,f_minus ,f_minus))]
                             [flux_f_plus `(* 0.5 (* ,f_plus ,f_plus))])
                         (list
                          (list
                           (list
                            `0.0)
                           (list
                            `(+ ,flux_f_minus ,flux_f_plus))))))
   )
  )

(define ssp-rk3-1d
  (hash
   'name "ssp-rk3"
   'order 3
   'stages (list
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
                            