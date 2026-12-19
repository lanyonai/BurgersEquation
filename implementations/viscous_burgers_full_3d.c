
#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double y;
  double z;
} viscous_burgers_full_3d_coordinates;

typedef struct {
  double f;
} viscous_burgers_full_3d_state;

static inline bool
viscous_burgers_full_3d_state_valid(const viscous_burgers_full_3d_state *U)
{
  double f = U->f;
  
  return true;
}

typedef struct {
  double nu_xx;
  double nu_xy;
  double nu_xz;
  double nu_yx;
  double nu_yy;
  double nu_yz;
  double nu_zx;
  double nu_zy;
  double nu_zz;
} viscous_burgers_full_3d_parameters;

static inline bool
viscous_burgers_full_3d_parameters_valid(const viscous_burgers_full_3d_parameters *P)
{
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  return (nu_xx > 0.0 && nu_yy > 0.0 && nu_zz > 0.0);
}

typedef struct {
  double flux_f;
} viscous_burgers_full_3d_flux;

typedef struct {
  void (*x_flux)(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
    const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_flux *flux);
  void (*y_flux)(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
    const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_flux *flux);
  void (*z_flux)(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
    const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_flux *flux);
} viscous_burgers_full_3d_fluxes_3D;

static inline void
viscous_burgers_full_3d_x_flux(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
  const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;
  double f = U->f;

  double expr1 = (0.5 * f * f);

  flux->flux_f = expr1;
}

static inline void
viscous_burgers_full_3d_y_flux(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
  const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;
  double f = U->f;

  double expr1 = (0.5 * f * f);

  flux->flux_f = expr1;
}

static inline void
viscous_burgers_full_3d_z_flux(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
  const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;
  double f = U->f;

  double expr1 = (0.5 * f * f);

  flux->flux_f = expr1;
}

static inline viscous_burgers_full_3d_fluxes_3D
create_fluxes()
{
  viscous_burgers_full_3d_fluxes_3D fluxes;

  fluxes.x_flux = viscous_burgers_full_3d_x_flux;
  fluxes.y_flux = viscous_burgers_full_3d_y_flux;
  fluxes.z_flux = viscous_burgers_full_3d_z_flux;
  
  return fluxes;
}

typedef struct {
  double mu1;
} viscous_burgers_full_3d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
    const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_wavespeed *wavespeed);
  void (*y_wavespeed)(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
    const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_wavespeed *wavespeed);
  void (*z_wavespeed)(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
    const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_wavespeed *wavespeed);
} viscous_burgers_full_3d_wavespeed_estimate_3D;

static inline void
viscous_burgers_full_3d_x_wavespeed(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
  const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;
  double f = U->f;



  wavespeed->mu1 = f;
}

static inline void
viscous_burgers_full_3d_y_wavespeed(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
  const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;
  double f = U->f;



  wavespeed->mu1 = f;
}

static inline void
viscous_burgers_full_3d_z_wavespeed(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
  const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;
  double f = U->f;



  wavespeed->mu1 = f;
}

static inline viscous_burgers_full_3d_wavespeed_estimate_3D
create_wavespeeds()
{
  viscous_burgers_full_3d_wavespeed_estimate_3D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = viscous_burgers_full_3d_x_wavespeed;
  wavespeed_estimate.y_wavespeed = viscous_burgers_full_3d_y_wavespeed;
  wavespeed_estimate.z_wavespeed = viscous_burgers_full_3d_z_wavespeed;
  
  return wavespeed_estimate;
}

typedef struct {
  double f_x;
  double f_y;
  double f_z;
} viscous_burgers_full_3d_gradient;

typedef struct {
  double diffusive_flux_f;
} viscous_burgers_full_3d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
    const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_gradient *DU, viscous_burgers_full_3d_diffusive_flux *flux);
  void (*y_diffusive_flux)(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
    const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_gradient *DU, viscous_burgers_full_3d_diffusive_flux *flux);
  void (*z_diffusive_flux)(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
    const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_gradient *DU, viscous_burgers_full_3d_diffusive_flux *flux);
} viscous_burgers_full_3d_diffusive_fluxes_3D;

static inline void
viscous_burgers_full_3d_x_diffusive_flux(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
  const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_gradient *DU, viscous_burgers_full_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;
  double f = U->f;
  double f_x = DU->f_x;
  double f_y = DU->f_y;
  double f_z = DU->f_z;



  diffusive_flux->diffusive_flux_f = ((nu_xx * f_x) + (nu_xy * f_y) + (nu_xz * f_z));
}

static inline void
viscous_burgers_full_3d_y_diffusive_flux(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
  const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_gradient *DU, viscous_burgers_full_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;
  double f = U->f;
  double f_x = DU->f_x;
  double f_y = DU->f_y;
  double f_z = DU->f_z;



  diffusive_flux->diffusive_flux_f = ((nu_yx * f_x) + (nu_yy * f_y) + (nu_yz * f_z));
}

static inline void
viscous_burgers_full_3d_z_diffusive_flux(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
  const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_gradient *DU, viscous_burgers_full_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;
  double f = U->f;
  double f_x = DU->f_x;
  double f_y = DU->f_y;
  double f_z = DU->f_z;



  diffusive_flux->diffusive_flux_f = ((nu_zx * f_x) + (nu_zy * f_y) + (nu_zz * f_z));
}

static inline viscous_burgers_full_3d_diffusive_fluxes_3D
create_diffusive_fluxes()
{
  viscous_burgers_full_3d_diffusive_fluxes_3D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = viscous_burgers_full_3d_x_diffusive_flux;
  diffusive_fluxes.y_diffusive_flux = viscous_burgers_full_3d_y_diffusive_flux;
  diffusive_fluxes.z_diffusive_flux = viscous_burgers_full_3d_z_diffusive_flux;
  
  return diffusive_fluxes;
}

typedef struct {
  double source_f;
} viscous_burgers_full_3d_source;

static inline void
viscous_burgers_full_3d_source_term(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
  const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_source *source)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;
  double f = U->f;


  source->source_f = 0.0;
}

typedef struct {
  double mu1;
} viscous_burgers_full_3d_source_speed;

static inline void
viscous_burgers_full_3d_source_speed_estimate(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_parameters *P,
  const viscous_burgers_full_3d_state *U, viscous_burgers_full_3d_source_speed *source_speed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;
  double f = U->f;


  source_speed->mu1 = 0.0;
}

typedef struct {
  double wave_f;
} viscous_burgers_full_3d_lax_friedrichs_wave;

typedef struct {
  viscous_burgers_full_3d_lax_friedrichs_wave wave1;
  viscous_burgers_full_3d_lax_friedrichs_wave wave2;
} viscous_burgers_full_3d_lax_friedrichs_wave_family;

typedef struct {
  void (*x_wave_family)(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
    const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_wave_family *wave_family);
  void (*y_wave_family)(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
    const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_wave_family *wave_family);
  void (*z_wave_family)(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
    const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_wave_family *wave_family);
} viscous_burgers_full_3d_lax_friedrichs_waves_3D;

static inline void
viscous_burgers_full_3d_lax_friedrichs_x_wave_family(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  double expr1 = (f_R - f_L);
  double expr2 = (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L), fabs(f_R)));
  double expr3 = (0.5 * (expr1 - expr2));
  double expr4 = (0.5 * (expr1 + expr2));

  wave_family->wave1.wave_f = expr3;

  wave_family->wave2.wave_f = expr4;
}

static inline void
viscous_burgers_full_3d_lax_friedrichs_y_wave_family(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  double expr1 = (f_R - f_L);
  double expr2 = (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L), fabs(f_R)));
  double expr3 = (0.5 * (expr1 - expr2));
  double expr4 = (0.5 * (expr1 + expr2));

  wave_family->wave1.wave_f = expr3;

  wave_family->wave2.wave_f = expr4;
}

static inline void
viscous_burgers_full_3d_lax_friedrichs_z_wave_family(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  double expr1 = (f_R - f_L);
  double expr2 = (((0.5 * (f_R * f_R)) - (0.5 * (f_L * f_L))) / fmax(fabs(f_L), fabs(f_R)));
  double expr3 = (0.5 * (expr1 - expr2));
  double expr4 = (0.5 * (expr1 + expr2));

  wave_family->wave1.wave_f = expr3;

  wave_family->wave2.wave_f = expr4;
}

static inline viscous_burgers_full_3d_lax_friedrichs_waves_3D
create_waves()
{
  viscous_burgers_full_3d_lax_friedrichs_waves_3D waves;

  waves.x_wave_family = viscous_burgers_full_3d_lax_friedrichs_x_wave_family;
  waves.y_wave_family = viscous_burgers_full_3d_lax_friedrichs_y_wave_family;
  waves.z_wave_family = viscous_burgers_full_3d_lax_friedrichs_z_wave_family;
  
  return waves;
}

static inline bool
viscous_burgers_full_3d_lax_friedrichs_x_waves_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
  const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_3d_lax_friedrichs_x_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_lax_friedrichs_y_waves_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
  const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_3d_lax_friedrichs_y_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_lax_friedrichs_z_waves_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
  const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_3d_lax_friedrichs_z_wave_family(C, C, U, U, P, &wave_family);

  double f_wave1 = wave_family.wave1.wave_f;
  double f_wave2 = wave_family.wave2.wave_f;

  return ((fabs(f_wave1) < 1.0e-8) && (fabs(f_wave2) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_lax_friedrichs_x_waves_valid(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R, const viscous_burgers_full_3d_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;

  double f_jump = f_R - f_L;

  viscous_burgers_full_3d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_3d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8);
}

static inline bool
viscous_burgers_full_3d_lax_friedrichs_y_waves_valid(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R, const viscous_burgers_full_3d_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;

  double f_jump = f_R - f_L;

  viscous_burgers_full_3d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_3d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8);
}

static inline bool
viscous_burgers_full_3d_lax_friedrichs_z_waves_valid(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R, const viscous_burgers_full_3d_parameters *P)
{
  double f_L = U_L->f;
  double f_R = U_R->f;

  double f_jump = f_R - f_L;

  viscous_burgers_full_3d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_3d_lax_friedrichs_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double f_wave_sum = wave_family.wave1.wave_f + wave_family.wave2.wave_f;

  return (fabs(f_jump - f_wave_sum) < 1.0e-8);
}

typedef struct {
  double speed1;
  double speed2;
} viscous_burgers_full_3d_lax_friedrichs_speed_family;

typedef struct {
  void (*x_speed_family)(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
    const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_speed_family *speed_family);
  void (*y_speed_family)(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
    const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_speed_family *speed_family);
  void (*z_speed_family)(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
    const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_speed_family *speed_family);
} viscous_burgers_full_3d_lax_friedrichs_speeds_3D;

static inline void
viscous_burgers_full_3d_lax_friedrichs_x_speed_family(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  double expr1 = fmax(fabs(f_L), fabs(f_R));
  double expr2 = -(expr1);

  speed_family->speed1 = expr2;
  speed_family->speed2 = expr1;
}

static inline void
viscous_burgers_full_3d_lax_friedrichs_y_speed_family(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  double expr1 = fmax(fabs(f_L), fabs(f_R));
  double expr2 = -(expr1);

  speed_family->speed1 = expr2;
  speed_family->speed2 = expr1;
}

static inline void
viscous_burgers_full_3d_lax_friedrichs_z_speed_family(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
  double f_L = U_L->f;
  double f_R = U_R->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  double expr1 = fmax(fabs(f_L), fabs(f_R));
  double expr2 = -(expr1);

  speed_family->speed1 = expr2;
  speed_family->speed2 = expr1;
}

static inline viscous_burgers_full_3d_lax_friedrichs_speeds_3D
create_speeds()
{
  viscous_burgers_full_3d_lax_friedrichs_speeds_3D speeds;

  speeds.x_speed_family = viscous_burgers_full_3d_lax_friedrichs_x_speed_family;
  speeds.y_speed_family = viscous_burgers_full_3d_lax_friedrichs_y_speed_family;
  speeds.z_speed_family = viscous_burgers_full_3d_lax_friedrichs_z_speed_family;

  return speeds;
}

typedef struct {
  double fluctuation_f;
} viscous_burgers_full_3d_lax_friedrichs_fluctuation;

typedef struct {
  void (*x_fluctuation)(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
    const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_fluctuation *fluctuation);
  void (*y_fluctuation)(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
    const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_fluctuation *fluctuation);
  void (*z_fluctuation)(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
    const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_fluctuation *fluctuation);
} viscous_burgers_full_3d_lax_friedrichs_fluctuations_3D;

static inline void
viscous_burgers_full_3d_lax_friedrichs_x_left_fluctuation(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_fluctuation *left_fluctuation)
{
  viscous_burgers_full_3d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_3d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  viscous_burgers_full_3d_lax_friedrichs_speed_family speed_family;
  viscous_burgers_full_3d_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));
}

static inline void
viscous_burgers_full_3d_lax_friedrichs_y_left_fluctuation(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_fluctuation *left_fluctuation)
{
  viscous_burgers_full_3d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_3d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  viscous_burgers_full_3d_lax_friedrichs_speed_family speed_family;
  viscous_burgers_full_3d_lax_friedrichs_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));
}

static inline void
viscous_burgers_full_3d_lax_friedrichs_z_left_fluctuation(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_fluctuation *left_fluctuation)
{
  viscous_burgers_full_3d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_3d_lax_friedrichs_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  viscous_burgers_full_3d_lax_friedrichs_speed_family speed_family;
  viscous_burgers_full_3d_lax_friedrichs_z_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmin(speed_family.speed2, 0.0));
}

static inline void
viscous_burgers_full_3d_lax_friedrichs_x_right_fluctuation(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_fluctuation *right_fluctuation)
{
  viscous_burgers_full_3d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_3d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  viscous_burgers_full_3d_lax_friedrichs_speed_family speed_family;
  viscous_burgers_full_3d_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));
}

static inline void
viscous_burgers_full_3d_lax_friedrichs_y_right_fluctuation(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_fluctuation *right_fluctuation)
{
  viscous_burgers_full_3d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_3d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  viscous_burgers_full_3d_lax_friedrichs_speed_family speed_family;
  viscous_burgers_full_3d_lax_friedrichs_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));
}

static inline void
viscous_burgers_full_3d_lax_friedrichs_z_right_fluctuation(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_lax_friedrichs_fluctuation *right_fluctuation)
{
  viscous_burgers_full_3d_lax_friedrichs_wave_family wave_family;
  viscous_burgers_full_3d_lax_friedrichs_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  viscous_burgers_full_3d_lax_friedrichs_speed_family speed_family;
  viscous_burgers_full_3d_lax_friedrichs_z_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_f = 
    (wave_family.wave1.wave_f * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_f * fmax(speed_family.speed2, 0.0));
}

static inline viscous_burgers_full_3d_lax_friedrichs_fluctuations_3D
create_left_fluctuations()
{
  viscous_burgers_full_3d_lax_friedrichs_fluctuations_3D left_fluctuations;

  left_fluctuations.x_fluctuation = viscous_burgers_full_3d_lax_friedrichs_x_left_fluctuation;
  left_fluctuations.y_fluctuation = viscous_burgers_full_3d_lax_friedrichs_y_left_fluctuation;
  left_fluctuations.z_fluctuation = viscous_burgers_full_3d_lax_friedrichs_z_left_fluctuation;

  return left_fluctuations;
}

static inline viscous_burgers_full_3d_lax_friedrichs_fluctuations_3D
create_right_fluctuations()
{
  viscous_burgers_full_3d_lax_friedrichs_fluctuations_3D right_fluctuations;

  right_fluctuations.x_fluctuation = viscous_burgers_full_3d_lax_friedrichs_x_right_fluctuation;
  right_fluctuations.y_fluctuation = viscous_burgers_full_3d_lax_friedrichs_y_right_fluctuation;
  right_fluctuations.z_fluctuation = viscous_burgers_full_3d_lax_friedrichs_z_right_fluctuation;

  return right_fluctuations;
}

static inline bool
viscous_burgers_full_3d_lax_friedrichs_x_left_fluctuations_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
  const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_lax_friedrichs_fluctuation left_fluctuation;
  viscous_burgers_full_3d_lax_friedrichs_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;

  return ((fabs(f_left_fluctuation) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_lax_friedrichs_y_left_fluctuations_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
  const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_lax_friedrichs_fluctuation left_fluctuation;
  viscous_burgers_full_3d_lax_friedrichs_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;

  return ((fabs(f_left_fluctuation) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_lax_friedrichs_z_left_fluctuations_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
  const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_lax_friedrichs_fluctuation left_fluctuation;
  viscous_burgers_full_3d_lax_friedrichs_z_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double f_left_fluctuation = left_fluctuation.fluctuation_f;

  return ((fabs(f_left_fluctuation) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_lax_friedrichs_x_right_fluctuations_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
  const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_lax_friedrichs_fluctuation right_fluctuation;
  viscous_burgers_full_3d_lax_friedrichs_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;

  return ((fabs(f_right_fluctuation) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_lax_friedrichs_y_right_fluctuations_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
  const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_lax_friedrichs_fluctuation right_fluctuation;
  viscous_burgers_full_3d_lax_friedrichs_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;

  return ((fabs(f_right_fluctuation) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_lax_friedrichs_z_right_fluctuations_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
  const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_lax_friedrichs_fluctuation right_fluctuation;
  viscous_burgers_full_3d_lax_friedrichs_z_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double f_right_fluctuation = right_fluctuation.fluctuation_f;

  return ((fabs(f_right_fluctuation) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_lax_friedrichs_x_fluctuations_valid(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R, const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_flux left_flux;
  viscous_burgers_full_3d_x_flux(C_L, P, U_L, &left_flux);

  viscous_burgers_full_3d_flux right_flux;
  viscous_burgers_full_3d_x_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;

  viscous_burgers_full_3d_lax_friedrichs_fluctuation left_fluctuation;
  viscous_burgers_full_3d_lax_friedrichs_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  viscous_burgers_full_3d_lax_friedrichs_fluctuation right_fluctuation;
  viscous_burgers_full_3d_lax_friedrichs_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8);
}

static inline bool
viscous_burgers_full_3d_lax_friedrichs_y_fluctuations_valid(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R, const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_flux left_flux;
  viscous_burgers_full_3d_y_flux(C_L, P, U_L, &left_flux);

  viscous_burgers_full_3d_flux right_flux;
  viscous_burgers_full_3d_y_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;

  viscous_burgers_full_3d_lax_friedrichs_fluctuation left_fluctuation;
  viscous_burgers_full_3d_lax_friedrichs_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  viscous_burgers_full_3d_lax_friedrichs_fluctuation right_fluctuation;
  viscous_burgers_full_3d_lax_friedrichs_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8);
}

static inline bool
viscous_burgers_full_3d_lax_friedrichs_z_fluctuations_valid(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C_R,
  const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U_R, const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_flux left_flux;
  viscous_burgers_full_3d_z_flux(C_L, P, U_L, &left_flux);

  viscous_burgers_full_3d_flux right_flux;
  viscous_burgers_full_3d_z_flux(C_R, P, U_R, &right_flux);

  double f_flux_jump = right_flux.flux_f - left_flux.flux_f;

  viscous_burgers_full_3d_lax_friedrichs_fluctuation left_fluctuation;
  viscous_burgers_full_3d_lax_friedrichs_z_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  viscous_burgers_full_3d_lax_friedrichs_fluctuation right_fluctuation;
  viscous_burgers_full_3d_lax_friedrichs_z_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double f_fluctuation_sum = left_fluctuation.fluctuation_f + right_fluctuation.fluctuation_f;

  return (fabs(f_flux_jump - f_fluctuation_sum) < 1.0e-8);
}

typedef struct {
  double reconstruction_f;
} viscous_burgers_full_3d_minmod_reconstruction;

typedef struct {
  void (*x_reconstruction)(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_coordinates *C_R,
    const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U, const viscous_burgers_full_3d_state *U_R,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_minmod_reconstruction *reconstruction);
  void (*y_reconstruction)(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_coordinates *C_R,
    const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U, const viscous_burgers_full_3d_state *U_R,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_minmod_reconstruction *reconstruction);
  void (*z_reconstruction)(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_coordinates *C_R,
    const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U, const viscous_burgers_full_3d_state *U_R,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_minmod_reconstruction *reconstruction);
} viscous_burgers_full_3d_minmod_reconstruction_3D;

static inline void
viscous_burgers_full_3d_minmod_x_left_reconstruction(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C,
  const viscous_burgers_full_3d_coordinates *C_R, const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_minmod_reconstruction *left_reconstruction)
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
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  left_reconstruction->reconstruction_f = (f - (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f - f_L),
    (f_R - f))))));
}

static inline void
viscous_burgers_full_3d_minmod_y_left_reconstruction(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C,
  const viscous_burgers_full_3d_coordinates *C_R, const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_minmod_reconstruction *left_reconstruction)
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
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  left_reconstruction->reconstruction_f = (f - (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f - f_L),
    (f_R - f))))));
}

static inline void
viscous_burgers_full_3d_minmod_z_left_reconstruction(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C,
  const viscous_burgers_full_3d_coordinates *C_R, const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_minmod_reconstruction *left_reconstruction)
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
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  left_reconstruction->reconstruction_f = (f - (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f - f_L),
    (f_R - f))))));
}

static inline void
viscous_burgers_full_3d_minmod_x_right_reconstruction(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C,
  const viscous_burgers_full_3d_coordinates *C_R, const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_minmod_reconstruction *right_reconstruction)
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
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  right_reconstruction->reconstruction_f = (f + (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f -
    f_L), (f_R - f))))));
}

static inline void
viscous_burgers_full_3d_minmod_y_right_reconstruction(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C,
  const viscous_burgers_full_3d_coordinates *C_R, const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_minmod_reconstruction *right_reconstruction)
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
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  right_reconstruction->reconstruction_f = (f + (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f -
    f_L), (f_R - f))))));
}

static inline void
viscous_burgers_full_3d_minmod_z_right_reconstruction(const viscous_burgers_full_3d_coordinates *C_L, const viscous_burgers_full_3d_coordinates *C,
  const viscous_burgers_full_3d_coordinates *C_R, const viscous_burgers_full_3d_state *U_L, const viscous_burgers_full_3d_state *U, const viscous_burgers_full_3d_state *U_R,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_minmod_reconstruction *right_reconstruction)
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
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  right_reconstruction->reconstruction_f = (f + (0.5 * (fmax(0.0, fmin((f - f_L), (f_R - f))) + fmin(0.0, fmax((f -
    f_L), (f_R - f))))));
}

static inline viscous_burgers_full_3d_minmod_reconstruction_3D
create_left_reconstruction()
{
  viscous_burgers_full_3d_minmod_reconstruction_3D left_reconstruction;

  left_reconstruction.x_reconstruction = viscous_burgers_full_3d_minmod_x_left_reconstruction;
  left_reconstruction.y_reconstruction = viscous_burgers_full_3d_minmod_y_left_reconstruction;
  left_reconstruction.z_reconstruction = viscous_burgers_full_3d_minmod_z_left_reconstruction;

  return left_reconstruction;
}

static inline viscous_burgers_full_3d_minmod_reconstruction_3D
create_right_reconstruction()
{
  viscous_burgers_full_3d_minmod_reconstruction_3D right_reconstruction;

  right_reconstruction.x_reconstruction = viscous_burgers_full_3d_minmod_x_right_reconstruction;
  right_reconstruction.y_reconstruction = viscous_burgers_full_3d_minmod_y_right_reconstruction;
  right_reconstruction.z_reconstruction = viscous_burgers_full_3d_minmod_z_right_reconstruction;

  return right_reconstruction;
}

static inline bool
viscous_burgers_full_3d_minmod_x_left_reconstruction_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_minmod_reconstruction left_reconstruction;
  viscous_burgers_full_3d_minmod_x_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double f_left_reconstruction = left_reconstruction.reconstruction_f;
  double f = U->f;

  return ((fabs(f_left_reconstruction - f) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_minmod_y_left_reconstruction_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_minmod_reconstruction left_reconstruction;
  viscous_burgers_full_3d_minmod_y_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double f_left_reconstruction = left_reconstruction.reconstruction_f;
  double f = U->f;

  return ((fabs(f_left_reconstruction - f) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_minmod_z_left_reconstruction_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_minmod_reconstruction left_reconstruction;
  viscous_burgers_full_3d_minmod_z_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double f_left_reconstruction = left_reconstruction.reconstruction_f;
  double f = U->f;

  return ((fabs(f_left_reconstruction - f) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_minmod_x_right_reconstruction_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_minmod_reconstruction right_reconstruction;
  viscous_burgers_full_3d_minmod_x_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double f_right_reconstruction = right_reconstruction.reconstruction_f;
  double f = U->f;

  return ((fabs(f_right_reconstruction - f) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_minmod_y_right_reconstruction_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_minmod_reconstruction right_reconstruction;
  viscous_burgers_full_3d_minmod_y_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double f_right_reconstruction = right_reconstruction.reconstruction_f;
  double f = U->f;

  return ((fabs(f_right_reconstruction - f) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_minmod_z_right_reconstruction_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_minmod_reconstruction right_reconstruction;
  viscous_burgers_full_3d_minmod_z_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double f_right_reconstruction = right_reconstruction.reconstruction_f;
  double f = U->f;

  return ((fabs(f_right_reconstruction - f) < 1.0e-8));
}

typedef struct {
  double stage_f;
} viscous_burgers_full_3d_ssp_rk3_stage;

typedef struct {
  viscous_burgers_full_3d_ssp_rk3_stage stage1;
  viscous_burgers_full_3d_ssp_rk3_stage stage2;
  viscous_burgers_full_3d_ssp_rk3_stage stage3;
} viscous_burgers_full_3d_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const viscous_burgers_full_3d_coordinates *C0, const viscous_burgers_full_3d_coordinates *C1,
    const viscous_burgers_full_3d_coordinates *C2, const viscous_burgers_full_3d_state *U0, const viscous_burgers_full_3d_state *U1,
    const viscous_burgers_full_3d_state *U2, const viscous_burgers_full_3d_state *U0_RHS, const viscous_burgers_full_3d_state *U1_RHS,
    const viscous_burgers_full_3d_state *U2_RHS, const viscous_burgers_full_3d_parameters *P, const double dt,
    viscous_burgers_full_3d_ssp_rk3_stage_family *stage_family);
  void (*y_stage_family)(const viscous_burgers_full_3d_coordinates *C0, const viscous_burgers_full_3d_coordinates *C1,
    const viscous_burgers_full_3d_coordinates *C2, const viscous_burgers_full_3d_state *U0, const viscous_burgers_full_3d_state *U1,
    const viscous_burgers_full_3d_state *U2, const viscous_burgers_full_3d_state *U0_RHS, const viscous_burgers_full_3d_state *U1_RHS,
    const viscous_burgers_full_3d_state *U2_RHS, const viscous_burgers_full_3d_parameters *P, const double dt,
    viscous_burgers_full_3d_ssp_rk3_stage_family *stage_family);
  void (*z_stage_family)(const viscous_burgers_full_3d_coordinates *C0, const viscous_burgers_full_3d_coordinates *C1,
    const viscous_burgers_full_3d_coordinates *C2, const viscous_burgers_full_3d_state *U0, const viscous_burgers_full_3d_state *U1,
    const viscous_burgers_full_3d_state *U2, const viscous_burgers_full_3d_state *U0_RHS, const viscous_burgers_full_3d_state *U1_RHS,
    const viscous_burgers_full_3d_state *U2_RHS, const viscous_burgers_full_3d_parameters *P, const double dt,
    viscous_burgers_full_3d_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const viscous_burgers_full_3d_coordinates *C0, const viscous_burgers_full_3d_coordinates *C1,
    const viscous_burgers_full_3d_coordinates *C2, const viscous_burgers_full_3d_state *U0, const viscous_burgers_full_3d_state *U1,
    const viscous_burgers_full_3d_state *U2, const viscous_burgers_full_3d_state *U0_RHS, const viscous_burgers_full_3d_state *U1_RHS,
    const viscous_burgers_full_3d_state *U2_RHS, const viscous_burgers_full_3d_parameters *P, const double dt,
    viscous_burgers_full_3d_ssp_rk3_stage_family *stage_family);
} viscous_burgers_full_3d_ssp_rk3_stages_3D;

static inline void
viscous_burgers_full_3d_ssp_rk3_x_stage_family(const viscous_burgers_full_3d_coordinates *C0, const viscous_burgers_full_3d_coordinates *C1,
  const viscous_burgers_full_3d_coordinates *C2, const viscous_burgers_full_3d_state *U0, const viscous_burgers_full_3d_state *U1,
  const viscous_burgers_full_3d_state *U2, const viscous_burgers_full_3d_state *U0_RHS, const viscous_burgers_full_3d_state *U1_RHS,
  const viscous_burgers_full_3d_state *U2_RHS, const viscous_burgers_full_3d_parameters *P, const double dt,
  viscous_burgers_full_3d_ssp_rk3_stage_family *stage_family)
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
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
}

static inline void
viscous_burgers_full_3d_ssp_rk3_y_stage_family(const viscous_burgers_full_3d_coordinates *C0, const viscous_burgers_full_3d_coordinates *C1,
  const viscous_burgers_full_3d_coordinates *C2, const viscous_burgers_full_3d_state *U0, const viscous_burgers_full_3d_state *U1,
  const viscous_burgers_full_3d_state *U2, const viscous_burgers_full_3d_state *U0_RHS, const viscous_burgers_full_3d_state *U1_RHS,
  const viscous_burgers_full_3d_state *U2_RHS, const viscous_burgers_full_3d_parameters *P, const double dt,
  viscous_burgers_full_3d_ssp_rk3_stage_family *stage_family)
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
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
}

static inline void
viscous_burgers_full_3d_ssp_rk3_z_stage_family(const viscous_burgers_full_3d_coordinates *C0, const viscous_burgers_full_3d_coordinates *C1,
  const viscous_burgers_full_3d_coordinates *C2, const viscous_burgers_full_3d_state *U0, const viscous_burgers_full_3d_state *U1,
  const viscous_burgers_full_3d_state *U2, const viscous_burgers_full_3d_state *U0_RHS, const viscous_burgers_full_3d_state *U1_RHS,
  const viscous_burgers_full_3d_state *U2_RHS, const viscous_burgers_full_3d_parameters *P, const double dt,
  viscous_burgers_full_3d_ssp_rk3_stage_family *stage_family)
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
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
}

static inline void
viscous_burgers_full_3d_ssp_rk3_source_stage_family(const viscous_burgers_full_3d_coordinates *C0, const viscous_burgers_full_3d_coordinates *C1,
  const viscous_burgers_full_3d_coordinates *C2, const viscous_burgers_full_3d_state *U0, const viscous_burgers_full_3d_state *U1,
  const viscous_burgers_full_3d_state *U2, const viscous_burgers_full_3d_state *U0_RHS, const viscous_burgers_full_3d_state *U1_RHS,
  const viscous_burgers_full_3d_state *U2_RHS, const viscous_burgers_full_3d_parameters *P, const double dt,
  viscous_burgers_full_3d_ssp_rk3_stage_family *stage_family)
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
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  stage_family->stage1.stage_f = (f0 + (dt * f0_rhs));

  stage_family->stage2.stage_f = ((0.75 * f0) + (0.25 * (f1 + (dt * f1_rhs))));

  stage_family->stage3.stage_f = (((1.0 / 3.0) * f0) + ((2.0 / 3.0) * (f2 + (dt * f2_rhs))));
}

static inline viscous_burgers_full_3d_ssp_rk3_stages_3D
create_stages()
{
  viscous_burgers_full_3d_ssp_rk3_stages_3D stages;

  stages.x_stage_family = viscous_burgers_full_3d_ssp_rk3_x_stage_family;
  stages.y_stage_family = viscous_burgers_full_3d_ssp_rk3_y_stage_family;
  stages.z_stage_family = viscous_burgers_full_3d_ssp_rk3_z_stage_family;
  stages.source_stage_family = viscous_burgers_full_3d_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
viscous_burgers_full_3d_ssp_rk3_x_stages_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
  const viscous_burgers_full_3d_state *U_RHS, const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_ssp_rk3_stage_family stage_family;
  viscous_burgers_full_3d_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;

  double f = U->f;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_ssp_rk3_y_stages_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
  const viscous_burgers_full_3d_state *U_RHS, const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_ssp_rk3_stage_family stage_family;
  viscous_burgers_full_3d_ssp_rk3_y_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;

  double f = U->f;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_ssp_rk3_z_stages_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
  const viscous_burgers_full_3d_state *U_RHS, const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_ssp_rk3_stage_family stage_family;
  viscous_burgers_full_3d_ssp_rk3_z_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;

  double f = U->f;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8));
}

static inline bool
viscous_burgers_full_3d_ssp_rk3_source_stages_consistent(const viscous_burgers_full_3d_coordinates *C, const viscous_burgers_full_3d_state *U,
  const viscous_burgers_full_3d_state *U_RHS, const viscous_burgers_full_3d_parameters *P)
{
  viscous_burgers_full_3d_ssp_rk3_stage_family stage_family;
  viscous_burgers_full_3d_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double f_stage1 = stage_family.stage1.stage_f;
  double f_stage2 = stage_family.stage2.stage_f;
  double f_stage3 = stage_family.stage3.stage_f;

  double f = U->f;

  return ((fabs(f_stage1 - f) < 1.0e-8) && (fabs(f_stage2 - f) < 1.0e-8) && (fabs(f_stage3 - f) < 1.0e-8));
}

typedef struct {
  double interface_f;
} viscous_burgers_full_3d_centered_diffusion_interface_state;

typedef struct {
  void (*x_interface_state)(const viscous_burgers_full_3d_coordinates *C_Lx, const viscous_burgers_full_3d_coordinates *C_Rx,
    const viscous_burgers_full_3d_state *U_Lx, const viscous_burgers_full_3d_state *U_Rx,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_centered_diffusion_interface_state *interface_state);
  void (*y_interface_state)(const viscous_burgers_full_3d_coordinates *C_Ly, const viscous_burgers_full_3d_coordinates *C_Ry,
    const viscous_burgers_full_3d_state *U_Ly, const viscous_burgers_full_3d_state *U_Ry,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_centered_diffusion_interface_state *interface_state);
  void (*z_interface_state)(const viscous_burgers_full_3d_coordinates *C_Lz, const viscous_burgers_full_3d_coordinates *C_Rz,
    const viscous_burgers_full_3d_state *U_Lz, const viscous_burgers_full_3d_state *U_Rz,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_centered_diffusion_interface_state *interface_state);
} viscous_burgers_full_3d_centered_diffusion_interface_states_3D;

static inline void
viscous_burgers_full_3d_centered_diffusion_x_interface_state(const viscous_burgers_full_3d_coordinates *C_Lx, const viscous_burgers_full_3d_coordinates *C_Rx,
  const viscous_burgers_full_3d_state *U_Lx, const viscous_burgers_full_3d_state *U_Rx,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_centered_diffusion_interface_state *interface_state)
{
  double x_Lx = C_Lx->x;
  double x_Rx = C_Rx->x;
  double y_Lx = C_Lx->y;
  double y_Rx = C_Rx->y;
  double z_Lx = C_Lx->z;
  double z_Rx = C_Rx->z;
  double f_Lx = U_Lx->f;
  double f_Rx = U_Rx->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  interface_state->interface_f = (0.5 * (f_Lx + f_Rx));
}

static inline void
viscous_burgers_full_3d_centered_diffusion_y_interface_state(const viscous_burgers_full_3d_coordinates *C_Ly, const viscous_burgers_full_3d_coordinates *C_Ry,
  const viscous_burgers_full_3d_state *U_Ly, const viscous_burgers_full_3d_state *U_Ry,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_centered_diffusion_interface_state *interface_state)
{
  double x_Ly = C_Ly->x;
  double x_Ry = C_Ry->x;
  double y_Ly = C_Ly->y;
  double y_Ry = C_Ry->y;
  double z_Ly = C_Ly->z;
  double z_Ry = C_Ry->z;
  double f_Ly = U_Ly->f;
  double f_Ry = U_Ry->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  interface_state->interface_f = (0.5 * (f_Ly + f_Ry));
}

static inline void
viscous_burgers_full_3d_centered_diffusion_z_interface_state(const viscous_burgers_full_3d_coordinates *C_Lz, const viscous_burgers_full_3d_coordinates *C_Rz,
  const viscous_burgers_full_3d_state *U_Lz, const viscous_burgers_full_3d_state *U_Rz,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_centered_diffusion_interface_state *interface_state)
{
  double x_Lz = C_Lz->x;
  double x_Rz = C_Rz->x;
  double y_Lz = C_Lz->y;
  double y_Rz = C_Rz->y;
  double z_Lz = C_Lz->z;
  double z_Rz = C_Rz->z;
  double f_Lz = U_Lz->f;
  double f_Rz = U_Rz->f;
  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  interface_state->interface_f = (0.5 * (f_Lz + f_Rz));
}

static inline viscous_burgers_full_3d_centered_diffusion_interface_states_3D
create_interface_states()
{
  viscous_burgers_full_3d_centered_diffusion_interface_states_3D interface_states;

  interface_states.x_interface_state = viscous_burgers_full_3d_centered_diffusion_x_interface_state;
  interface_states.y_interface_state = viscous_burgers_full_3d_centered_diffusion_y_interface_state;
  interface_states.z_interface_state = viscous_burgers_full_3d_centered_diffusion_z_interface_state;
  
  return interface_states;
}

typedef struct {
  double interface_f_x;
  double interface_f_y;
  double interface_f_z;
} viscous_burgers_full_3d_centered_diffusion_interface_gradient;

typedef struct {
  void (*x_interface_gradient)(const viscous_burgers_full_3d_coordinates *C_Lx, const viscous_burgers_full_3d_coordinates *C_Rx,
    const viscous_burgers_full_3d_state *U_Lx, const viscous_burgers_full_3d_state *U_Rx,
    const viscous_burgers_full_3d_coordinates *C_Lx_Ly, const viscous_burgers_full_3d_coordinates *C_Lx_Ry,
    const viscous_burgers_full_3d_coordinates *C_Rx_Ly, const viscous_burgers_full_3d_coordinates *C_Rx_Ry,
    const viscous_burgers_full_3d_state *U_Lx_Ly, const viscous_burgers_full_3d_state *U_Lx_Ry,
    const viscous_burgers_full_3d_state *U_Rx_Ly, const viscous_burgers_full_3d_state *U_Rx_Ry,
    const viscous_burgers_full_3d_coordinates *C_Lx_Lz, const viscous_burgers_full_3d_coordinates *C_Lx_Rz,
    const viscous_burgers_full_3d_coordinates *C_Rx_Lz, const viscous_burgers_full_3d_coordinates *C_Rx_Rz,
    const viscous_burgers_full_3d_state *U_Lx_Lz, const viscous_burgers_full_3d_state *U_Lx_Rz,
    const viscous_burgers_full_3d_state *U_Rx_Lz, const viscous_burgers_full_3d_state *U_Rx_Rz,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_centered_diffusion_interface_gradient *interface_gradient);
  void (*y_interface_gradient)(const viscous_burgers_full_3d_coordinates *C_Ly_Lx, const viscous_burgers_full_3d_coordinates *C_Ly_Rx,
    const viscous_burgers_full_3d_coordinates *C_Ry_Lx, const viscous_burgers_full_3d_coordinates *C_Ry_Rx,
    const viscous_burgers_full_3d_state *U_Ly_Lx, const viscous_burgers_full_3d_state *U_Ly_Rx,
    const viscous_burgers_full_3d_state *U_Ry_Lx, const viscous_burgers_full_3d_state *U_Ry_Rx,
    const viscous_burgers_full_3d_coordinates *C_Ly, const viscous_burgers_full_3d_coordinates *C_Ry,
    const viscous_burgers_full_3d_state *U_Ly, const viscous_burgers_full_3d_state *U_Ry,
    const viscous_burgers_full_3d_coordinates *C_Ly_Lz, const viscous_burgers_full_3d_coordinates *C_Ly_Rz,
    const viscous_burgers_full_3d_coordinates *C_Ry_Lz, const viscous_burgers_full_3d_coordinates *C_Ry_Rz,
    const viscous_burgers_full_3d_state *U_Ly_Lz, const viscous_burgers_full_3d_state *U_Ly_Rz,
    const viscous_burgers_full_3d_state *U_Ry_Lz, const viscous_burgers_full_3d_state *U_Ry_Rz,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_centered_diffusion_interface_gradient *interface_gradient);
  void (*z_interface_gradient)(const viscous_burgers_full_3d_coordinates *C_Lz_Lx, const viscous_burgers_full_3d_coordinates *C_Lz_Rx,
    const viscous_burgers_full_3d_coordinates *C_Rz_Lx, const viscous_burgers_full_3d_coordinates *C_Rz_Rx,
    const viscous_burgers_full_3d_state *U_Lz_Lx, const viscous_burgers_full_3d_state *U_Lz_Rx,
    const viscous_burgers_full_3d_state *U_Rz_Lx, const viscous_burgers_full_3d_state *U_Rz_Rx,
    const viscous_burgers_full_3d_coordinates *C_Lz_Ly, const viscous_burgers_full_3d_coordinates *C_Lz_Ry,
    const viscous_burgers_full_3d_coordinates *C_Rz_Ly, const viscous_burgers_full_3d_coordinates *C_Rz_Ry,
    const viscous_burgers_full_3d_state *U_Lz_Ly, const viscous_burgers_full_3d_state *U_Lz_Ry,
    const viscous_burgers_full_3d_state *U_Rz_Ly, const viscous_burgers_full_3d_state *U_Rz_Ry,
    const viscous_burgers_full_3d_coordinates *C_Lz, const viscous_burgers_full_3d_coordinates *C_Rz,
    const viscous_burgers_full_3d_state *U_Lz, const viscous_burgers_full_3d_state *U_Rz,
    const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_centered_diffusion_interface_gradient *interface_gradient);
} viscous_burgers_full_3d_centered_diffusion_interface_gradients_3D;

static inline void
viscous_burgers_full_3d_centered_diffusion_x_interface_gradient(const viscous_burgers_full_3d_coordinates *C_Lx, const viscous_burgers_full_3d_coordinates *C_Rx,
  const viscous_burgers_full_3d_state *U_Lx, const viscous_burgers_full_3d_state *U_Rx,
  const viscous_burgers_full_3d_coordinates *C_Lx_Ly, const viscous_burgers_full_3d_coordinates *C_Lx_Ry,
  const viscous_burgers_full_3d_coordinates *C_Rx_Ly, const viscous_burgers_full_3d_coordinates *C_Rx_Ry,
  const viscous_burgers_full_3d_state *U_Lx_Ly, const viscous_burgers_full_3d_state *U_Lx_Ry,
  const viscous_burgers_full_3d_state *U_Rx_Ly, const viscous_burgers_full_3d_state *U_Rx_Ry,
  const viscous_burgers_full_3d_coordinates *C_Lx_Lz, const viscous_burgers_full_3d_coordinates *C_Lx_Rz,
  const viscous_burgers_full_3d_coordinates *C_Rx_Lz, const viscous_burgers_full_3d_coordinates *C_Rx_Rz,
  const viscous_burgers_full_3d_state *U_Lx_Lz, const viscous_burgers_full_3d_state *U_Lx_Rz,
  const viscous_burgers_full_3d_state *U_Rx_Lz, const viscous_burgers_full_3d_state *U_Rx_Rz,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_centered_diffusion_interface_gradient *interface_gradient)
{
  double x_Lx = C_Lx->x;
  double x_Rx = C_Rx->x;
  double y_Lx_Ly = C_Lx_Ly->y;
  double y_Lx_Ry = C_Lx_Ry->y;
  double y_Rx_Ly = C_Rx_Ly->y;
  double y_Rx_Ry = C_Rx_Ry->y;
  double z_Lx_Lz = C_Lx_Lz->z;
  double z_Lx_Rz = C_Lx_Rz->z;
  double z_Rx_Lz = C_Rx_Lz->z;
  double z_Rx_Rz = C_Rx_Rz->z;

  double f_Lx = U_Lx->f;
  double f_Rx = U_Rx->f;
  double f_Lx_Ly = U_Lx_Ly->f;
  double f_Lx_Ry = U_Lx_Ry->f;
  double f_Rx_Ly = U_Rx_Ly->f;
  double f_Rx_Ry = U_Rx_Ry->f;
  double f_Lx_Lz = U_Lx_Lz->f;
  double f_Lx_Rz = U_Lx_Rz->f;
  double f_Rx_Lz = U_Rx_Lz->f;
  double f_Rx_Rz = U_Rx_Rz->f;

  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  interface_gradient->interface_f_x = ((f_Rx - f_Lx) / (x_Rx - x_Lx));

  interface_gradient->interface_f_y = (0.5 * (((f_Lx_Ry - f_Lx_Ly) / (y_Lx_Ry - y_Lx_Ly)) + ((f_Rx_Ry - f_Rx_Ly) /
    (y_Rx_Ry - y_Rx_Ly))));

  interface_gradient->interface_f_z = (0.5 * (((f_Lx_Rz - f_Lx_Lz) / (z_Lx_Rz - z_Lx_Lz)) + ((f_Rx_Rz - f_Rx_Lz) /
    (z_Rx_Rz - z_Rx_Lz))));
}

static inline void
viscous_burgers_full_3d_centered_diffusion_y_interface_gradient(const viscous_burgers_full_3d_coordinates *C_Ly_Lx, const viscous_burgers_full_3d_coordinates *C_Ly_Rx,
  const viscous_burgers_full_3d_coordinates *C_Ry_Lx, const viscous_burgers_full_3d_coordinates *C_Ry_Rx,
  const viscous_burgers_full_3d_state *U_Ly_Lx, const viscous_burgers_full_3d_state *U_Ly_Rx,
  const viscous_burgers_full_3d_state *U_Ry_Lx, const viscous_burgers_full_3d_state *U_Ry_Rx,
  const viscous_burgers_full_3d_coordinates *C_Ly, const viscous_burgers_full_3d_coordinates *C_Ry,
  const viscous_burgers_full_3d_state *U_Ly, const viscous_burgers_full_3d_state *U_Ry,
  const viscous_burgers_full_3d_coordinates *C_Ly_Lz, const viscous_burgers_full_3d_coordinates *C_Ly_Rz,
  const viscous_burgers_full_3d_coordinates *C_Ry_Lz, const viscous_burgers_full_3d_coordinates *C_Ry_Rz,
  const viscous_burgers_full_3d_state *U_Ly_Lz, const viscous_burgers_full_3d_state *U_Ly_Rz,
  const viscous_burgers_full_3d_state *U_Ry_Lz, const viscous_burgers_full_3d_state *U_Ry_Rz,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_centered_diffusion_interface_gradient *interface_gradient)
{
  double x_Ly_Lx = C_Ly_Lx->x;
  double x_Ly_Rx = C_Ly_Rx->x;
  double x_Ry_Lx = C_Ry_Lx->x;
  double x_Ry_Rx = C_Ry_Rx->x;
  double y_Ly = C_Ly->y;
  double y_Ry = C_Ry->y;
  double z_Ly_Lz = C_Ly_Lz->z;
  double z_Ly_Rz = C_Ly_Rz->z;
  double z_Ry_Lz = C_Ry_Lz->z;
  double z_Ry_Rz = C_Ry_Rz->z;

  double f_Ly_Lx = U_Ly_Lx->f;
  double f_Ly_Rx = U_Ly_Rx->f;
  double f_Ry_Lx = U_Ry_Lx->f;
  double f_Ry_Rx = U_Ry_Rx->f;
  double f_Ly = U_Ly->f;
  double f_Ry = U_Ry->f;
  double f_Ly_Lz = U_Ly_Lz->f;
  double f_Ly_Rz = U_Ly_Rz->f;
  double f_Ry_Lz = U_Ry_Lz->f;
  double f_Ry_Rz = U_Ry_Rz->f;

  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  interface_gradient->interface_f_x = (0.5 * (((f_Ly_Rx - f_Ly_Lx) / (x_Ly_Rx - x_Ly_Lx)) + ((f_Ry_Rx - f_Ry_Lx) /
    (x_Ry_Rx - x_Ry_Lx))));

  interface_gradient->interface_f_y = ((f_Ry - f_Ly) / (y_Ry - y_Ly));

  interface_gradient->interface_f_z = (0.5 * (((f_Ly_Rz - f_Ly_Lz) / (z_Ly_Rz - z_Ly_Lz)) + ((f_Ry_Rz - f_Ry_Lz) /
    (z_Ry_Rz - z_Ry_Lz))));
}

static inline void
viscous_burgers_full_3d_centered_diffusion_z_interface_gradient(const viscous_burgers_full_3d_coordinates *C_Lz_Lx, const viscous_burgers_full_3d_coordinates *C_Lz_Rx,
  const viscous_burgers_full_3d_coordinates *C_Rz_Lx, const viscous_burgers_full_3d_coordinates *C_Rz_Rx,
  const viscous_burgers_full_3d_state *U_Lz_Lx, const viscous_burgers_full_3d_state *U_Lz_Rx,
  const viscous_burgers_full_3d_state *U_Rz_Lx, const viscous_burgers_full_3d_state *U_Rz_Rx,
  const viscous_burgers_full_3d_coordinates *C_Lz_Ly, const viscous_burgers_full_3d_coordinates *C_Lz_Ry,
  const viscous_burgers_full_3d_coordinates *C_Rz_Ly, const viscous_burgers_full_3d_coordinates *C_Rz_Ry,
  const viscous_burgers_full_3d_state *U_Lz_Ly, const viscous_burgers_full_3d_state *U_Lz_Ry,
  const viscous_burgers_full_3d_state *U_Rz_Ly, const viscous_burgers_full_3d_state *U_Rz_Ry,
  const viscous_burgers_full_3d_coordinates *C_Lz, const viscous_burgers_full_3d_coordinates *C_Rz,
  const viscous_burgers_full_3d_state *U_Lz, const viscous_burgers_full_3d_state *U_Rz,
  const viscous_burgers_full_3d_parameters *P, viscous_burgers_full_3d_centered_diffusion_interface_gradient *interface_gradient)
{
  double x_Lz_Lx = C_Lz_Lx->x;
  double x_Lz_Rx = C_Lz_Rx->x;
  double x_Rz_Lx = C_Rz_Lx->x;
  double x_Rz_Rx = C_Rz_Rx->x;
  double y_Lz_Ly = C_Lz_Ly->y;
  double y_Lz_Ry = C_Lz_Ry->y;
  double y_Rz_Ly = C_Rz_Ly->y;
  double y_Rz_Ry = C_Rz_Ry->y;
  double z_Lz = C_Lz->z;
  double z_Rz = C_Rz->z;

  double f_Lz_Lx = U_Lz_Lx->f;
  double f_Lz_Rx = U_Lz_Rx->f;
  double f_Rz_Lx = U_Rz_Lx->f;
  double f_Rz_Rx = U_Rz_Rx->f;
  double f_Lz_Ly = U_Lz_Ly->f;
  double f_Lz_Ry = U_Lz_Ry->f;
  double f_Rz_Ly = U_Rz_Ly->f;
  double f_Rz_Ry = U_Rz_Ry->f;
  double f_Lz = U_Lz->f;
  double f_Rz = U_Rz->f;

  double nu_xx = P->nu_xx;
  double nu_xy = P->nu_xy;
  double nu_xz = P->nu_xz;
  double nu_yx = P->nu_yx;
  double nu_yy = P->nu_yy;
  double nu_yz = P->nu_yz;
  double nu_zx = P->nu_zx;
  double nu_zy = P->nu_zy;
  double nu_zz = P->nu_zz;

  interface_gradient->interface_f_x = (0.5 * (((f_Lz_Rx - f_Lz_Lx) / (x_Lz_Rx - x_Lz_Lx)) + ((f_Rz_Rx - f_Rz_Lx) /
    (x_Rz_Rx - x_Rz_Lx))));

  interface_gradient->interface_f_y = (0.5 * (((f_Lz_Ry - f_Lz_Ly) / (y_Lz_Ry - y_Lz_Ly)) + ((f_Rz_Ry - f_Rz_Ly) /
    (y_Rz_Ry - y_Rz_Ly))));

  interface_gradient->interface_f_z = ((f_Rz - f_Lz) / (z_Rz - z_Lz));
}

static inline viscous_burgers_full_3d_centered_diffusion_interface_gradients_3D
create_interface_gradients()
{
  viscous_burgers_full_3d_centered_diffusion_interface_gradients_3D interface_gradients;

  interface_gradients.x_interface_gradient = viscous_burgers_full_3d_centered_diffusion_x_interface_gradient;
  interface_gradients.y_interface_gradient = viscous_burgers_full_3d_centered_diffusion_y_interface_gradient;
  interface_gradients.z_interface_gradient = viscous_burgers_full_3d_centered_diffusion_z_interface_gradient;
  
  return interface_gradients;
}

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                    