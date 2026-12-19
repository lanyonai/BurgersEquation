
#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double y;
} viscous_burgers_full_2d_coordinates;

typedef struct {
  double f;
} viscous_burgers_full_2d_state;

static inline bool
viscous_burgers_full_2d_state_valid(const viscous_burgers_full_2d_state *U)
{
  double f = U->f;
  
  return true;
}

typedef struct {
  double nu_xx;
  double nu_xy;
  double nu_yx;
  double nu_yy;
} viscous_burgers_full_2d_parameters;

static inline bool
viscous_burgers_full_2d_parameters_valid(const viscous_burgers_full_2d_parameters *P)
{
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;

  return (nu_xx > 0.0 && nu_yy > 0.0);
}

typedef struct {
  double flux_f;
} viscous_burgers_full_2d_flux;

typedef struct {
  void (*x_flux)(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
    const viscous_burgers_full_2d_state *U, viscous_burgers_full_2d_flux *flux);
  void (*y_flux)(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
    const viscous_burgers_full_2d_state *U, viscous_burgers_full_2d_flux *flux);
} viscous_burgers_full_2d_fluxes_2D;

static inline void
viscous_burgers_full_2d_x_flux(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
  const viscous_burgers_full_2d_state *U, viscous_burgers_full_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double f = U->f;

  double expr1 = (0.5 * f * f);

  flux->flux_f = expr1;
}

static inline void
viscous_burgers_full_2d_y_flux(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
  const viscous_burgers_full_2d_state *U, viscous_burgers_full_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double f = U->f;

  double expr1 = (0.5 * f * f);

  flux->flux_f = expr1;
}

static inline viscous_burgers_full_2d_fluxes_2D
create_fluxes()
{
  viscous_burgers_full_2d_fluxes_2D fluxes;

  fluxes.x_flux = viscous_burgers_full_2d_x_flux;
  fluxes.y_flux = viscous_burgers_full_2d_y_flux;
  
  return fluxes;
}

typedef struct {
  double mu1;
} viscous_burgers_full_2d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
    const viscous_burgers_full_2d_state *U, viscous_burgers_full_2d_wavespeed *wavespeed);
  void (*y_wavespeed)(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
    const viscous_burgers_full_2d_state *U, viscous_burgers_full_2d_wavespeed *wavespeed);
} viscous_burgers_full_2d_wavespeed_estimate_2D;

static inline void
viscous_burgers_full_2d_x_wavespeed(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
  const viscous_burgers_full_2d_state *U, viscous_burgers_full_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double f = U->f;



  wavespeed->mu1 = f;
}

static inline void
viscous_burgers_full_2d_y_wavespeed(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
  const viscous_burgers_full_2d_state *U, viscous_burgers_full_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double f = U->f;



  wavespeed->mu1 = f;
}

static inline viscous_burgers_full_2d_wavespeed_estimate_2D
create_wavespeeds()
{
  viscous_burgers_full_2d_wavespeed_estimate_2D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = viscous_burgers_full_2d_x_wavespeed;
  wavespeed_estimate.y_wavespeed = viscous_burgers_full_2d_y_wavespeed;
  
  return wavespeed_estimate;
}

typedef struct {
  double f_x;
  double f_y;
} viscous_burgers_full_2d_gradient;

typedef struct {
  double diffusive_flux_f;
} viscous_burgers_full_2d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
    const viscous_burgers_full_2d_state *U, viscous_burgers_full_2d_gradient *DU, viscous_burgers_full_2d_diffusive_flux *flux);
  void (*y_diffusive_flux)(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
    const viscous_burgers_full_2d_state *U, viscous_burgers_full_2d_gradient *DU, viscous_burgers_full_2d_diffusive_flux *flux);
} viscous_burgers_full_2d_diffusive_fluxes_2D;

static inline void
viscous_burgers_full_2d_x_diffusive_flux(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
  const viscous_burgers_full_2d_state *U, viscous_burgers_full_2d_gradient *DU, viscous_burgers_full_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double f = U->f;
  double f_x = DU->f_x;
  double f_y = DU->f_y;



  diffusive_flux->diffusive_flux_f = ((nu_xx * f_x) + (nu_xy * f_y));
}

static inline void
viscous_burgers_full_2d_y_diffusive_flux(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
  const viscous_burgers_full_2d_state *U, viscous_burgers_full_2d_gradient *DU, viscous_burgers_full_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double f = U->f;
  double f_x = DU->f_x;
  double f_y = DU->f_y;



  diffusive_flux->diffusive_flux_f = ((nu_yx * f_x) + (nu_yy * f_y));
}

static inline viscous_burgers_full_2d_diffusive_fluxes_2D
create_diffusive_fluxes()
{
  viscous_burgers_full_2d_diffusive_fluxes_2D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = viscous_burgers_full_2d_x_diffusive_flux;
  diffusive_fluxes.y_diffusive_flux = viscous_burgers_full_2d_y_diffusive_flux;
  
  return diffusive_fluxes;
}

typedef struct {
  double source_f;
} viscous_burgers_full_2d_source;

static inline void
viscous_burgers_full_2d_source_term(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
  const viscous_burgers_full_2d_state *U, viscous_burgers_full_2d_source *source)
{
  double x = C->x;
  double y = C->y;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double f = U->f;


  source->source_f = 0.0;
}

typedef struct {
  double mu1;
} viscous_burgers_full_2d_source_speed;

static inline void
viscous_burgers_full_2d_source_speed_estimate(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
  const viscous_burgers_full_2d_state *U, viscous_burgers_full_2d_source_speed *source_speed)
{
  double x = C->x;
  double y = C->y;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double f = U->f;


  source_speed->mu1 = 0.0;
}

typedef struct {
  double wave_f;
} viscous_burgers_full_2d_lax_friedrichs_wave;

typedef struct {
  viscous_burgers_full_2d_lax_friedrichs_wave wave1;
  viscous_burgers_full_2d_lax_friedrichs_wave wave2;
} viscous_burgers_full_2d_lax_friedrichs_wave_family;

typedef struct {
  void (*x_wave_family)(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
    const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R,
    const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_lax_friedrichs_wave_family *wave_family);
  void (*y_wave_family)(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
    const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R,
    const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_lax_friedrichs_wave_family *wave_family);
} viscous_burgers_full_2d_lax_friedrichs_waves_2D;

static inline void
viscous_burgers_full_2d_lax_friedrichs_x_wave_family(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
  const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R,
  const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;

  double expr1 = (f_R - f_L);
  double expr2 = (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L), fabs(f_R)));
  double expr3 = (0.5 * (expr1 - expr2));
  double expr4 = (0.5 * (expr1 + expr2));

  wave_family->wave1.wave_f = expr3;

  wave_family->wave2.wave_f = expr4;
}

static inline void
viscous_burgers_full_2d_lax_friedrichs_y_wave_family(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
  const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R,
  const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;

  double expr1 = (f_R - f_L);
  double expr2 = (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L), fabs(f_R)));
  double expr3 = (0.5 * (expr1 - expr2));
  double expr4 = (0.5 * (expr1 + expr2));

  wave_family->wave1.wave_f = expr3;

  wave_family->wave2.wave_f = expr4;
}

static inline viscous_burgers_full_2d_lax_friedrichs_waves_2D
create_waves()
{
  viscous_burgers_full_2d_lax_friedrichs_waves_2D waves;

  waves.x_wave_family = viscous_burgers_full_2d_lax_friedrichs_x_wave_family;
  waves.y_wave_family = viscous_burgers_full_2d_lax_friedrichs_y_wave_family;
  
  return waves;
}

static inline bool
viscous_burgers_full_2d_lax_friedrichs_x_waves_consistent(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_state *U,
  const viscous_burgers_full_2d_parameters *P)
{
  viscous_burgers_full_2d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_2d_lax_friedrichs_x_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8));
}

static inline bool
viscous_burgers_full_2d_lax_friedrichs_y_waves_consistent(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_state *U,
  const viscous_burgers_full_2d_parameters *P)
{
  viscous_burgers_full_2d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_2d_lax_friedrichs_y_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8));
}

static inline bool
viscous_burgers_full_2d_lax_friedrichs_x_waves_valid(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
  const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R, const viscous_burgers_full_2d_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;

  double f_jump = f_R - f_L;

  viscous_burgers_full_2d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_2d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8);
}

static inline bool
viscous_burgers_full_2d_lax_friedrichs_y_waves_valid(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
  const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R, const viscous_burgers_full_2d_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;

  double f_jump = f_R - f_L;

  viscous_burgers_full_2d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_2d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8);
}

typedef struct {
  double speed1;
  double speed2;
} viscous_burgers_full_2d_lax_friedrichs_speed_family;

typedef struct {
  void (*x_speed_family)(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
    const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R,
    const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_lax_friedrichs_speed_family *speed_family);
  void (*y_speed_family)(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
    const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R,
    const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_lax_friedrichs_speed_family *speed_family);
} viscous_burgers_full_2d_lax_friedrichs_speeds_2D;

static inline void
viscous_burgers_full_2d_lax_friedrichs_x_speed_family(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
  const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R,
  const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;

  double expr1 = fmax(fabs(f_L), fabs(f_R));
  double expr2 = -(expr1);

  speed_family->speed1 = expr2;
  speed_family->speed2 = expr1;
}

static inline void
viscous_burgers_full_2d_lax_friedrichs_y_speed_family(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
  const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R,
  const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;

  double expr1 = fmax(fabs(f_L), fabs(f_R));
  double expr2 = -(expr1);

  speed_family->speed1 = expr2;
  speed_family->speed2 = expr1;
}

static inline viscous_burgers_full_2d_lax_friedrichs_speeds_2D
create_speeds()
{
  viscous_burgers_full_2d_lax_friedrichs_speeds_2D speeds;

  speeds.x_speed_family = viscous_burgers_full_2d_lax_friedrichs_x_speed_family;
  speeds.y_speed_family = viscous_burgers_full_2d_lax_friedrichs_y_speed_family;

  return speeds;
}

typedef struct {
  double fluctuation_f;
} viscous_burgers_full_2d_lax_friedrichs_fluctuation;

typedef struct {
  void (*x_fluctuation)(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
    const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R,
    const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_lax_friedrichs_fluctuation *fluctuation);
  void (*y_fluctuation)(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
    const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R,
    const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_lax_friedrichs_fluctuation *fluctuation);
} viscous_burgers_full_2d_lax_friedrichs_fluctuations_2D;

static inline void
viscous_burgers_full_2d_lax_friedrichs_x_left_fluctuation(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
  const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R,
  const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_lax_friedrichs_fluctuation *left_fluctuation)
{
  viscous_burgers_full_2d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_2d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  viscous_burgers_full_2d_lax_friedrichs_speed_family speed_family;
  viscous_burgers_full_2d_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));
}

static inline void
viscous_burgers_full_2d_lax_friedrichs_y_left_fluctuation(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
  const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R,
  const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_lax_friedrichs_fluctuation *left_fluctuation)
{
  viscous_burgers_full_2d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_2d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  viscous_burgers_full_2d_lax_friedrichs_speed_family speed_family;
  viscous_burgers_full_2d_lax_friedrichs_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));
}

static inline void
viscous_burgers_full_2d_lax_friedrichs_x_right_fluctuation(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
  const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R,
  const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_lax_friedrichs_fluctuation *right_fluctuation)
{
  viscous_burgers_full_2d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_2d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  viscous_burgers_full_2d_lax_friedrichs_speed_family speed_family;
  viscous_burgers_full_2d_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));
}

static inline void
viscous_burgers_full_2d_lax_friedrichs_y_right_fluctuation(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
  const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R,
  const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_lax_friedrichs_fluctuation *right_fluctuation)
{
  viscous_burgers_full_2d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_2d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  viscous_burgers_full_2d_lax_friedrichs_speed_family speed_family;
  viscous_burgers_full_2d_lax_friedrichs_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));
}

static inline viscous_burgers_full_2d_lax_friedrichs_fluctuations_2D
create_left_fluctuations()
{
  viscous_burgers_full_2d_lax_friedrichs_fluctuations_2D left_fluctuations;

  left_fluctuations.x_fluctuation = viscous_burgers_full_2d_lax_friedrichs_x_left_fluctuation;
  left_fluctuations.y_fluctuation = viscous_burgers_full_2d_lax_friedrichs_y_left_fluctuation;

  return left_fluctuations;
}

static inline viscous_burgers_full_2d_lax_friedrichs_fluctuations_2D
create_right_fluctuations()
{
  viscous_burgers_full_2d_lax_friedrichs_fluctuations_2D right_fluctuations;

  right_fluctuations.x_fluctuation = viscous_burgers_full_2d_lax_friedrichs_x_right_fluctuation;
  right_fluctuations.y_fluctuation = viscous_burgers_full_2d_lax_friedrichs_y_right_fluctuation;

  return right_fluctuations;
}

static inline bool
viscous_burgers_full_2d_lax_friedrichs_x_left_fluctuations_consistent(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_state *U,
  const viscous_burgers_full_2d_parameters *P)
{
  viscous_burgers_full_2d_lax_friedrichs_fluctuation left_fluctuation;
  viscous_burgers_full_2d_lax_friedrichs_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;

  return ((fabs(f_left_fluctuation) < 1.0e-8));
}

static inline bool
viscous_burgers_full_2d_lax_friedrichs_y_left_fluctuations_consistent(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_state *U,
  const viscous_burgers_full_2d_parameters *P)
{
  viscous_burgers_full_2d_lax_friedrichs_fluctuation left_fluctuation;
  viscous_burgers_full_2d_lax_friedrichs_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;

  return ((fabs(f_left_fluctuation) < 1.0e-8));
}

static inline bool
viscous_burgers_full_2d_lax_friedrichs_x_right_fluctuations_consistent(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_state *U,
  const viscous_burgers_full_2d_parameters *P)
{
  viscous_burgers_full_2d_lax_friedrichs_fluctuation right_fluctuation;
  viscous_burgers_full_2d_lax_friedrichs_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;

  return ((fabs(f_right_fluctuation) < 1.0e-8));
}

static inline bool
viscous_burgers_full_2d_lax_friedrichs_y_right_fluctuations_consistent(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_state *U,
  const viscous_burgers_full_2d_parameters *P)
{
  viscous_burgers_full_2d_lax_friedrichs_fluctuation right_fluctuation;
  viscous_burgers_full_2d_lax_friedrichs_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;

  return ((fabs(f_right_fluctuation) < 1.0e-8));
}

static inline bool
viscous_burgers_full_2d_lax_friedrichs_x_fluctuations_valid(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
  const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R, const viscous_burgers_full_2d_parameters *P)
{
  viscous_burgers_full_2d_flux left_flux;
  viscous_burgers_full_2d_x_flux(C_L, P, U_L, &left_flux);

  viscous_burgers_full_2d_flux right_flux;
  viscous_burgers_full_2d_x_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;

  viscous_burgers_full_2d_lax_friedrichs_fluctuation left_fluctuation;
  viscous_burgers_full_2d_lax_friedrichs_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  viscous_burgers_full_2d_lax_friedrichs_fluctuation right_fluctuation;
  viscous_burgers_full_2d_lax_friedrichs_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8);
}

static inline bool
viscous_burgers_full_2d_lax_friedrichs_y_fluctuations_valid(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C_R,
  const viscous_burgers_full_2d_state *U_L, const viscous_burgers_full_2d_state *U_R, const viscous_burgers_full_2d_parameters *P)
{
  viscous_burgers_full_2d_flux left_flux;
  viscous_burgers_full_2d_y_flux(C_L, P, U_L, &left_flux);

  viscous_burgers_full_2d_flux right_flux;
  viscous_burgers_full_2d_y_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;

  viscous_burgers_full_2d_lax_friedrichs_fluctuation left_fluctuation;
  viscous_burgers_full_2d_lax_friedrichs_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  viscous_burgers_full_2d_lax_friedrichs_fluctuation right_fluctuation;
  viscous_burgers_full_2d_lax_friedrichs_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8);
}

typedef struct {
  double dg_state_f_0;
  double dg_state_f_1;
  double dg_state_f_2;
  double dg_state_f_3;
} viscous_burgers_full_2d_p1_modal_dg_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
} viscous_burgers_full_2d_p1_modal_dg_basis;

typedef struct {
  void (*x_basis)(const double xi, viscous_burgers_full_2d_p1_modal_dg_basis *basis);
  void (*y_basis)(const double eta, viscous_burgers_full_2d_p1_modal_dg_basis *basis);
} viscous_burgers_full_2d_p1_modal_dg_basis_2D;

static inline void
viscous_burgers_full_2d_p1_modal_dg_x_basis(const double xi, viscous_burgers_full_2d_p1_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
}

static inline void
viscous_burgers_full_2d_p1_modal_dg_y_basis(const double eta, viscous_burgers_full_2d_p1_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = eta;
}

static inline viscous_burgers_full_2d_p1_modal_dg_basis_2D
create_basis()
{
  viscous_burgers_full_2d_p1_modal_dg_basis_2D basis;

  basis.x_basis = viscous_burgers_full_2d_p1_modal_dg_x_basis;
  basis.y_basis = viscous_burgers_full_2d_p1_modal_dg_y_basis;

  return basis;
}

typedef struct {
  double dg_reconstruction_f;
} viscous_burgers_full_2d_p1_modal_dg_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const double eta, const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
    const viscous_burgers_full_2d_p1_modal_dg_state *dg_state, viscous_burgers_full_2d_p1_modal_dg_reconstruction *dg_reconstruction);
  void (*y_dg_reconstruction)(const double xi, const double eta, const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
    const viscous_burgers_full_2d_p1_modal_dg_state *dg_state, viscous_burgers_full_2d_p1_modal_dg_reconstruction *dg_reconstruction);
} viscous_burgers_full_2d_p1_modal_dg_reconstruction_2D;

static inline void
viscous_burgers_full_2d_p1_modal_dg_x_left_reconstruction(const double xi, const double eta, const viscous_burgers_full_2d_coordinates *C,
  const viscous_burgers_full_2d_parameters *P, const viscous_burgers_full_2d_p1_modal_dg_state *dg_state,
  viscous_burgers_full_2d_p1_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;

  left_reconstruction->dg_reconstruction_f = ((f_0 - f_1) + (eta * (f_2 - f_3)));
}

static inline void
viscous_burgers_full_2d_p1_modal_dg_y_left_reconstruction(const double xi, const double eta, const viscous_burgers_full_2d_coordinates *C,
  const viscous_burgers_full_2d_parameters *P, const viscous_burgers_full_2d_p1_modal_dg_state *dg_state,
  viscous_burgers_full_2d_p1_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;

  left_reconstruction->dg_reconstruction_f = ((f_0 - f_2) + (xi * (f_1 - f_3)));
}

static inline void
viscous_burgers_full_2d_p1_modal_dg_x_right_reconstruction(const double xi, const double eta, const viscous_burgers_full_2d_coordinates *C,
  const viscous_burgers_full_2d_parameters *P, const viscous_burgers_full_2d_p1_modal_dg_state *dg_state,
  viscous_burgers_full_2d_p1_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;

  right_reconstruction->dg_reconstruction_f = ((f_0 + f_1) + (eta * (f_2 + f_3)));
}

static inline void
viscous_burgers_full_2d_p1_modal_dg_y_right_reconstruction(const double xi, const double eta, const viscous_burgers_full_2d_coordinates *C,
  const viscous_burgers_full_2d_parameters *P, const viscous_burgers_full_2d_p1_modal_dg_state *dg_state,
  viscous_burgers_full_2d_p1_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;

  right_reconstruction->dg_reconstruction_f = ((f_0 + f_2) + (xi * (f_1 + f_3)));
}

static inline viscous_burgers_full_2d_p1_modal_dg_reconstruction_2D
create_left_reconstruction()
{
  viscous_burgers_full_2d_p1_modal_dg_reconstruction_2D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = viscous_burgers_full_2d_p1_modal_dg_x_left_reconstruction;
  left_reconstruction.y_dg_reconstruction = viscous_burgers_full_2d_p1_modal_dg_y_left_reconstruction;

  return left_reconstruction;
}

static inline viscous_burgers_full_2d_p1_modal_dg_reconstruction_2D
create_right_reconstruction()
{
  viscous_burgers_full_2d_p1_modal_dg_reconstruction_2D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = viscous_burgers_full_2d_p1_modal_dg_x_right_reconstruction;
  right_reconstruction.y_dg_reconstruction = viscous_burgers_full_2d_p1_modal_dg_y_right_reconstruction;

  return right_reconstruction;
}

typedef struct {
  double dg_volume_integral_f_0;
  double dg_volume_integral_f_1;
  double dg_volume_integral_f_2;
  double dg_volume_integral_f_3;
} viscous_burgers_full_2d_p1_modal_dg_volume_integral;

typedef struct {
  void (*x_volume_integral)(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
    const viscous_burgers_full_2d_p1_modal_dg_state *dg_state, viscous_burgers_full_2d_p1_modal_dg_volume_integral *volume_integral);
  void (*y_volume_integral)(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
    const viscous_burgers_full_2d_p1_modal_dg_state *dg_state, viscous_burgers_full_2d_p1_modal_dg_volume_integral *volume_integral);
} viscous_burgers_full_2d_p1_modal_dg_volume_integrals_2D;

static inline void
viscous_burgers_full_2d_p1_modal_dg_x_volume_integral(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
  const viscous_burgers_full_2d_p1_modal_dg_state *dg_state, viscous_burgers_full_2d_p1_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double expr1 = (1.0 / sqrt(3.0));
  double expr2 = (expr1 * f_1);
  double expr3 = (f_0 - expr2);
  double expr4 = (expr1 * f_2);
  double expr5 = ((1.0 / 3.0) * f_3);
  double expr6 = ((expr3 - expr4) + expr5);
  double expr7 = (0.5 * (expr6 * expr6));
  double expr8 = (((f_0 - expr4) + expr2) - expr5);
  double expr9 = (0.5 * (expr8 * expr8));
  double expr10 = (expr7 + expr9);
  double expr11 = ((expr3 + expr4) - expr5);
  double expr12 = (0.5 * (expr11 * expr11));
  double expr13 = (((f_0 + expr2) + expr4) + expr5);
  double expr14 = (0.5 * (expr13 * expr13));
  double expr15 = ((expr10 + expr12) + expr14);

  volume_integral->dg_volume_integral_f_0 = 0.0;
  volume_integral->dg_volume_integral_f_1 = expr15;
  volume_integral->dg_volume_integral_f_2 = 0.0;
  volume_integral->dg_volume_integral_f_3 = (expr1 * ((expr12 + expr14) - expr10));
}

static inline void
viscous_burgers_full_2d_p1_modal_dg_y_volume_integral(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_parameters *P,
  const viscous_burgers_full_2d_p1_modal_dg_state *dg_state, viscous_burgers_full_2d_p1_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double expr1 = (1.0 / sqrt(3.0));
  double expr2 = (expr1 * f_1);
  double expr3 = (f_0 - expr2);
  double expr4 = (expr1 * f_2);
  double expr5 = ((1.0 / 3.0) * f_3);
  double expr6 = ((expr3 - expr4) + expr5);
  double expr7 = (0.5 * (expr6 * expr6));
  double expr8 = (((f_0 - expr4) + expr2) - expr5);
  double expr9 = (0.5 * (expr8 * expr8));
  double expr10 = (expr7 + expr9);
  double expr11 = ((expr3 + expr4) - expr5);
  double expr12 = (0.5 * (expr11 * expr11));
  double expr13 = (((f_0 + expr2) + expr4) + expr5);
  double expr14 = (0.5 * (expr13 * expr13));
  double expr15 = ((expr10 + expr12) + expr14);

  volume_integral->dg_volume_integral_f_0 = 0.0;
  volume_integral->dg_volume_integral_f_1 = 0.0;
  volume_integral->dg_volume_integral_f_2 = expr15;
  volume_integral->dg_volume_integral_f_3 = (expr1 * ((expr9 + expr14) - (expr7 + expr12)));
}

static inline viscous_burgers_full_2d_p1_modal_dg_volume_integrals_2D
create_volume_integrals()
{
  viscous_burgers_full_2d_p1_modal_dg_volume_integrals_2D volume_integrals;

  volume_integrals.x_volume_integral = viscous_burgers_full_2d_p1_modal_dg_x_volume_integral;
  volume_integrals.y_volume_integral = viscous_burgers_full_2d_p1_modal_dg_y_volume_integral;

  return volume_integrals;
}

static inline void
viscous_burgers_full_2d_p1_modal_dg_evaluate_reference(const double xi, const double eta, const viscous_burgers_full_2d_p1_modal_dg_state *dg_state,
    viscous_burgers_full_2d_state *U_eval)
{
  viscous_burgers_full_2d_p1_modal_dg_basis x_basis;
  viscous_burgers_full_2d_p1_modal_dg_x_basis(xi, &x_basis);
  viscous_burgers_full_2d_p1_modal_dg_basis y_basis;
  viscous_burgers_full_2d_p1_modal_dg_y_basis(eta, &y_basis);

  U_eval->f = 
    (dg_state->dg_state_f_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_f_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_f_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_f_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);
}

static inline void
viscous_burgers_full_2d_p1_modal_dg_evaluate(const viscous_burgers_full_2d_coordinates *C_L, const viscous_burgers_full_2d_coordinates *C,
  const viscous_burgers_full_2d_coordinates *C_R, const viscous_burgers_full_2d_p1_modal_dg_state *dg_state,
  viscous_burgers_full_2d_state *U_eval)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;

  double xi = ((2.0 * x) - x_L - x_R) / (x_R - x_L);
  double eta = ((2.0 * y) - y_L - y_R) / (y_R - y_L);

  viscous_burgers_full_2d_p1_modal_dg_evaluate_reference(xi, eta, dg_state, U_eval);
}

typedef struct {
  double stage_f;
} viscous_burgers_full_2d_ssp_rk3_stage;

typedef struct {
  viscous_burgers_full_2d_ssp_rk3_stage stage1;
  viscous_burgers_full_2d_ssp_rk3_stage stage2;
  viscous_burgers_full_2d_ssp_rk3_stage stage3;
} viscous_burgers_full_2d_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const viscous_burgers_full_2d_coordinates *C0, const viscous_burgers_full_2d_coordinates *C1,
    const viscous_burgers_full_2d_coordinates *C2, const viscous_burgers_full_2d_state *U0, const viscous_burgers_full_2d_state *U1,
    const viscous_burgers_full_2d_state *U2, const viscous_burgers_full_2d_state *U0_RHS, const viscous_burgers_full_2d_state *U1_RHS,
    const viscous_burgers_full_2d_state *U2_RHS, const viscous_burgers_full_2d_parameters *P, const double dt,
    viscous_burgers_full_2d_ssp_rk3_stage_family *stage_family);
  void (*y_stage_family)(const viscous_burgers_full_2d_coordinates *C0, const viscous_burgers_full_2d_coordinates *C1,
    const viscous_burgers_full_2d_coordinates *C2, const viscous_burgers_full_2d_state *U0, const viscous_burgers_full_2d_state *U1,
    const viscous_burgers_full_2d_state *U2, const viscous_burgers_full_2d_state *U0_RHS, const viscous_burgers_full_2d_state *U1_RHS,
    const viscous_burgers_full_2d_state *U2_RHS, const viscous_burgers_full_2d_parameters *P, const double dt,
    viscous_burgers_full_2d_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const viscous_burgers_full_2d_coordinates *C0, const viscous_burgers_full_2d_coordinates *C1,
    const viscous_burgers_full_2d_coordinates *C2, const viscous_burgers_full_2d_state *U0, const viscous_burgers_full_2d_state *U1,
    const viscous_burgers_full_2d_state *U2, const viscous_burgers_full_2d_state *U0_RHS, const viscous_burgers_full_2d_state *U1_RHS,
    const viscous_burgers_full_2d_state *U2_RHS, const viscous_burgers_full_2d_parameters *P, const double dt,
    viscous_burgers_full_2d_ssp_rk3_stage_family *stage_family);
} viscous_burgers_full_2d_ssp_rk3_stages_2D;

static inline void
viscous_burgers_full_2d_ssp_rk3_x_stage_family(const viscous_burgers_full_2d_coordinates *C0, const viscous_burgers_full_2d_coordinates *C1,
  const viscous_burgers_full_2d_coordinates *C2, const viscous_burgers_full_2d_state *U0, const viscous_burgers_full_2d_state *U1,
  const viscous_burgers_full_2d_state *U2, const viscous_burgers_full_2d_state *U0_RHS, const viscous_burgers_full_2d_state *U1_RHS,
  const viscous_burgers_full_2d_state *U2_RHS, const viscous_burgers_full_2d_parameters *P, const double dt,
  viscous_burgers_full_2d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double f0 = U0->f;
  double f1 = U1->f;
  double f2 = U2->f;
  double f0_rhs = U0_RHS->f;
  double f1_rhs = U1_RHS->f;
  double f2_rhs = U2_RHS->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;

  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
}

static inline void
viscous_burgers_full_2d_ssp_rk3_y_stage_family(const viscous_burgers_full_2d_coordinates *C0, const viscous_burgers_full_2d_coordinates *C1,
  const viscous_burgers_full_2d_coordinates *C2, const viscous_burgers_full_2d_state *U0, const viscous_burgers_full_2d_state *U1,
  const viscous_burgers_full_2d_state *U2, const viscous_burgers_full_2d_state *U0_RHS, const viscous_burgers_full_2d_state *U1_RHS,
  const viscous_burgers_full_2d_state *U2_RHS, const viscous_burgers_full_2d_parameters *P, const double dt,
  viscous_burgers_full_2d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double f0 = U0->f;
  double f1 = U1->f;
  double f2 = U2->f;
  double f0_rhs = U0_RHS->f;
  double f1_rhs = U1_RHS->f;
  double f2_rhs = U2_RHS->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;

  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
}

static inline void
viscous_burgers_full_2d_ssp_rk3_source_stage_family(const viscous_burgers_full_2d_coordinates *C0, const viscous_burgers_full_2d_coordinates *C1,
  const viscous_burgers_full_2d_coordinates *C2, const viscous_burgers_full_2d_state *U0, const viscous_burgers_full_2d_state *U1,
  const viscous_burgers_full_2d_state *U2, const viscous_burgers_full_2d_state *U0_RHS, const viscous_burgers_full_2d_state *U1_RHS,
  const viscous_burgers_full_2d_state *U2_RHS, const viscous_burgers_full_2d_parameters *P, const double dt,
  viscous_burgers_full_2d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double f0 = U0->f;
  double f1 = U1->f;
  double f2 = U2->f;
  double f0_rhs = U0_RHS->f;
  double f1_rhs = U1_RHS->f;
  double f2_rhs = U2_RHS->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;

  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
}

static inline viscous_burgers_full_2d_ssp_rk3_stages_2D
create_stages()
{
  viscous_burgers_full_2d_ssp_rk3_stages_2D stages;

  stages.x_stage_family = viscous_burgers_full_2d_ssp_rk3_x_stage_family;
  stages.y_stage_family = viscous_burgers_full_2d_ssp_rk3_y_stage_family;
  stages.source_stage_family = viscous_burgers_full_2d_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
viscous_burgers_full_2d_ssp_rk3_x_stages_consistent(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_state *U,
  const viscous_burgers_full_2d_state *U_RHS, const viscous_burgers_full_2d_parameters *P)
{
  viscous_burgers_full_2d_ssp_rk3_stage_family stage_family;
  viscous_burgers_full_2d_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;

  double f = U->f;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8));
}

static inline bool
viscous_burgers_full_2d_ssp_rk3_y_stages_consistent(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_state *U,
  const viscous_burgers_full_2d_state *U_RHS, const viscous_burgers_full_2d_parameters *P)
{
  viscous_burgers_full_2d_ssp_rk3_stage_family stage_family;
  viscous_burgers_full_2d_ssp_rk3_y_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;

  double f = U->f;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8));
}

static inline bool
viscous_burgers_full_2d_ssp_rk3_source_stages_consistent(const viscous_burgers_full_2d_coordinates *C, const viscous_burgers_full_2d_state *U,
  const viscous_burgers_full_2d_state *U_RHS, const viscous_burgers_full_2d_parameters *P)
{
  viscous_burgers_full_2d_ssp_rk3_stage_family stage_family;
  viscous_burgers_full_2d_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;

  double f = U->f;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8));
}

typedef struct {
  double interface_f;
} viscous_burgers_full_2d_centered_diffusion_interface_state;

typedef struct {
  void (*x_interface_state)(const viscous_burgers_full_2d_coordinates *C_Lx, const viscous_burgers_full_2d_coordinates *C_Rx,
    const viscous_burgers_full_2d_state *U_Lx, const viscous_burgers_full_2d_state *U_Rx,
    const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_centered_diffusion_interface_state *interface_state);
  void (*y_interface_state)(const viscous_burgers_full_2d_coordinates *C_Ly, const viscous_burgers_full_2d_coordinates *C_Ry,
    const viscous_burgers_full_2d_state *U_Ly, const viscous_burgers_full_2d_state *U_Ry,
    const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_centered_diffusion_interface_state *interface_state);
} viscous_burgers_full_2d_centered_diffusion_interface_states_2D;

static inline void
viscous_burgers_full_2d_centered_diffusion_x_interface_state(const viscous_burgers_full_2d_coordinates *C_Lx, const viscous_burgers_full_2d_coordinates *C_Rx,
  const viscous_burgers_full_2d_state *U_Lx, const viscous_burgers_full_2d_state *U_Rx,
  const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_centered_diffusion_interface_state *interface_state)
{
  double x_Lx = C_Lx->x;
  double x_Rx = C_Rx->x;
  double y_Lx = C_Lx->y;
  double y_Rx = C_Rx->y;
  double f_Lx = U_Lx->f;
  double f_Rx = U_Rx->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;

  interface_state->interface_f = (0.5 * (f_Lx + f_Rx));
}

static inline void
viscous_burgers_full_2d_centered_diffusion_y_interface_state(const viscous_burgers_full_2d_coordinates *C_Ly, const viscous_burgers_full_2d_coordinates *C_Ry,
  const viscous_burgers_full_2d_state *U_Ly, const viscous_burgers_full_2d_state *U_Ry,
  const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_centered_diffusion_interface_state *interface_state)
{
  double x_Ly = C_Ly->x;
  double x_Ry = C_Ry->x;
  double y_Ly = C_Ly->y;
  double y_Ry = C_Ry->y;
  double f_Ly = U_Ly->f;
  double f_Ry = U_Ry->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;

  interface_state->interface_f = (0.5 * (f_Ly + f_Ry));
}

static inline viscous_burgers_full_2d_centered_diffusion_interface_states_2D
create_interface_states()
{
  viscous_burgers_full_2d_centered_diffusion_interface_states_2D interface_states;

  interface_states.x_interface_state = viscous_burgers_full_2d_centered_diffusion_x_interface_state;
  interface_states.y_interface_state = viscous_burgers_full_2d_centered_diffusion_y_interface_state;
  
  return interface_states;
}

typedef struct {
  double interface_f_x;
  double interface_f_y;
} viscous_burgers_full_2d_centered_diffusion_interface_gradient;

typedef struct {
  void (*x_interface_gradient)(const viscous_burgers_full_2d_coordinates *C_Lx, const viscous_burgers_full_2d_coordinates *C_Rx,
    const viscous_burgers_full_2d_state *U_Lx, const viscous_burgers_full_2d_state *U_Rx,
    const viscous_burgers_full_2d_coordinates *C_Lx_Ly, const viscous_burgers_full_2d_coordinates *C_Lx_Ry,
    const viscous_burgers_full_2d_coordinates *C_Rx_Ly, const viscous_burgers_full_2d_coordinates *C_Rx_Ry,
    const viscous_burgers_full_2d_state *U_Lx_Ly, const viscous_burgers_full_2d_state *U_Lx_Ry,
    const viscous_burgers_full_2d_state *U_Rx_Ly, const viscous_burgers_full_2d_state *U_Rx_Ry,
    const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_centered_diffusion_interface_gradient *interface_gradient);
  void (*y_interface_gradient)(const viscous_burgers_full_2d_coordinates *C_Ly_Lx, const viscous_burgers_full_2d_coordinates *C_Ly_Rx,
    const viscous_burgers_full_2d_coordinates *C_Ry_Lx, const viscous_burgers_full_2d_coordinates *C_Ry_Rx,
    const viscous_burgers_full_2d_state *U_Ly_Lx, const viscous_burgers_full_2d_state *U_Ly_Rx,
    const viscous_burgers_full_2d_state *U_Ry_Lx, const viscous_burgers_full_2d_state *U_Ry_Rx,
    const viscous_burgers_full_2d_coordinates *C_Ly, const viscous_burgers_full_2d_coordinates *C_Ry,
    const viscous_burgers_full_2d_state *U_Ly, const viscous_burgers_full_2d_state *U_Ry,
    const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_centered_diffusion_interface_gradient *interface_gradient);
} viscous_burgers_full_2d_centered_diffusion_interface_gradients_2D;

static inline void
viscous_burgers_full_2d_centered_diffusion_x_interface_gradient(const viscous_burgers_full_2d_coordinates *C_Lx, const viscous_burgers_full_2d_coordinates *C_Rx,
  const viscous_burgers_full_2d_state *U_Lx, const viscous_burgers_full_2d_state *U_Rx,
  const viscous_burgers_full_2d_coordinates *C_Lx_Ly, const viscous_burgers_full_2d_coordinates *C_Lx_Ry,
  const viscous_burgers_full_2d_coordinates *C_Rx_Ly, const viscous_burgers_full_2d_coordinates *C_Rx_Ry,
  const viscous_burgers_full_2d_state *U_Lx_Ly, const viscous_burgers_full_2d_state *U_Lx_Ry,
  const viscous_burgers_full_2d_state *U_Rx_Ly, const viscous_burgers_full_2d_state *U_Rx_Ry,
  const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_centered_diffusion_interface_gradient *interface_gradient)
{
  double x_Lx = C_Lx->x;
  double x_Rx = C_Rx->x;
  double y_Lx_Ly = C_Lx_Ly->y;
  double y_Lx_Ry = C_Lx_Ry->y;
  double y_Rx_Ly = C_Rx_Ly->y;
  double y_Rx_Ry = C_Rx_Ry->y;

  double f_Lx = U_Lx->f;
  double f_Rx = U_Rx->f;
  double f_Lx_Ly = U_Lx_Ly->f;
  double f_Lx_Ry = U_Lx_Ry->f;
  double f_Rx_Ly = U_Rx_Ly->f;
  double f_Rx_Ry = U_Rx_Ry->f;

  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;

  interface_gradient->interface_f_x = ((f_Rx - f_Lx) / (x_Rx - x_Lx));

  interface_gradient->interface_f_y = (0.5 * (((f_Lx_Ry - f_Lx_Ly) / (y_Lx_Ry - y_Lx_Ly)) + ((f_Rx_Ry - f_Rx_Ly) /
    (y_Rx_Ry - y_Rx_Ly))));
}

static inline void
viscous_burgers_full_2d_centered_diffusion_y_interface_gradient(const viscous_burgers_full_2d_coordinates *C_Ly_Lx, const viscous_burgers_full_2d_coordinates *C_Ly_Rx,
  const viscous_burgers_full_2d_coordinates *C_Ry_Lx, const viscous_burgers_full_2d_coordinates *C_Ry_Rx,
  const viscous_burgers_full_2d_state *U_Ly_Lx, const viscous_burgers_full_2d_state *U_Ly_Rx,
  const viscous_burgers_full_2d_state *U_Ry_Lx, const viscous_burgers_full_2d_state *U_Ry_Rx,
  const viscous_burgers_full_2d_coordinates *C_Ly, const viscous_burgers_full_2d_coordinates *C_Ry,
  const viscous_burgers_full_2d_state *U_Ly, const viscous_burgers_full_2d_state *U_Ry,
  const viscous_burgers_full_2d_parameters *P, viscous_burgers_full_2d_centered_diffusion_interface_gradient *interface_gradient)
{
  double x_Ly_Lx = C_Ly_Lx->x;
  double x_Ly_Rx = C_Ly_Rx->x;
  double x_Ry_Lx = C_Ry_Lx->x;
  double x_Ry_Rx = C_Ry_Rx->x;
  double y_Ly = C_Ly->y;
  double y_Ry = C_Ry->y;

  double f_Ly_Lx = U_Ly_Lx->f;
  double f_Ly_Rx = U_Ly_Rx->f;
  double f_Ry_Lx = U_Ry_Lx->f;
  double f_Ry_Rx = U_Ry_Rx->f;
  double f_Ly = U_Ly->f;
  double f_Ry = U_Ry->f;

  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;

  interface_gradient->interface_f_x = (0.5 * (((f_Ly_Rx - f_Ly_Lx) / (x_Ly_Rx - x_Ly_Lx)) + ((f_Ry_Rx - f_Ry_Lx) /
    (x_Ry_Rx - x_Ry_Lx))));

  interface_gradient->interface_f_y = ((f_Ry - f_Ly) / (y_Ry - y_Ly));
}

static inline viscous_burgers_full_2d_centered_diffusion_interface_gradients_2D
create_interface_gradients()
{
  viscous_burgers_full_2d_centered_diffusion_interface_gradients_2D interface_gradients;

  interface_gradients.x_interface_gradient = viscous_burgers_full_2d_centered_diffusion_x_interface_gradient;
  interface_gradients.y_interface_gradient = viscous_burgers_full_2d_centered_diffusion_y_interface_gradient;
  
  return interface_gradients;
}

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                    