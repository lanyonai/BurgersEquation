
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

  double expr1 = (0.5 * f * f);

  flux->flux_f = expr1;
}

static inline void
inviscid_burgers_3d_y_flux(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
  const inviscid_burgers_3d_state *U, inviscid_burgers_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;

  double f = U->f;

  double expr1 = (0.5 * f * f);

  flux->flux_f = expr1;
}

static inline void
inviscid_burgers_3d_z_flux(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
  const inviscid_burgers_3d_state *U, inviscid_burgers_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;

  double f = U->f;

  double expr1 = (0.5 * f * f);

  flux->flux_f = expr1;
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
  double source_f;
} inviscid_burgers_3d_source;

static inline void
inviscid_burgers_3d_source_term(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
  const inviscid_burgers_3d_state *U, inviscid_burgers_3d_source *source)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;

  double f = U->f;


  source->source_f = 0.0;
}

typedef struct {
  double mu1;
} inviscid_burgers_3d_source_speed;

static inline void
inviscid_burgers_3d_source_speed_estimate(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_parameters *P,
  const inviscid_burgers_3d_state *U, inviscid_burgers_3d_source_speed *source_speed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;

  double f = U->f;


  source_speed->mu1 = 0.0;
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


  double expr1 = (f_R - f_L);
  double expr2 = (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L), fabs(f_R)));
  double expr3 = (0.5 * (expr1 - expr2));
  double expr4 = (0.5 * (expr1 + expr2));

  wave_family->wave1.wave_f = expr3;

  wave_family->wave2.wave_f = expr4;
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


  double expr1 = (f_R - f_L);
  double expr2 = (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L), fabs(f_R)));
  double expr3 = (0.5 * (expr1 - expr2));
  double expr4 = (0.5 * (expr1 + expr2));

  wave_family->wave1.wave_f = expr3;

  wave_family->wave2.wave_f = expr4;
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


  double expr1 = (f_R - f_L);
  double expr2 = (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L), fabs(f_R)));
  double expr3 = (0.5 * (expr1 - expr2));
  double expr4 = (0.5 * (expr1 + expr2));

  wave_family->wave1.wave_f = expr3;

  wave_family->wave2.wave_f = expr4;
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


  double expr1 = fmax(fabs(f_L), fabs(f_R));
  double expr2 = -(expr1);

  speed_family->speed1 = expr2;
  speed_family->speed2 = expr1;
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


  double expr1 = fmax(fabs(f_L), fabs(f_R));
  double expr2 = -(expr1);

  speed_family->speed1 = expr2;
  speed_family->speed2 = expr1;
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


  double expr1 = fmax(fabs(f_L), fabs(f_R));
  double expr2 = -(expr1);

  speed_family->speed1 = expr2;
  speed_family->speed2 = expr1;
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

typedef struct {
  double stage_f;
} inviscid_burgers_3d_ssp_rk3_stage;

typedef struct {
  inviscid_burgers_3d_ssp_rk3_stage stage1;
  inviscid_burgers_3d_ssp_rk3_stage stage2;
  inviscid_burgers_3d_ssp_rk3_stage stage3;
} inviscid_burgers_3d_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const inviscid_burgers_3d_coordinates *C0, const inviscid_burgers_3d_coordinates *C1,
    const inviscid_burgers_3d_coordinates *C2, const inviscid_burgers_3d_state *U0, const inviscid_burgers_3d_state *U1,
    const inviscid_burgers_3d_state *U2, const inviscid_burgers_3d_state *U0_RHS, const inviscid_burgers_3d_state *U1_RHS,
    const inviscid_burgers_3d_state *U2_RHS, const inviscid_burgers_3d_parameters *P, const double dt,
    inviscid_burgers_3d_ssp_rk3_stage_family *stage_family);
  void (*y_stage_family)(const inviscid_burgers_3d_coordinates *C0, const inviscid_burgers_3d_coordinates *C1,
    const inviscid_burgers_3d_coordinates *C2, const inviscid_burgers_3d_state *U0, const inviscid_burgers_3d_state *U1,
    const inviscid_burgers_3d_state *U2, const inviscid_burgers_3d_state *U0_RHS, const inviscid_burgers_3d_state *U1_RHS,
    const inviscid_burgers_3d_state *U2_RHS, const inviscid_burgers_3d_parameters *P, const double dt,
    inviscid_burgers_3d_ssp_rk3_stage_family *stage_family);
  void (*z_stage_family)(const inviscid_burgers_3d_coordinates *C0, const inviscid_burgers_3d_coordinates *C1,
    const inviscid_burgers_3d_coordinates *C2, const inviscid_burgers_3d_state *U0, const inviscid_burgers_3d_state *U1,
    const inviscid_burgers_3d_state *U2, const inviscid_burgers_3d_state *U0_RHS, const inviscid_burgers_3d_state *U1_RHS,
    const inviscid_burgers_3d_state *U2_RHS, const inviscid_burgers_3d_parameters *P, const double dt,
    inviscid_burgers_3d_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const inviscid_burgers_3d_coordinates *C0, const inviscid_burgers_3d_coordinates *C1,
    const inviscid_burgers_3d_coordinates *C2, const inviscid_burgers_3d_state *U0, const inviscid_burgers_3d_state *U1,
    const inviscid_burgers_3d_state *U2, const inviscid_burgers_3d_state *U0_RHS, const inviscid_burgers_3d_state *U1_RHS,
    const inviscid_burgers_3d_state *U2_RHS, const inviscid_burgers_3d_parameters *P, const double dt,
    inviscid_burgers_3d_ssp_rk3_stage_family *stage_family);
} inviscid_burgers_3d_ssp_rk3_stages_3D;

static inline void
inviscid_burgers_3d_ssp_rk3_x_stage_family(const inviscid_burgers_3d_coordinates *C0, const inviscid_burgers_3d_coordinates *C1,
  const inviscid_burgers_3d_coordinates *C2, const inviscid_burgers_3d_state *U0, const inviscid_burgers_3d_state *U1,
  const inviscid_burgers_3d_state *U2, const inviscid_burgers_3d_state *U0_RHS, const inviscid_burgers_3d_state *U1_RHS,
  const inviscid_burgers_3d_state *U2_RHS, const inviscid_burgers_3d_parameters *P, const double dt,
  inviscid_burgers_3d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double z0 = C0->z;
  double z1 = C1->z;
  double z2 = C2->z;
  double f0 = U0->f;
  double f1 = U1->f;
  double f2 = U2->f;
  double f0_rhs = U0_RHS->f;
  double f1_rhs = U1_RHS->f;
  double f2_rhs = U2_RHS->f;


  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
}

static inline void
inviscid_burgers_3d_ssp_rk3_y_stage_family(const inviscid_burgers_3d_coordinates *C0, const inviscid_burgers_3d_coordinates *C1,
  const inviscid_burgers_3d_coordinates *C2, const inviscid_burgers_3d_state *U0, const inviscid_burgers_3d_state *U1,
  const inviscid_burgers_3d_state *U2, const inviscid_burgers_3d_state *U0_RHS, const inviscid_burgers_3d_state *U1_RHS,
  const inviscid_burgers_3d_state *U2_RHS, const inviscid_burgers_3d_parameters *P, const double dt,
  inviscid_burgers_3d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double z0 = C0->z;
  double z1 = C1->z;
  double z2 = C2->z;
  double f0 = U0->f;
  double f1 = U1->f;
  double f2 = U2->f;
  double f0_rhs = U0_RHS->f;
  double f1_rhs = U1_RHS->f;
  double f2_rhs = U2_RHS->f;


  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
}

static inline void
inviscid_burgers_3d_ssp_rk3_z_stage_family(const inviscid_burgers_3d_coordinates *C0, const inviscid_burgers_3d_coordinates *C1,
  const inviscid_burgers_3d_coordinates *C2, const inviscid_burgers_3d_state *U0, const inviscid_burgers_3d_state *U1,
  const inviscid_burgers_3d_state *U2, const inviscid_burgers_3d_state *U0_RHS, const inviscid_burgers_3d_state *U1_RHS,
  const inviscid_burgers_3d_state *U2_RHS, const inviscid_burgers_3d_parameters *P, const double dt,
  inviscid_burgers_3d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double z0 = C0->z;
  double z1 = C1->z;
  double z2 = C2->z;
  double f0 = U0->f;
  double f1 = U1->f;
  double f2 = U2->f;
  double f0_rhs = U0_RHS->f;
  double f1_rhs = U1_RHS->f;
  double f2_rhs = U2_RHS->f;


  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
}

static inline void
inviscid_burgers_3d_ssp_rk3_source_stage_family(const inviscid_burgers_3d_coordinates *C0, const inviscid_burgers_3d_coordinates *C1,
  const inviscid_burgers_3d_coordinates *C2, const inviscid_burgers_3d_state *U0, const inviscid_burgers_3d_state *U1,
  const inviscid_burgers_3d_state *U2, const inviscid_burgers_3d_state *U0_RHS, const inviscid_burgers_3d_state *U1_RHS,
  const inviscid_burgers_3d_state *U2_RHS, const inviscid_burgers_3d_parameters *P, const double dt,
  inviscid_burgers_3d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double z0 = C0->z;
  double z1 = C1->z;
  double z2 = C2->z;
  double f0 = U0->f;
  double f1 = U1->f;
  double f2 = U2->f;
  double f0_rhs = U0_RHS->f;
  double f1_rhs = U1_RHS->f;
  double f2_rhs = U2_RHS->f;


  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
}

static inline inviscid_burgers_3d_ssp_rk3_stages_3D
create_stages()
{
  inviscid_burgers_3d_ssp_rk3_stages_3D stages;

  stages.x_stage_family = inviscid_burgers_3d_ssp_rk3_x_stage_family;
  stages.y_stage_family = inviscid_burgers_3d_ssp_rk3_y_stage_family;
  stages.z_stage_family = inviscid_burgers_3d_ssp_rk3_z_stage_family;
  stages.source_stage_family = inviscid_burgers_3d_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
inviscid_burgers_3d_ssp_rk3_x_stages_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
  const inviscid_burgers_3d_state *U_RHS, const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_ssp_rk3_stage_family stage_family;
  inviscid_burgers_3d_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;

  double f = U->f;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_ssp_rk3_y_stages_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
  const inviscid_burgers_3d_state *U_RHS, const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_ssp_rk3_stage_family stage_family;
  inviscid_burgers_3d_ssp_rk3_y_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;

  double f = U->f;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_ssp_rk3_z_stages_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
  const inviscid_burgers_3d_state *U_RHS, const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_ssp_rk3_stage_family stage_family;
  inviscid_burgers_3d_ssp_rk3_z_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;

  double f = U->f;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8));
}

static inline bool
inviscid_burgers_3d_ssp_rk3_source_stages_consistent(const inviscid_burgers_3d_coordinates *C, const inviscid_burgers_3d_state *U,
  const inviscid_burgers_3d_state *U_RHS, const inviscid_burgers_3d_parameters *P)
{
  inviscid_burgers_3d_ssp_rk3_stage_family stage_family;
  inviscid_burgers_3d_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;

  double f = U->f;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8));
}

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                    