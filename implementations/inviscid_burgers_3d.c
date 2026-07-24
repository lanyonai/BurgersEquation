#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double y;
  double z;
} inviscid_burgers_3d_coordinates;

typedef struct {
  double f;
} inviscid_burgers_3d_state;

static inline bool
inviscid_burgers_3d_state_valid(const inviscid_burgers_3d_state *U)
{
  double f = U->f;
  
  return true;
}

typedef struct {

} inviscid_burgers_3d_parameters;

static inline bool
inviscid_burgers_3d_parameters_valid(const inviscid_burgers_3d_parameters *P)
{


  return true;
}

typedef struct {
  double flux_f;
} inviscid_burgers_3d_flux;

typedef struct {
  void (*x_flux)(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
    const inviscid_burgers_3d_state *U, inviscid_burgers_3d_flux *flux);
  void (*y_flux)(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
    const inviscid_burgers_3d_state *U, inviscid_burgers_3d_flux *flux);
  void (*z_flux)(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
    const inviscid_burgers_3d_state *U, inviscid_burgers_3d_flux *flux);
} inviscid_burgers_3d_fluxes_3D;

static inline void
inviscid_burgers_3d_x_flux(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
  const inviscid_burgers_3d_state *U, inviscid_burgers_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;

  double f = U->f;

  flux->flux_f = (0.5 * f * f);
}

static inline void
inviscid_burgers_3d_y_flux(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
  const inviscid_burgers_3d_state *U, inviscid_burgers_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;

  double f = U->f;

  flux->flux_f = (0.5 * f * f);
}

static inline void
inviscid_burgers_3d_z_flux(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
  const inviscid_burgers_3d_state *U, inviscid_burgers_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;

  double f = U->f;

  flux->flux_f = (0.5 * f * f);
}

static inline inviscid_burgers_3d_fluxes_3D
create_fluxes()
{
  inviscid_burgers_3d_fluxes_3D fluxes;

  fluxes.x_flux = inviscid_burgers_3d_x_flux;
  fluxes.y_flux = inviscid_burgers_3d_y_flux;
  fluxes.z_flux = inviscid_burgers_3d_z_flux;
  
  return fluxes;
}

typedef struct {
  double mu1;
} inviscid_burgers_3d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
    const inviscid_burgers_3d_state *U, inviscid_burgers_3d_wavespeed *wavespeed);
  void (*y_wavespeed)(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
    const inviscid_burgers_3d_state *U, inviscid_burgers_3d_wavespeed *wavespeed);
  void (*z_wavespeed)(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
    const inviscid_burgers_3d_state *U, inviscid_burgers_3d_wavespeed *wavespeed);
} inviscid_burgers_3d_wavespeed_estimate_3D;

static inline void
inviscid_burgers_3d_x_wavespeed(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
  const inviscid_burgers_3d_state *U, inviscid_burgers_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;

  double f = U->f;

  wavespeed->mu1 = f;
}

static inline void
inviscid_burgers_3d_y_wavespeed(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
  const inviscid_burgers_3d_state *U, inviscid_burgers_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;

  double f = U->f;

  wavespeed->mu1 = f;
}

static inline void
inviscid_burgers_3d_z_wavespeed(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
  const inviscid_burgers_3d_state *U, inviscid_burgers_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;

  double f = U->f;

  wavespeed->mu1 = f;
}

static inline inviscid_burgers_3d_wavespeed_estimate_3D
create_wavespeeds()
{
  inviscid_burgers_3d_wavespeed_estimate_3D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = inviscid_burgers_3d_x_wavespeed;
  wavespeed_estimate.y_wavespeed = inviscid_burgers_3d_y_wavespeed;
  wavespeed_estimate.z_wavespeed = inviscid_burgers_3d_z_wavespeed;
  
  return wavespeed_estimate;
}

typedef struct {
  double f_x;
  double f_y;
  double f_z;
} inviscid_burgers_3d_gradient;

typedef struct {
  double diffusive_flux_f;
} inviscid_burgers_3d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
    const inviscid_burgers_3d_state *U, inviscid_burgers_3d_gradient *DU, inviscid_burgers_3d_diffusive_flux *flux);
  void (*y_diffusive_flux)(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
    const inviscid_burgers_3d_state *U, inviscid_burgers_3d_gradient *DU, inviscid_burgers_3d_diffusive_flux *flux);
  void (*z_diffusive_flux)(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
    const inviscid_burgers_3d_state *U, inviscid_burgers_3d_gradient *DU, inviscid_burgers_3d_diffusive_flux *flux);
} inviscid_burgers_3d_diffusive_fluxes_3D;

static inline void
inviscid_burgers_3d_x_diffusive_flux(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
  const inviscid_burgers_3d_state *U, inviscid_burgers_3d_gradient *DU, inviscid_burgers_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;

  double f = U->f;
  double f_x = DU->f_x;
  double f_y = DU->f_y;
  double f_z = DU->f_z;

  diffusive_flux->diffusive_flux_f = 0.0;
}

static inline void
inviscid_burgers_3d_y_diffusive_flux(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
  const inviscid_burgers_3d_state *U, inviscid_burgers_3d_gradient *DU, inviscid_burgers_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;

  double f = U->f;
  double f_x = DU->f_x;
  double f_y = DU->f_y;
  double f_z = DU->f_z;

  diffusive_flux->diffusive_flux_f = 0.0;
}

static inline void
inviscid_burgers_3d_z_diffusive_flux(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
  const inviscid_burgers_3d_state *U, inviscid_burgers_3d_gradient *DU, inviscid_burgers_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;

  double f = U->f;
  double f_x = DU->f_x;
  double f_y = DU->f_y;
  double f_z = DU->f_z;

  diffusive_flux->diffusive_flux_f = 0.0;
}

static inline inviscid_burgers_3d_diffusive_fluxes_3D
create_diffusive_fluxes()
{
  inviscid_burgers_3d_diffusive_fluxes_3D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = inviscid_burgers_3d_x_diffusive_flux;
  diffusive_fluxes.y_diffusive_flux = inviscid_burgers_3d_y_diffusive_flux;
  diffusive_fluxes.z_diffusive_flux = inviscid_burgers_3d_z_diffusive_flux;
  
  return diffusive_fluxes;
}

typedef struct {
  double wave_f;
} inviscid_burgers_3d_lax_friedrichs_wave;

typedef struct {
  inviscid_burgers_3d_lax_friedrichs_wave wave1;
  inviscid_burgers_3d_lax_friedrichs_wave wave2;
} inviscid_burgers_3d_lax_friedrichs_wave_family;

typedef struct {
  void (*x_wave_family)(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
    const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
    const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_wave_family *wave_family);
  void (*y_wave_family)(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
    const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
    const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_wave_family *wave_family);
  void (*z_wave_family)(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
    const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
    const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_wave_family *wave_family);
} inviscid_burgers_3d_lax_friedrichs_waves_3D;

static inline void
inviscid_burgers_3d_lax_friedrichs_x_wave_family(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f_R = U_R->f;


  wave_family->wave1.wave_f = (0.5 * ((f_R - f_L) - (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L),
    fabs(f_R)))));

  wave_family->wave2.wave_f = (0.5 * ((f_R - f_L) + (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L),
    fabs(f_R)))));
}

static inline void
inviscid_burgers_3d_lax_friedrichs_y_wave_family(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f_R = U_R->f;


  wave_family->wave1.wave_f = (0.5 * ((f_R - f_L) - (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L),
    fabs(f_R)))));

  wave_family->wave2.wave_f = (0.5 * ((f_R - f_L) + (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L),
    fabs(f_R)))));
}

static inline void
inviscid_burgers_3d_lax_friedrichs_z_wave_family(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f_R = U_R->f;


  wave_family->wave1.wave_f = (0.5 * ((f_R - f_L) - (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L),
    fabs(f_R)))));

  wave_family->wave2.wave_f = (0.5 * ((f_R - f_L) + (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L),
    fabs(f_R)))));
}

static inline inviscid_burgers_3d_lax_friedrichs_waves_3D
create_waves()
{
  inviscid_burgers_3d_lax_friedrichs_waves_3D waves;

  waves.x_wave_family = inviscid_burgers_3d_lax_friedrichs_x_wave_family;
  waves.y_wave_family = inviscid_burgers_3d_lax_friedrichs_y_wave_family;
  waves.z_wave_family = inviscid_burgers_3d_lax_friedrichs_z_wave_family;
  
  return waves;
}

static inline bool
inviscid_burgers_3d_lax_friedrichs_x_waves_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
  const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_lax_friedrichs_wave_family wave_family;
  inviscid_burgers_3d_lax_friedrichs_x_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_lax_friedrichs_y_waves_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
  const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_lax_friedrichs_wave_family wave_family;
  inviscid_burgers_3d_lax_friedrichs_y_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_lax_friedrichs_z_waves_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
  const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_lax_friedrichs_wave_family wave_family;
  inviscid_burgers_3d_lax_friedrichs_z_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_lax_friedrichs_x_waves_valid(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R, const inviscid_burgers_3d_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;

  double f_jump = f_R - f_L;

  inviscid_burgers_3d_lax_friedrichs_wave_family wave_family;
  inviscid_burgers_3d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8);
}

static inline bool
inviscid_burgers_3d_lax_friedrichs_y_waves_valid(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R, const inviscid_burgers_3d_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;

  double f_jump = f_R - f_L;

  inviscid_burgers_3d_lax_friedrichs_wave_family wave_family;
  inviscid_burgers_3d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8);
}

static inline bool
inviscid_burgers_3d_lax_friedrichs_z_waves_valid(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R, const inviscid_burgers_3d_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;

  double f_jump = f_R - f_L;

  inviscid_burgers_3d_lax_friedrichs_wave_family wave_family;
  inviscid_burgers_3d_lax_friedrichs_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8);
}

typedef struct {
  double speed1;
  double speed2;
} inviscid_burgers_3d_lax_friedrichs_speed_family;

typedef struct {
  void (*x_speed_family)(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
    const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
    const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_speed_family *speed_family);
  void (*y_speed_family)(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
    const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
    const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_speed_family *speed_family);
  void (*z_speed_family)(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
    const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
    const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_speed_family *speed_family);
} inviscid_burgers_3d_lax_friedrichs_speeds_3D;

static inline void
inviscid_burgers_3d_lax_friedrichs_x_speed_family(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f_R = U_R->f;


  speed_family->speed1 = -(fmax(fabs(f_L), fabs(f_R)));
  speed_family->speed2 = fmax(fabs(f_L), fabs(f_R));
}

static inline void
inviscid_burgers_3d_lax_friedrichs_y_speed_family(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f_R = U_R->f;


  speed_family->speed1 = -(fmax(fabs(f_L), fabs(f_R)));
  speed_family->speed2 = fmax(fabs(f_L), fabs(f_R));
}

static inline void
inviscid_burgers_3d_lax_friedrichs_z_speed_family(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f_R = U_R->f;


  speed_family->speed1 = -(fmax(fabs(f_L), fabs(f_R)));
  speed_family->speed2 = fmax(fabs(f_L), fabs(f_R));
}

static inline inviscid_burgers_3d_lax_friedrichs_speeds_3D
create_speeds()
{
  inviscid_burgers_3d_lax_friedrichs_speeds_3D speeds;

  speeds.x_speed_family = inviscid_burgers_3d_lax_friedrichs_x_speed_family;
  speeds.y_speed_family = inviscid_burgers_3d_lax_friedrichs_y_speed_family;
  speeds.z_speed_family = inviscid_burgers_3d_lax_friedrichs_z_speed_family;

  return speeds;
}

typedef struct {
  double fluctuation_f;
} inviscid_burgers_3d_lax_friedrichs_fluctuation;

typedef struct {
  void (*x_fluctuation)(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
    const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
    const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_fluctuation *fluctuation);
  void (*y_fluctuation)(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
    const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
    const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_fluctuation *fluctuation);
  void (*z_fluctuation)(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
    const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
    const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_fluctuation *fluctuation);
} inviscid_burgers_3d_lax_friedrichs_fluctuations_3D;

static inline void
inviscid_burgers_3d_lax_friedrichs_x_left_fluctuation(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_fluctuation *left_fluctuation)
{
  inviscid_burgers_3d_lax_friedrichs_wave_family wave_family;
  inviscid_burgers_3d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  inviscid_burgers_3d_lax_friedrichs_speed_family speed_family;
  inviscid_burgers_3d_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));
}

static inline void
inviscid_burgers_3d_lax_friedrichs_y_left_fluctuation(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_fluctuation *left_fluctuation)
{
  inviscid_burgers_3d_lax_friedrichs_wave_family wave_family;
  inviscid_burgers_3d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  inviscid_burgers_3d_lax_friedrichs_speed_family speed_family;
  inviscid_burgers_3d_lax_friedrichs_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));
}

static inline void
inviscid_burgers_3d_lax_friedrichs_z_left_fluctuation(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_fluctuation *left_fluctuation)
{
  inviscid_burgers_3d_lax_friedrichs_wave_family wave_family;
  inviscid_burgers_3d_lax_friedrichs_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  inviscid_burgers_3d_lax_friedrichs_speed_family speed_family;
  inviscid_burgers_3d_lax_friedrichs_z_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));
}

static inline void
inviscid_burgers_3d_lax_friedrichs_x_right_fluctuation(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_fluctuation *right_fluctuation)
{
  inviscid_burgers_3d_lax_friedrichs_wave_family wave_family;
  inviscid_burgers_3d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  inviscid_burgers_3d_lax_friedrichs_speed_family speed_family;
  inviscid_burgers_3d_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));
}

static inline void
inviscid_burgers_3d_lax_friedrichs_y_right_fluctuation(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_fluctuation *right_fluctuation)
{
  inviscid_burgers_3d_lax_friedrichs_wave_family wave_family;
  inviscid_burgers_3d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  inviscid_burgers_3d_lax_friedrichs_speed_family speed_family;
  inviscid_burgers_3d_lax_friedrichs_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));
}

static inline void
inviscid_burgers_3d_lax_friedrichs_z_right_fluctuation(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_lax_friedrichs_fluctuation *right_fluctuation)
{
  inviscid_burgers_3d_lax_friedrichs_wave_family wave_family;
  inviscid_burgers_3d_lax_friedrichs_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  inviscid_burgers_3d_lax_friedrichs_speed_family speed_family;
  inviscid_burgers_3d_lax_friedrichs_z_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));
}

static inline inviscid_burgers_3d_lax_friedrichs_fluctuations_3D
create_left_fluctuations()
{
  inviscid_burgers_3d_lax_friedrichs_fluctuations_3D left_fluctuations;

  left_fluctuations.x_fluctuation = inviscid_burgers_3d_lax_friedrichs_x_left_fluctuation;
  left_fluctuations.y_fluctuation = inviscid_burgers_3d_lax_friedrichs_y_left_fluctuation;
  left_fluctuations.z_fluctuation = inviscid_burgers_3d_lax_friedrichs_z_left_fluctuation;

  return left_fluctuations;
}

static inline inviscid_burgers_3d_lax_friedrichs_fluctuations_3D
create_right_fluctuations()
{
  inviscid_burgers_3d_lax_friedrichs_fluctuations_3D right_fluctuations;

  right_fluctuations.x_fluctuation = inviscid_burgers_3d_lax_friedrichs_x_right_fluctuation;
  right_fluctuations.y_fluctuation = inviscid_burgers_3d_lax_friedrichs_y_right_fluctuation;
  right_fluctuations.z_fluctuation = inviscid_burgers_3d_lax_friedrichs_z_right_fluctuation;

  return right_fluctuations;
}

static inline bool
inviscid_burgers_3d_lax_friedrichs_x_left_fluctuations_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
  const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_lax_friedrichs_fluctuation left_fluctuation;
  inviscid_burgers_3d_lax_friedrichs_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;

  return ((fabs(f_left_fluctuation) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_lax_friedrichs_y_left_fluctuations_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
  const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_lax_friedrichs_fluctuation left_fluctuation;
  inviscid_burgers_3d_lax_friedrichs_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;

  return ((fabs(f_left_fluctuation) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_lax_friedrichs_z_left_fluctuations_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
  const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_lax_friedrichs_fluctuation left_fluctuation;
  inviscid_burgers_3d_lax_friedrichs_z_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;

  return ((fabs(f_left_fluctuation) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_lax_friedrichs_x_right_fluctuations_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
  const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_lax_friedrichs_fluctuation right_fluctuation;
  inviscid_burgers_3d_lax_friedrichs_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;

  return ((fabs(f_right_fluctuation) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_lax_friedrichs_y_right_fluctuations_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
  const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_lax_friedrichs_fluctuation right_fluctuation;
  inviscid_burgers_3d_lax_friedrichs_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;

  return ((fabs(f_right_fluctuation) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_lax_friedrichs_z_right_fluctuations_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
  const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_lax_friedrichs_fluctuation right_fluctuation;
  inviscid_burgers_3d_lax_friedrichs_z_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;

  return ((fabs(f_right_fluctuation) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_lax_friedrichs_x_fluctuations_valid(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R, const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_flux left_flux;
  inviscid_burgers_3d_x_flux(C_L, P, U_L, &left_flux);

  inviscid_burgers_3d_flux right_flux;
  inviscid_burgers_3d_x_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;

  inviscid_burgers_3d_lax_friedrichs_fluctuation left_fluctuation;
  inviscid_burgers_3d_lax_friedrichs_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  inviscid_burgers_3d_lax_friedrichs_fluctuation right_fluctuation;
  inviscid_burgers_3d_lax_friedrichs_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8);
}

static inline bool
inviscid_burgers_3d_lax_friedrichs_y_fluctuations_valid(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R, const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_flux left_flux;
  inviscid_burgers_3d_y_flux(C_L, P, U_L, &left_flux);

  inviscid_burgers_3d_flux right_flux;
  inviscid_burgers_3d_y_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;

  inviscid_burgers_3d_lax_friedrichs_fluctuation left_fluctuation;
  inviscid_burgers_3d_lax_friedrichs_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  inviscid_burgers_3d_lax_friedrichs_fluctuation right_fluctuation;
  inviscid_burgers_3d_lax_friedrichs_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8);
}

static inline bool
inviscid_burgers_3d_lax_friedrichs_z_fluctuations_valid(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C_R,
  const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U_R, const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_flux left_flux;
  inviscid_burgers_3d_z_flux(C_L, P, U_L, &left_flux);

  inviscid_burgers_3d_flux right_flux;
  inviscid_burgers_3d_z_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;

  inviscid_burgers_3d_lax_friedrichs_fluctuation left_fluctuation;
  inviscid_burgers_3d_lax_friedrichs_z_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  inviscid_burgers_3d_lax_friedrichs_fluctuation right_fluctuation;
  inviscid_burgers_3d_lax_friedrichs_z_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8);
}

typedef struct {
  double reconstruction_f;
} inviscid_burgers_3d_minmod_reconstruction;

typedef struct {
  void (*x_reconstruction)(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_coordinates *C_R,
    const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U, const inviscid_burgers_3d_state *U_R,
    const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_minmod_reconstruction *reconstruction);
  void (*y_reconstruction)(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_coordinates *C_R,
    const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U, const inviscid_burgers_3d_state *U_R,
    const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_minmod_reconstruction *reconstruction);
  void (*z_reconstruction)(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_coordinates *C_R,
    const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U, const inviscid_burgers_3d_state *U_R,
    const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_minmod_reconstruction *reconstruction);
} inviscid_burgers_3d_minmod_reconstruction_3D;

static inline void
inviscid_burgers_3d_minmod_x_left_reconstruction(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C,
  const inviscid_burgers_3d_coordinates *C_R, const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;


  left_reconstruction->reconstruction_f = (f - (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f - f_L),
    (f_R - f))))));
}

static inline void
inviscid_burgers_3d_minmod_y_left_reconstruction(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C,
  const inviscid_burgers_3d_coordinates *C_R, const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;


  left_reconstruction->reconstruction_f = (f - (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f - f_L),
    (f_R - f))))));
}

static inline void
inviscid_burgers_3d_minmod_z_left_reconstruction(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C,
  const inviscid_burgers_3d_coordinates *C_R, const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;


  left_reconstruction->reconstruction_f = (f - (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f - f_L),
    (f_R - f))))));
}

static inline void
inviscid_burgers_3d_minmod_x_right_reconstruction(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C,
  const inviscid_burgers_3d_coordinates *C_R, const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;


  right_reconstruction->reconstruction_f = (f + (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f -
    f_L), (f_R - f))))));
}

static inline void
inviscid_burgers_3d_minmod_y_right_reconstruction(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C,
  const inviscid_burgers_3d_coordinates *C_R, const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;


  right_reconstruction->reconstruction_f = (f + (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f -
    f_L), (f_R - f))))));
}

static inline void
inviscid_burgers_3d_minmod_z_right_reconstruction(const inviscid_burgers_3d_coordinates *C_L, const inviscid_burgers_3d_coordinates *C,
  const inviscid_burgers_3d_coordinates *C_R, const inviscid_burgers_3d_state *U_L, const inviscid_burgers_3d_state *U, const inviscid_burgers_3d_state *U_R,
  const inviscid_burgers_3d_parameters *P, inviscid_burgers_3d_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f = U->f;
  double f_R = U_R->f;


  right_reconstruction->reconstruction_f = (f + (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f -
    f_L), (f_R - f))))));
}

static inline inviscid_burgers_3d_minmod_reconstruction_3D
create_left_reconstruction()
{
  inviscid_burgers_3d_minmod_reconstruction_3D left_reconstruction;

  left_reconstruction.x_reconstruction = inviscid_burgers_3d_minmod_x_left_reconstruction;
  left_reconstruction.y_reconstruction = inviscid_burgers_3d_minmod_y_left_reconstruction;
  left_reconstruction.z_reconstruction = inviscid_burgers_3d_minmod_z_left_reconstruction;

  return left_reconstruction;
}

static inline inviscid_burgers_3d_minmod_reconstruction_3D
create_right_reconstruction()
{
  inviscid_burgers_3d_minmod_reconstruction_3D right_reconstruction;

  right_reconstruction.x_reconstruction = inviscid_burgers_3d_minmod_x_right_reconstruction;
  right_reconstruction.y_reconstruction = inviscid_burgers_3d_minmod_y_right_reconstruction;
  right_reconstruction.z_reconstruction = inviscid_burgers_3d_minmod_z_right_reconstruction;

  return right_reconstruction;
}

static inline bool
inviscid_burgers_3d_minmod_x_left_reconstruction_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_minmod_reconstruction left_reconstruction;
  inviscid_burgers_3d_minmod_x_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double f_left_reconstruction = left_reconstruction.reconstruction_f;
  double f = U->f;

  return ((fabs(f_left_reconstruction - f) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_minmod_y_left_reconstruction_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_minmod_reconstruction left_reconstruction;
  inviscid_burgers_3d_minmod_y_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double f_left_reconstruction = left_reconstruction.reconstruction_f;
  double f = U->f;

  return ((fabs(f_left_reconstruction - f) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_minmod_z_left_reconstruction_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_minmod_reconstruction left_reconstruction;
  inviscid_burgers_3d_minmod_z_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double f_left_reconstruction = left_reconstruction.reconstruction_f;
  double f = U->f;

  return ((fabs(f_left_reconstruction - f) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_minmod_x_right_reconstruction_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_minmod_reconstruction right_reconstruction;
  inviscid_burgers_3d_minmod_x_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double f_right_reconstruction = right_reconstruction.reconstruction_f;
  double f = U->f;

  return ((fabs(f_right_reconstruction - f) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_minmod_y_right_reconstruction_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_minmod_reconstruction right_reconstruction;
  inviscid_burgers_3d_minmod_y_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double f_right_reconstruction = right_reconstruction.reconstruction_f;
  double f = U->f;

  return ((fabs(f_right_reconstruction - f) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_minmod_z_right_reconstruction_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_minmod_reconstruction right_reconstruction;
  inviscid_burgers_3d_minmod_z_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double f_right_reconstruction = right_reconstruction.reconstruction_f;
  double f = U->f;

  return ((fabs(f_right_reconstruction - f) < 1.0e-8));
}

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                