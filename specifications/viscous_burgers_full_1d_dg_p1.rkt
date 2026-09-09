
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
                    