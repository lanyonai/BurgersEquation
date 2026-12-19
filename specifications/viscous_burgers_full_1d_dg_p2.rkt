
#lang racket

(define viscous-burgers-full-1d
  (hash
   'name "viscous-burgers-full-1d"
   'coordinates (list `x)
   'state (list `f)
   'state-assumptions (list)
   'parameters (list `nu_xx)
   'parameters-assumptions (list `(> nu_xx 0.0))
   'fluxes (list
            (list `(* 0.5 f f)))
   'wavespeeds (list
                (list `f))
   'diffusive-fluxes (list
                      (list `(* nu_xx f_x)))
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

(define p2-modal-dg-1d
  (hash
   'name "p2-modal-dg"
   'order 3
   'basis (list
           (list
            1.0
            `xi
            `(* 0.5 (- (* 3.0 xi xi) 1.0))))
   'left-reconstruction (list
                         (list
                          `(+ (- f_0 f_1) f_2)))
   'right-reconstruction (list
                          (list
                           `(+ (+ f_0 f_1) f_2)))
   'volume-integrals (let ([f_minus `(+ (- f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2))]
                           [f_center `(- f_0 (* 0.5 f_2))]
                           [f_plus `(+ (+ f_0 (* (sqrt (/ 3.0 5.0)) f_1)) (* 0.4 f_2))])
                       (let ([flux_f_minus `(* 0.5 (* ,f_minus ,f_minus))]
                             [flux_f_center `(* 0.5 (* ,f_center ,f_center))]
                             [flux_f_plus `(* 0.5 (* ,f_plus ,f_plus))])
                         (list
                          (list
                           (list
                            `0.0)
                           (list
                            `(+ (+ (* (/ 5.0 9.0) ,flux_f_minus) (* (/ 8.0 9.0) ,flux_f_center)) (* (/ 5.0 9.0) ,flux_f_plus)))
                           (list
                            `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_f_plus ,flux_f_minus)))))))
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

(define centered-diffusion-1d
  (hash
   'name "centered-diffusion"
   'interface-state (list
                     (list `(* 0.5 (+ f_Lx f_Rx))))
   'interface-gradients (list
                         (list
                          (list `(/ (- f_Rx f_Lx) (- x_Rx x_Lx)))))
   )
  )
                            