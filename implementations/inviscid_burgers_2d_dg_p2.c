#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double y;
} inviscid_burgers_2d_coordinates;

typedef struct {
  double f;
} inviscid_burgers_2d_state;

static inline bool
inviscid_burgers_2d_state_valid(const inviscid_burgers_2d_state *U)
{
  double f = U->f;
  
  return true;
}

typedef struct {

} inviscid_burgers_2d_parameters;

static inline bool
inviscid_burgers_2d_parameters_valid(const inviscid_burgers_2d_parameters *P)
{


  return true;
}

typedef struct {
  double flux_f;
} inviscid_burgers_2d_flux;

typedef struct {
  void (*x_flux)(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
    const inviscid_burgers_2d_state *U, inviscid_burgers_2d_flux *flux);
  void (*y_flux)(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
    const inviscid_burgers_2d_state *U, inviscid_burgers_2d_flux *flux);
} inviscid_burgers_2d_fluxes_2D;

static inline void
inviscid_burgers_2d_x_flux(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
  const inviscid_burgers_2d_state *U, inviscid_burgers_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;

  double f = U->f;

  flux->flux_f = (0.5 * f * f);
}

static inline void
inviscid_burgers_2d_y_flux(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
  const inviscid_burgers_2d_state *U, inviscid_burgers_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;

  double f = U->f;

  flux->flux_f = (0.5 * f * f);
}

static inline inviscid_burgers_2d_fluxes_2D
create_fluxes()
{
  inviscid_burgers_2d_fluxes_2D fluxes;

  fluxes.x_flux = inviscid_burgers_2d_x_flux;
  fluxes.y_flux = inviscid_burgers_2d_y_flux;
  
  return fluxes;
}

typedef struct {
  double mu1;
} inviscid_burgers_2d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
    const inviscid_burgers_2d_state *U, inviscid_burgers_2d_wavespeed *wavespeed);
  void (*y_wavespeed)(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
    const inviscid_burgers_2d_state *U, inviscid_burgers_2d_wavespeed *wavespeed);
} inviscid_burgers_2d_wavespeed_estimate_2D;

static inline void
inviscid_burgers_2d_x_wavespeed(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
  const inviscid_burgers_2d_state *U, inviscid_burgers_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;

  double f = U->f;

  wavespeed->mu1 = f;
}

static inline void
inviscid_burgers_2d_y_wavespeed(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
  const inviscid_burgers_2d_state *U, inviscid_burgers_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;

  double f = U->f;

  wavespeed->mu1 = f;
}

static inline inviscid_burgers_2d_wavespeed_estimate_2D
create_wavespeeds()
{
  inviscid_burgers_2d_wavespeed_estimate_2D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = inviscid_burgers_2d_x_wavespeed;
  wavespeed_estimate.y_wavespeed = inviscid_burgers_2d_y_wavespeed;
  
  return wavespeed_estimate;
}

typedef struct {
  double f_x;
  double f_y;
} inviscid_burgers_2d_gradient;

typedef struct {
  double diffusive_flux_f;
} inviscid_burgers_2d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
    const inviscid_burgers_2d_state *U, inviscid_burgers_2d_gradient *DU, inviscid_burgers_2d_diffusive_flux *flux);
  void (*y_diffusive_flux)(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
    const inviscid_burgers_2d_state *U, inviscid_burgers_2d_gradient *DU, inviscid_burgers_2d_diffusive_flux *flux);
} inviscid_burgers_2d_diffusive_fluxes_2D;

static inline void
inviscid_burgers_2d_x_diffusive_flux(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
  const inviscid_burgers_2d_state *U, inviscid_burgers_2d_gradient *DU, inviscid_burgers_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;

  double f = U->f;
  double f_x = DU->f_x;
  double f_y = DU->f_y;

  diffusive_flux->diffusive_flux_f = 0.0;
}

static inline void
inviscid_burgers_2d_y_diffusive_flux(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
  const inviscid_burgers_2d_state *U, inviscid_burgers_2d_gradient *DU, inviscid_burgers_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;

  double f = U->f;
  double f_x = DU->f_x;
  double f_y = DU->f_y;

  diffusive_flux->diffusive_flux_f = 0.0;
}

static inline inviscid_burgers_2d_diffusive_fluxes_2D
create_diffusive_fluxes()
{
  inviscid_burgers_2d_diffusive_fluxes_2D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = inviscid_burgers_2d_x_diffusive_flux;
  diffusive_fluxes.y_diffusive_flux = inviscid_burgers_2d_y_diffusive_flux;
  
  return diffusive_fluxes;
}

typedef struct {
  double wave_f;
} inviscid_burgers_2d_p2_dg_wave;

typedef struct {
  inviscid_burgers_2d_p2_dg_wave wave1;
  inviscid_burgers_2d_p2_dg_wave wave2;
} inviscid_burgers_2d_p2_dg_wave_family;

typedef struct {
  void (*x_wave_family)(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
    const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R,
    const inviscid_burgers_2d_parameters *P, inviscid_burgers_2d_p2_dg_wave_family *wave_family);
  void (*y_wave_family)(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
    const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R,
    const inviscid_burgers_2d_parameters *P, inviscid_burgers_2d_p2_dg_wave_family *wave_family);
} inviscid_burgers_2d_p2_dg_waves_2D;

static inline void
inviscid_burgers_2d_p2_dg_x_wave_family(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
  const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R,
  const inviscid_burgers_2d_parameters *P, inviscid_burgers_2d_p2_dg_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double f_L = U_L->f;
  double f_R = U_R->f;


  wave_family->wave1.wave_f = (0.5 * ((f_R - f_L) - (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L),
    fabs(f_R)))));

  wave_family->wave2.wave_f = (0.5 * ((f_R - f_L) + (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L),
    fabs(f_R)))));
}

static inline void
inviscid_burgers_2d_p2_dg_y_wave_family(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
  const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R,
  const inviscid_burgers_2d_parameters *P, inviscid_burgers_2d_p2_dg_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double f_L = U_L->f;
  double f_R = U_R->f;


  wave_family->wave1.wave_f = (0.5 * ((f_R - f_L) - (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L),
    fabs(f_R)))));

  wave_family->wave2.wave_f = (0.5 * ((f_R - f_L) + (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L),
    fabs(f_R)))));
}

static inline inviscid_burgers_2d_p2_dg_waves_2D
create_waves()
{
  inviscid_burgers_2d_p2_dg_waves_2D waves;

  waves.x_wave_family = inviscid_burgers_2d_p2_dg_x_wave_family;
  waves.y_wave_family = inviscid_burgers_2d_p2_dg_y_wave_family;
  
  return waves;
}

static inline bool
inviscid_burgers_2d_p2_dg_x_waves_consistent(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_state *U,
  const inviscid_burgers_2d_parameters *P)
{
  inviscid_burgers_2d_p2_dg_wave_family wave_family;
  inviscid_burgers_2d_p2_dg_x_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8));
}

static inline bool
inviscid_burgers_2d_p2_dg_y_waves_consistent(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_state *U,
  const inviscid_burgers_2d_parameters *P)
{
  inviscid_burgers_2d_p2_dg_wave_family wave_family;
  inviscid_burgers_2d_p2_dg_y_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8));
}

static inline bool
inviscid_burgers_2d_p2_dg_x_waves_valid(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
  const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R, const inviscid_burgers_2d_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;

  double f_jump = f_R - f_L;

  inviscid_burgers_2d_p2_dg_wave_family wave_family;
  inviscid_burgers_2d_p2_dg_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8);
}

static inline bool
inviscid_burgers_2d_p2_dg_y_waves_valid(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
  const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R, const inviscid_burgers_2d_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;

  double f_jump = f_R - f_L;

  inviscid_burgers_2d_p2_dg_wave_family wave_family;
  inviscid_burgers_2d_p2_dg_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8);
}

typedef struct {
  double speed1;
  double speed2;
} inviscid_burgers_2d_p2_dg_speed_family;

typedef struct {
  void (*x_speed_family)(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
    const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R,
    const inviscid_burgers_2d_parameters *P, inviscid_burgers_2d_p2_dg_speed_family *speed_family);
  void (*y_speed_family)(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
    const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R,
    const inviscid_burgers_2d_parameters *P, inviscid_burgers_2d_p2_dg_speed_family *speed_family);
} inviscid_burgers_2d_p2_dg_speeds_2D;

static inline void
inviscid_burgers_2d_p2_dg_x_speed_family(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
  const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R,
  const inviscid_burgers_2d_parameters *P, inviscid_burgers_2d_p2_dg_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double f_L = U_L->f;
  double f_R = U_R->f;


  speed_family->speed1 = -(fmax(fabs(f_L), fabs(f_R)));
  speed_family->speed2 = fmax(fabs(f_L), fabs(f_R));
}

static inline void
inviscid_burgers_2d_p2_dg_y_speed_family(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
  const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R,
  const inviscid_burgers_2d_parameters *P, inviscid_burgers_2d_p2_dg_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double f_L = U_L->f;
  double f_R = U_R->f;


  speed_family->speed1 = -(fmax(fabs(f_L), fabs(f_R)));
  speed_family->speed2 = fmax(fabs(f_L), fabs(f_R));
}

static inline inviscid_burgers_2d_p2_dg_speeds_2D
create_speeds()
{
  inviscid_burgers_2d_p2_dg_speeds_2D speeds;

  speeds.x_speed_family = inviscid_burgers_2d_p2_dg_x_speed_family;
  speeds.y_speed_family = inviscid_burgers_2d_p2_dg_y_speed_family;

  return speeds;
}

typedef struct {
  double fluctuation_f;
} inviscid_burgers_2d_p2_dg_fluctuation;

typedef struct {
  void (*x_fluctuation)(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
    const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R,
    const inviscid_burgers_2d_parameters *P, inviscid_burgers_2d_p2_dg_fluctuation *fluctuation);
  void (*y_fluctuation)(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
    const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R,
    const inviscid_burgers_2d_parameters *P, inviscid_burgers_2d_p2_dg_fluctuation *fluctuation);
} inviscid_burgers_2d_p2_dg_fluctuations_2D;

static inline void
inviscid_burgers_2d_p2_dg_x_left_fluctuation(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
  const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R,
  const inviscid_burgers_2d_parameters *P, inviscid_burgers_2d_p2_dg_fluctuation *left_fluctuation)
{
  inviscid_burgers_2d_p2_dg_wave_family wave_family;
  inviscid_burgers_2d_p2_dg_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  inviscid_burgers_2d_p2_dg_speed_family speed_family;
  inviscid_burgers_2d_p2_dg_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));
}

static inline void
inviscid_burgers_2d_p2_dg_y_left_fluctuation(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
  const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R,
  const inviscid_burgers_2d_parameters *P, inviscid_burgers_2d_p2_dg_fluctuation *left_fluctuation)
{
  inviscid_burgers_2d_p2_dg_wave_family wave_family;
  inviscid_burgers_2d_p2_dg_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  inviscid_burgers_2d_p2_dg_speed_family speed_family;
  inviscid_burgers_2d_p2_dg_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));
}

static inline void
inviscid_burgers_2d_p2_dg_x_right_fluctuation(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
  const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R,
  const inviscid_burgers_2d_parameters *P, inviscid_burgers_2d_p2_dg_fluctuation *right_fluctuation)
{
  inviscid_burgers_2d_p2_dg_wave_family wave_family;
  inviscid_burgers_2d_p2_dg_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  inviscid_burgers_2d_p2_dg_speed_family speed_family;
  inviscid_burgers_2d_p2_dg_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));
}

static inline void
inviscid_burgers_2d_p2_dg_y_right_fluctuation(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
  const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R,
  const inviscid_burgers_2d_parameters *P, inviscid_burgers_2d_p2_dg_fluctuation *right_fluctuation)
{
  inviscid_burgers_2d_p2_dg_wave_family wave_family;
  inviscid_burgers_2d_p2_dg_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  inviscid_burgers_2d_p2_dg_speed_family speed_family;
  inviscid_burgers_2d_p2_dg_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));
}

static inline inviscid_burgers_2d_p2_dg_fluctuations_2D
create_left_fluctuations()
{
  inviscid_burgers_2d_p2_dg_fluctuations_2D left_fluctuations;

  left_fluctuations.x_fluctuation = inviscid_burgers_2d_p2_dg_x_left_fluctuation;
  left_fluctuations.y_fluctuation = inviscid_burgers_2d_p2_dg_y_left_fluctuation;

  return left_fluctuations;
}

static inline inviscid_burgers_2d_p2_dg_fluctuations_2D
create_right_fluctuations()
{
  inviscid_burgers_2d_p2_dg_fluctuations_2D right_fluctuations;

  right_fluctuations.x_fluctuation = inviscid_burgers_2d_p2_dg_x_right_fluctuation;
  right_fluctuations.y_fluctuation = inviscid_burgers_2d_p2_dg_y_right_fluctuation;

  return right_fluctuations;
}

static inline bool
inviscid_burgers_2d_p2_dg_x_left_fluctuations_consistent(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_state *U,
  const inviscid_burgers_2d_parameters *P)
{
  inviscid_burgers_2d_p2_dg_fluctuation left_fluctuation;
  inviscid_burgers_2d_p2_dg_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;

  return ((fabs(f_left_fluctuation) < 1.0e-8));
}

static inline bool
inviscid_burgers_2d_p2_dg_y_left_fluctuations_consistent(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_state *U,
  const inviscid_burgers_2d_parameters *P)
{
  inviscid_burgers_2d_p2_dg_fluctuation left_fluctuation;
  inviscid_burgers_2d_p2_dg_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;

  return ((fabs(f_left_fluctuation) < 1.0e-8));
}

static inline bool
inviscid_burgers_2d_p2_dg_x_right_fluctuations_consistent(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_state *U,
  const inviscid_burgers_2d_parameters *P)
{
  inviscid_burgers_2d_p2_dg_fluctuation right_fluctuation;
  inviscid_burgers_2d_p2_dg_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;

  return ((fabs(f_right_fluctuation) < 1.0e-8));
}

static inline bool
inviscid_burgers_2d_p2_dg_y_right_fluctuations_consistent(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_state *U,
  const inviscid_burgers_2d_parameters *P)
{
  inviscid_burgers_2d_p2_dg_fluctuation right_fluctuation;
  inviscid_burgers_2d_p2_dg_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;

  return ((fabs(f_right_fluctuation) < 1.0e-8));
}

static inline bool
inviscid_burgers_2d_p2_dg_x_fluctuations_valid(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
  const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R, const inviscid_burgers_2d_parameters *P)
{
  inviscid_burgers_2d_flux left_flux;
  inviscid_burgers_2d_x_flux(C_L, P, U_L, &left_flux);

  inviscid_burgers_2d_flux right_flux;
  inviscid_burgers_2d_x_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;

  inviscid_burgers_2d_p2_dg_fluctuation left_fluctuation;
  inviscid_burgers_2d_p2_dg_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  inviscid_burgers_2d_p2_dg_fluctuation right_fluctuation;
  inviscid_burgers_2d_p2_dg_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8);
}

static inline bool
inviscid_burgers_2d_p2_dg_y_fluctuations_valid(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C_R,
  const inviscid_burgers_2d_state *U_L, const inviscid_burgers_2d_state *U_R, const inviscid_burgers_2d_parameters *P)
{
  inviscid_burgers_2d_flux left_flux;
  inviscid_burgers_2d_y_flux(C_L, P, U_L, &left_flux);

  inviscid_burgers_2d_flux right_flux;
  inviscid_burgers_2d_y_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;

  inviscid_burgers_2d_p2_dg_fluctuation left_fluctuation;
  inviscid_burgers_2d_p2_dg_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  inviscid_burgers_2d_p2_dg_fluctuation right_fluctuation;
  inviscid_burgers_2d_p2_dg_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8);
}

typedef struct {
  double dg_state_f_0;
  double dg_state_f_1;
  double dg_state_f_2;
  double dg_state_f_3;
  double dg_state_f_4;
  double dg_state_f_5;
  double dg_state_f_6;
  double dg_state_f_7;
  double dg_state_f_8;
} inviscid_burgers_2d_p2_modal_dg_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
  double dg_basis_2;
} inviscid_burgers_2d_p2_modal_dg_basis;

typedef struct {
  void (*x_basis)(const double xi, inviscid_burgers_2d_p2_modal_dg_basis *basis);
  void (*y_basis)(const double eta, inviscid_burgers_2d_p2_modal_dg_basis *basis);
} inviscid_burgers_2d_p2_modal_dg_basis_2D;

static inline void
inviscid_burgers_2d_p2_modal_dg_x_basis(const double xi, inviscid_burgers_2d_p2_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
  basis->dg_basis_2 = (0.5 * ((3.0 * xi * xi) - 1.0));
}

static inline void
inviscid_burgers_2d_p2_modal_dg_y_basis(const double eta, inviscid_burgers_2d_p2_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = eta;
  basis->dg_basis_2 = (0.5 * ((3.0 * eta * eta) - 1.0));
}

static inline inviscid_burgers_2d_p2_modal_dg_basis_2D
create_basis()
{
  inviscid_burgers_2d_p2_modal_dg_basis_2D basis;

  basis.x_basis = inviscid_burgers_2d_p2_modal_dg_x_basis;
  basis.y_basis = inviscid_burgers_2d_p2_modal_dg_y_basis;

  return basis;
}

typedef struct {
  double dg_reconstruction_f;
} inviscid_burgers_2d_p2_modal_dg_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const double eta, const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
    const inviscid_burgers_2d_p2_modal_dg_state *dg_state, inviscid_burgers_2d_p2_modal_dg_reconstruction *dg_reconstruction);
  void (*y_dg_reconstruction)(const double xi, const double eta, const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
    const inviscid_burgers_2d_p2_modal_dg_state *dg_state, inviscid_burgers_2d_p2_modal_dg_reconstruction *dg_reconstruction);
} inviscid_burgers_2d_p2_modal_dg_reconstruction_2D;

static inline void
inviscid_burgers_2d_p2_modal_dg_x_left_reconstruction(const double xi, const double eta, const inviscid_burgers_2d_coordinates *C,
  const inviscid_burgers_2d_parameters *P, const inviscid_burgers_2d_p2_modal_dg_state *dg_state,
  inviscid_burgers_2d_p2_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;

  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double f_4 = dg_state->dg_state_f_4;
  double f_5 = dg_state->dg_state_f_5;
  double f_6 = dg_state->dg_state_f_6;
  double f_7 = dg_state->dg_state_f_7;
  double f_8 = dg_state->dg_state_f_8;

  left_reconstruction->dg_reconstruction_f = (((f_0 - f_1) + f_2) + (eta * ((f_3 - f_4) + f_5)) + ((0.5 * ((3.0 * eta *
    eta) - 1.0)) * ((f_6 - f_7) + f_8)));
}

static inline void
inviscid_burgers_2d_p2_modal_dg_y_left_reconstruction(const double xi, const double eta, const inviscid_burgers_2d_coordinates *C,
  const inviscid_burgers_2d_parameters *P, const inviscid_burgers_2d_p2_modal_dg_state *dg_state,
  inviscid_burgers_2d_p2_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;

  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double f_4 = dg_state->dg_state_f_4;
  double f_5 = dg_state->dg_state_f_5;
  double f_6 = dg_state->dg_state_f_6;
  double f_7 = dg_state->dg_state_f_7;
  double f_8 = dg_state->dg_state_f_8;

  left_reconstruction->dg_reconstruction_f = (((f_0 - f_3) + f_6) + (xi * ((f_1 - f_4) + f_7)) + ((0.5 * ((3.0 * xi *
    xi) - 1.0)) * ((f_2 - f_5) + f_8)));
}

static inline void
inviscid_burgers_2d_p2_modal_dg_x_right_reconstruction(const double xi, const double eta, const inviscid_burgers_2d_coordinates *C,
  const inviscid_burgers_2d_parameters *P, const inviscid_burgers_2d_p2_modal_dg_state *dg_state,
  inviscid_burgers_2d_p2_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;

  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double f_4 = dg_state->dg_state_f_4;
  double f_5 = dg_state->dg_state_f_5;
  double f_6 = dg_state->dg_state_f_6;
  double f_7 = dg_state->dg_state_f_7;
  double f_8 = dg_state->dg_state_f_8;

  right_reconstruction->dg_reconstruction_f = (((f_0 + f_1) + f_2) + (eta * ((f_3 + f_4) + f_5)) + ((0.5 * ((3.0 * eta *
    eta) - 1.0)) * ((f_6 + f_7) + f_8)));
}

static inline void
inviscid_burgers_2d_p2_modal_dg_y_right_reconstruction(const double xi, const double eta, const inviscid_burgers_2d_coordinates *C,
  const inviscid_burgers_2d_parameters *P, const inviscid_burgers_2d_p2_modal_dg_state *dg_state,
  inviscid_burgers_2d_p2_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;

  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double f_4 = dg_state->dg_state_f_4;
  double f_5 = dg_state->dg_state_f_5;
  double f_6 = dg_state->dg_state_f_6;
  double f_7 = dg_state->dg_state_f_7;
  double f_8 = dg_state->dg_state_f_8;

  right_reconstruction->dg_reconstruction_f = (((f_0 + f_3) + f_6) + (xi * ((f_1 + f_4) + f_7)) + ((0.5 * ((3.0 * xi *
    xi) - 1.0)) * ((f_2 + f_5) + f_8)));
}

static inline inviscid_burgers_2d_p2_modal_dg_reconstruction_2D
create_left_reconstruction()
{
  inviscid_burgers_2d_p2_modal_dg_reconstruction_2D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = inviscid_burgers_2d_p2_modal_dg_x_left_reconstruction;
  left_reconstruction.y_dg_reconstruction = inviscid_burgers_2d_p2_modal_dg_y_left_reconstruction;

  return left_reconstruction;
}

static inline inviscid_burgers_2d_p2_modal_dg_reconstruction_2D
create_right_reconstruction()
{
  inviscid_burgers_2d_p2_modal_dg_reconstruction_2D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = inviscid_burgers_2d_p2_modal_dg_x_right_reconstruction;
  right_reconstruction.y_dg_reconstruction = inviscid_burgers_2d_p2_modal_dg_y_right_reconstruction;

  return right_reconstruction;
}

typedef struct {
  double dg_volume_integral_f_0;
  double dg_volume_integral_f_1;
  double dg_volume_integral_f_2;
  double dg_volume_integral_f_3;
  double dg_volume_integral_f_4;
  double dg_volume_integral_f_5;
  double dg_volume_integral_f_6;
  double dg_volume_integral_f_7;
  double dg_volume_integral_f_8;
} inviscid_burgers_2d_p2_modal_dg_volume_integral;

typedef struct {
  void (*x_volume_integral)(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
    const inviscid_burgers_2d_p2_modal_dg_state *dg_state, inviscid_burgers_2d_p2_modal_dg_volume_integral *volume_integral);
  void (*y_volume_integral)(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
    const inviscid_burgers_2d_p2_modal_dg_state *dg_state, inviscid_burgers_2d_p2_modal_dg_volume_integral *volume_integral);
} inviscid_burgers_2d_p2_modal_dg_volume_integrals_2D;

static inline void
inviscid_burgers_2d_p2_modal_dg_x_volume_integral(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
  const inviscid_burgers_2d_p2_modal_dg_state *dg_state, inviscid_burgers_2d_p2_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;

  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double f_4 = dg_state->dg_state_f_4;
  double f_5 = dg_state->dg_state_f_5;
  double f_6 = dg_state->dg_state_f_6;
  double f_7 = dg_state->dg_state_f_7;
  double f_8 = dg_state->dg_state_f_8;

  volume_integral->dg_volume_integral_f_0 = 0.0;
  volume_integral->dg_volume_integral_f_1 = ((((5.0 / 9.0) * ((((5.0 / 9.0) * (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) *
    f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 -
    (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 /
    5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8))))))) + ((8.0 / 9.0) * (0.5 * (((f_0 - (0.5 * f_2)) + (-(sqrt((3.0 / 5.0))) * (f_3 - (0.5 * f_5))) + (0.4 *
    (f_6 - (0.5 * f_8)))) * ((f_0 - (0.5 * f_2)) + (-(sqrt((3.0 / 5.0))) * (f_3 - (0.5 * f_5))) + (0.4 * (f_6 - (0.5 *
    f_8)))))))) + ((5.0 / 9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) *
    ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) *
    (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) +
    (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8))))))))) + ((8.0 / 9.0) * ((((5.0 / 9.0) *
    (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8))))))) + ((8.0 / 9.0) * (0.5 * (((f_0 - (0.5 * f_2)) - (0.5 * (f_6 - (0.5 * f_8)))) * ((f_0 - (0.5 * f_2)) -
    (0.5 * (f_6 - (0.5 * f_8)))))))) + ((5.0 / 9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5
    * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 *
    ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))))) + ((5.0 / 9.0) * ((((5.0 / 9.0) * (0.5 * ((((f_0 -
    (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5)))
    + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) +
    (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7))
    + (0.4 * f_8))))))) + ((8.0 / 9.0) * (0.5 * (((f_0 - (0.5 * f_2)) + (sqrt((3.0 / 5.0)) * (f_3 - (0.5 * f_5))) + (0.4
    * (f_6 - (0.5 * f_8)))) * ((f_0 - (0.5 * f_2)) + (sqrt((3.0 / 5.0)) * (f_3 - (0.5 * f_5))) + (0.4 * (f_6 - (0.5 *
    f_8)))))))) + ((5.0 / 9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3
    + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 +
    (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5)))
    + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8))))))))));
  volume_integral->dg_volume_integral_f_2 = ((((5.0 / 9.0) * (((5.0 / 3.0) * sqrt((5.0 / 3.0))) * ((0.5 * ((((f_0 +
    (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 *
    f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 *
    f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 /
    5.0)) * f_7)) + (0.4 * f_8)))))) - (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 /
    5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) *
    f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8))))))))) + ((8.0 / 9.0) * (((5.0 /
    3.0) * sqrt((5.0 / 3.0))) * ((0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 + (sqrt((3.0
    / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 + (sqrt((3.0 /
    5.0)) * f_7)) + (0.4 * f_8)))))) - (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 -
    (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 -
    (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))))) + ((5.0 / 9.0) * (((5.0 / 3.0) * sqrt((5.0 / 3.0))) * ((0.5 *
    ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4
    * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 *
    f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0))
    * f_7)) + (0.4 * f_8)))))) - (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3
    - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 -
    (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5)))
    + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8))))))))));
  volume_integral->dg_volume_integral_f_3 = 0.0;
  volume_integral->dg_volume_integral_f_4 = (((5.0 / 9.0) * sqrt((5.0 / 3.0))) * (((((5.0 / 9.0) * (0.5 * ((((f_0 -
    (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5)))
    + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) +
    (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7))
    + (0.4 * f_8))))))) + ((8.0 / 9.0) * (0.5 * (((f_0 - (0.5 * f_2)) + (sqrt((3.0 / 5.0)) * (f_3 - (0.5 * f_5))) + (0.4
    * (f_6 - (0.5 * f_8)))) * ((f_0 - (0.5 * f_2)) + (sqrt((3.0 / 5.0)) * (f_3 - (0.5 * f_5))) + (0.4 * (f_6 - (0.5 *
    f_8)))))))) + ((5.0 / 9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3
    + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 +
    (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5)))
    + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))) - ((((5.0 / 9.0) * (0.5 * ((((f_0 - (sqrt((3.0 /
    5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 *
    ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) +
    (-(sqrt((3.0 / 5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) *
    f_7)) + (0.4 * f_8))))))) + ((8.0 / 9.0) * (0.5 * (((f_0 - (0.5 * f_2)) + (-(sqrt((3.0 / 5.0))) * (f_3 - (0.5 *
    f_5))) + (0.4 * (f_6 - (0.5 * f_8)))) * ((f_0 - (0.5 * f_2)) + (-(sqrt((3.0 / 5.0))) * (f_3 - (0.5 * f_5))) + (0.4 *
    (f_6 - (0.5 * f_8)))))))) + ((5.0 / 9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0
    / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) *
    f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8))))))))));
  volume_integral->dg_volume_integral_f_5 = (((5.0 / 9.0) * sqrt((5.0 / 3.0))) * ((((5.0 / 3.0) * sqrt((5.0 / 3.0))) *
    ((0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) *
    f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) *
    f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 +
    (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))) - (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) +
    (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7))
    + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 /
    5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))) - (((5.0 / 3.0) *
    sqrt((5.0 / 3.0))) * ((0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 +
    (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 +
    (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 *
    f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))) - (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1))
    + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 -
    (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 /
    5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8))))))))));
  volume_integral->dg_volume_integral_f_6 = 0.0;
  volume_integral->dg_volume_integral_f_7 = ((((5.0 / 9.0) * (0.4 * ((((5.0 / 9.0) * (0.5 * ((((f_0 - (sqrt((3.0 / 5.0))
    * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 -
    (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 /
    5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8))))))) + ((8.0 / 9.0) * (0.5 * (((f_0 - (0.5 * f_2)) + (-(sqrt((3.0 / 5.0))) * (f_3 - (0.5 * f_5))) + (0.4 *
    (f_6 - (0.5 * f_8)))) * ((f_0 - (0.5 * f_2)) + (-(sqrt((3.0 / 5.0))) * (f_3 - (0.5 * f_5))) + (0.4 * (f_6 - (0.5 *
    f_8)))))))) + ((5.0 / 9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) *
    ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) *
    (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) +
    (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))))) + -(((8.0 / 9.0) * (0.5 * ((((5.0 /
    9.0) * (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4
    * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8))))))) + ((8.0 / 9.0) * (0.5 * (((f_0 - (0.5 * f_2)) - (0.5 * (f_6 - (0.5 * f_8)))) * ((f_0 - (0.5 * f_2)) -
    (0.5 * (f_6 - (0.5 * f_8)))))))) + ((5.0 / 9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5
    * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 *
    ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))))))) + ((5.0 / 9.0) * (0.4 * ((((5.0 / 9.0) * (0.5 * ((((f_0
    - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 *
    f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 *
    f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0))
    * f_7)) + (0.4 * f_8))))))) + ((8.0 / 9.0) * (0.5 * (((f_0 - (0.5 * f_2)) + (sqrt((3.0 / 5.0)) * (f_3 - (0.5 *
    f_5))) + (0.4 * (f_6 - (0.5 * f_8)))) * ((f_0 - (0.5 * f_2)) + (sqrt((3.0 / 5.0)) * (f_3 - (0.5 * f_5))) + (0.4 *
    (f_6 - (0.5 * f_8)))))))) + ((5.0 / 9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 /
    5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) *
    f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))))));
  volume_integral->dg_volume_integral_f_8 = ((((5.0 / 9.0) * (0.4 * (((5.0 / 3.0) * sqrt((5.0 / 3.0))) * ((0.5 * ((((f_0
    + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 *
    f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 *
    f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 /
    5.0)) * f_7)) + (0.4 * f_8)))))) - (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 /
    5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) *
    f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))))) + -(((8.0 / 9.0) * (0.5 *
    (((5.0 / 3.0) * sqrt((5.0 / 3.0))) * ((0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 +
    (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 +
    (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))) - (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 *
    ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 *
    ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))))))) + ((5.0 / 9.0) * (0.4 * (((5.0 / 3.0) * sqrt((5.0 /
    3.0))) * ((0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 /
    5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 /
    5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 *
    ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))) - (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) +
    (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7))
    + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 /
    5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))))));
}

static inline void
inviscid_burgers_2d_p2_modal_dg_y_volume_integral(const inviscid_burgers_2d_coordinates *C, const inviscid_burgers_2d_parameters *P,
  const inviscid_burgers_2d_p2_modal_dg_state *dg_state, inviscid_burgers_2d_p2_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;

  double f_0 = dg_state->dg_state_f_0;
  double f_1 = dg_state->dg_state_f_1;
  double f_2 = dg_state->dg_state_f_2;
  double f_3 = dg_state->dg_state_f_3;
  double f_4 = dg_state->dg_state_f_4;
  double f_5 = dg_state->dg_state_f_5;
  double f_6 = dg_state->dg_state_f_6;
  double f_7 = dg_state->dg_state_f_7;
  double f_8 = dg_state->dg_state_f_8;

  volume_integral->dg_volume_integral_f_0 = 0.0;
  volume_integral->dg_volume_integral_f_1 = 0.0;
  volume_integral->dg_volume_integral_f_2 = 0.0;
  volume_integral->dg_volume_integral_f_3 = ((((5.0 / 9.0) * ((((5.0 / 9.0) * (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) *
    f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 -
    (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 /
    5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8))))))) + ((8.0 / 9.0) * (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 - (sqrt((3.0 /
    5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 - (sqrt((3.0 /
    5.0)) * f_7)) + (0.4 * f_8)))))))) + ((5.0 / 9.0) * (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) +
    (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7))
    + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 /
    5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8))))))))) + ((8.0 / 9.0) *
    ((((5.0 / 9.0) * (0.5 * (((f_0 - (0.5 * f_2)) + (-(sqrt((3.0 / 5.0))) * (f_3 - (0.5 * f_5))) + (0.4 * (f_6 - (0.5 *
    f_8)))) * ((f_0 - (0.5 * f_2)) + (-(sqrt((3.0 / 5.0))) * (f_3 - (0.5 * f_5))) + (0.4 * (f_6 - (0.5 * f_8))))))) +
    ((8.0 / 9.0) * (0.5 * (((f_0 - (0.5 * f_2)) - (0.5 * (f_6 - (0.5 * f_8)))) * ((f_0 - (0.5 * f_2)) - (0.5 * (f_6 -
    (0.5 * f_8)))))))) + ((5.0 / 9.0) * (0.5 * (((f_0 - (0.5 * f_2)) + (sqrt((3.0 / 5.0)) * (f_3 - (0.5 * f_5))) + (0.4
    * (f_6 - (0.5 * f_8)))) * ((f_0 - (0.5 * f_2)) + (sqrt((3.0 / 5.0)) * (f_3 - (0.5 * f_5))) + (0.4 * (f_6 - (0.5 *
    f_8)))))))))) + ((5.0 / 9.0) * ((((5.0 / 9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) +
    (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) *
    f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 +
    (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8))))))) + ((8.0 /
    9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4
    * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8)))))))) + ((5.0 / 9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3
    + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 +
    (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5)))
    + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8))))))))));
  volume_integral->dg_volume_integral_f_4 = (((5.0 / 9.0) * sqrt((5.0 / 3.0))) * (((((5.0 / 9.0) * (0.5 * ((((f_0 +
    (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 *
    f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 *
    f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 /
    5.0)) * f_7)) + (0.4 * f_8))))))) + ((8.0 / 9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5
    * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 *
    ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))) + ((5.0 / 9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1))
    + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0
    / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 +
    (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))) -
    ((((5.0 / 9.0) * (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 -
    (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 -
    (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 *
    f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8))))))) + ((8.0 / 9.0) * (0.5 * ((((f_0 - (sqrt((3.0
    / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 /
    5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))) + ((5.0 / 9.0) * (0.5
    * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) +
    (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) +
    (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 /
    5.0)) * f_7)) + (0.4 * f_8))))))))));
  volume_integral->dg_volume_integral_f_5 = ((((5.0 / 9.0) * (0.4 * ((((5.0 / 9.0) * (0.5 * ((((f_0 - (sqrt((3.0 / 5.0))
    * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 -
    (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 /
    5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8))))))) + ((8.0 / 9.0) * (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 - (sqrt((3.0 /
    5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 - (sqrt((3.0 /
    5.0)) * f_7)) + (0.4 * f_8)))))))) + ((5.0 / 9.0) * (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) +
    (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7))
    + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 /
    5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))))) + -(((8.0 / 9.0) *
    (0.5 * ((((5.0 / 9.0) * (0.5 * (((f_0 - (0.5 * f_2)) + (-(sqrt((3.0 / 5.0))) * (f_3 - (0.5 * f_5))) + (0.4 * (f_6 -
    (0.5 * f_8)))) * ((f_0 - (0.5 * f_2)) + (-(sqrt((3.0 / 5.0))) * (f_3 - (0.5 * f_5))) + (0.4 * (f_6 - (0.5 *
    f_8))))))) + ((8.0 / 9.0) * (0.5 * (((f_0 - (0.5 * f_2)) - (0.5 * (f_6 - (0.5 * f_8)))) * ((f_0 - (0.5 * f_2)) -
    (0.5 * (f_6 - (0.5 * f_8)))))))) + ((5.0 / 9.0) * (0.5 * (((f_0 - (0.5 * f_2)) + (sqrt((3.0 / 5.0)) * (f_3 - (0.5 *
    f_5))) + (0.4 * (f_6 - (0.5 * f_8)))) * ((f_0 - (0.5 * f_2)) + (sqrt((3.0 / 5.0)) * (f_3 - (0.5 * f_5))) + (0.4 *
    (f_6 - (0.5 * f_8)))))))))))) + ((5.0 / 9.0) * (0.4 * ((((5.0 / 9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) +
    (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 +
    (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 /
    5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8))))))) + ((8.0 / 9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 + (sqrt((3.0 /
    5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 + (sqrt((3.0 /
    5.0)) * f_7)) + (0.4 * f_8)))))))) + ((5.0 / 9.0) * (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) +
    (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7))
    + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 /
    5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))))));
  volume_integral->dg_volume_integral_f_6 = ((((5.0 / 9.0) * (((5.0 / 3.0) * sqrt((5.0 / 3.0))) * ((0.5 * ((((f_0 -
    (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5)))
    + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) +
    (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7))
    + (0.4 * f_8)))))) - (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 -
    (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 -
    (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 *
    f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8))))))))) + ((8.0 / 9.0) * (((5.0 / 3.0) * sqrt((5.0
    / 3.0))) * ((0.5 * (((f_0 - (0.5 * f_2)) + (sqrt((3.0 / 5.0)) * (f_3 - (0.5 * f_5))) + (0.4 * (f_6 - (0.5 * f_8))))
    * ((f_0 - (0.5 * f_2)) + (sqrt((3.0 / 5.0)) * (f_3 - (0.5 * f_5))) + (0.4 * (f_6 - (0.5 * f_8)))))) - (0.5 * (((f_0
    - (0.5 * f_2)) + (-(sqrt((3.0 / 5.0))) * (f_3 - (0.5 * f_5))) + (0.4 * (f_6 - (0.5 * f_8)))) * ((f_0 - (0.5 * f_2))
    + (-(sqrt((3.0 / 5.0))) * (f_3 - (0.5 * f_5))) + (0.4 * (f_6 - (0.5 * f_8)))))))))) + ((5.0 / 9.0) * (((5.0 / 3.0) *
    sqrt((5.0 / 3.0))) * ((0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 +
    (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 +
    (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5)))
    + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))) - (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4
    * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 /
    5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3
    + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8))))))))));
  volume_integral->dg_volume_integral_f_7 = (((5.0 / 9.0) * sqrt((5.0 / 3.0))) * ((((5.0 / 3.0) * sqrt((5.0 / 3.0))) *
    ((0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) *
    f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) *
    f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 +
    (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))) - (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) +
    (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) *
    f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 +
    (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))) - (((5.0
    / 3.0) * sqrt((5.0 / 3.0))) * ((0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) *
    ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) *
    (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4
    * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))) - (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) *
    f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 -
    (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 /
    5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8))))))))));
  volume_integral->dg_volume_integral_f_8 = ((((5.0 / 9.0) * (0.4 * (((5.0 / 3.0) * sqrt((5.0 / 3.0))) * ((0.5 * ((((f_0
    - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 *
    f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 *
    f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0))
    * f_7)) + (0.4 * f_8)))))) - (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) *
    ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) *
    (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 - (sqrt((3.0 / 5.0)) * f_4)) +
    (0.4 * f_5))) + (0.4 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))))) + -(((8.0 / 9.0) * (0.5 * (((5.0 /
    3.0) * sqrt((5.0 / 3.0))) * ((0.5 * (((f_0 - (0.5 * f_2)) + (sqrt((3.0 / 5.0)) * (f_3 - (0.5 * f_5))) + (0.4 * (f_6
    - (0.5 * f_8)))) * ((f_0 - (0.5 * f_2)) + (sqrt((3.0 / 5.0)) * (f_3 - (0.5 * f_5))) + (0.4 * (f_6 - (0.5 * f_8))))))
    - (0.5 * ((((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8)))) * (((f_0 - (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) - (0.5 * ((f_6 - (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8)))))))))))) + ((5.0 / 9.0) * (0.4 * (((5.0 / 3.0) * sqrt((5.0 / 3.0))) * ((0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) *
    f_1)) + (0.4 * f_2)) + (sqrt((3.0 / 5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 +
    (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (sqrt((3.0 /
    5.0)) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 *
    f_8)))))) - (0.5 * ((((f_0 + (sqrt((3.0 / 5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0
    / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 * ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))) * (((f_0 + (sqrt((3.0 /
    5.0)) * f_1)) + (0.4 * f_2)) + (-(sqrt((3.0 / 5.0))) * ((f_3 + (sqrt((3.0 / 5.0)) * f_4)) + (0.4 * f_5))) + (0.4 *
    ((f_6 + (sqrt((3.0 / 5.0)) * f_7)) + (0.4 * f_8)))))))))));
}

static inline inviscid_burgers_2d_p2_modal_dg_volume_integrals_2D
create_volume_integrals()
{
  inviscid_burgers_2d_p2_modal_dg_volume_integrals_2D volume_integrals;

  volume_integrals.x_volume_integral = inviscid_burgers_2d_p2_modal_dg_x_volume_integral;
  volume_integrals.y_volume_integral = inviscid_burgers_2d_p2_modal_dg_y_volume_integral;

  return volume_integrals;
}

static inline void
inviscid_burgers_2d_p2_modal_dg_evaluate_reference(const double xi, const double eta, const inviscid_burgers_2d_p2_modal_dg_state *dg_state,
    inviscid_burgers_2d_state *U_eval)
{
  inviscid_burgers_2d_p2_modal_dg_basis x_basis;
  inviscid_burgers_2d_p2_modal_dg_x_basis(xi, &x_basis);
  inviscid_burgers_2d_p2_modal_dg_basis y_basis;
  inviscid_burgers_2d_p2_modal_dg_y_basis(eta, &y_basis);

  U_eval->f = 
    (dg_state->dg_state_f_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_f_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_f_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_f_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_f_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_f_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_f_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_f_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_f_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);
}

static inline void
inviscid_burgers_2d_p2_modal_dg_evaluate(const inviscid_burgers_2d_coordinates *C_L, const inviscid_burgers_2d_coordinates *C,
  const inviscid_burgers_2d_coordinates *C_R, const inviscid_burgers_2d_p2_modal_dg_state *dg_state,
  inviscid_burgers_2d_state *U_eval)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;

  double xi = ((2.0 * x) - x_L - x_R) / (x_R - x_L);
  double eta = ((2.0 * y) - y_L - y_R) / (y_R - y_L);

  inviscid_burgers_2d_p2_modal_dg_evaluate_reference(xi, eta, dg_state, U_eval);
}

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                    