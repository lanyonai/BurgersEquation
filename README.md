# Burgers' Equation with Lanyon

## Highlights

* End-to-end formally verified solvers for the inviscid Burgers', isotropic viscous Burgers', and full/anisotropic viscous Burgers' equations, in 1D, 2D, and 3D.
* **Took ~101 seconds for Lanyon to generate everything**.
  * ~6 seconds for inviscid Burgers' in 1D, ~8 seconds for inviscid Burgers' in 2D, ~10 seconds for inviscid Burgers' in 3D, ~10 seconds for isotropic viscous Burgers' in 1D, ~13 seconds for isotropic viscous Burgers' in 2D, ~12 seconds for isotropic viscous Burgers' in 3D, ~13 seconds for full viscous Burgers' in 1D, ~14 seconds for full viscous Burgers' in 2D, ~15 seconds for full viscous Burgers' in 3D.
  * Real-time screen captures are shown in `/screencaps`.
* **9,147 lines of Lean 4 code** to prove end-to-end correctness properties.
  * 471 for inviscid Burgers' in 1D, 810 for inviscid Burgers' in 2D, 1,191 for inviscid Burgers' in 3D, 542 for isotropic viscous Burgers' in 1D, 1,006 for isotropic viscous Burgers' in 2D, 1,589 for isotropic viscous Burgers' in 3D, 542 for full viscous Burgers' in 1D, 1,087 for full viscous Burgers' in 2D, 1,909 for full viscous Burgers' in 3D.
* **435 total definitions** and **282 total theorems**.
* **7,990 lines of formally verified C code**.
  * 443 for inviscid Burgers' in 1D, 736 for inviscid Burgers' in 2D, 1,057 for inviscid Burgers' in 3D, 513 for isotropic viscous Burgers' in 1D, 887 for isotropic viscous Burgers' in 2D, 1,331 for isotropic viscous Burgers' in 3D, 513 for full viscous Burgers' in 1D, 947 for full viscous Burgers' in 2D, 1,563 for full viscous Burgers' in 3D.

## Further Details

The most general form of the viscous Burgers' equation is:

$$ \frac{\partial f}{\partial t} + f \cdot \nabla f = \boldsymbol\nu \nabla^2 u $$

for (scalar) advected quantity $f$ and viscosity tensor ${\boldsymbol\nu}$. For full details of the equation, the numerical methods used for solving it, and the specific prompts used within Lanyon for running simulations, see [our technical deep dive on Burgers' equation](https://lanyon.ai/research/burgers-equation/).

![Sine wave steepening and shock formation on a periodic domain](burgers-sin-evolve.png)