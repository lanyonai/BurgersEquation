# Burgers' Equation with Lanyon

## Highlights

* End-to-end formally verified solvers (with proofs transpiled into both Lean and Rocq) for the inviscid Burgers', isotropic viscous Burgers', and full/anisotropic viscous Burgers' equations, in 1D, 2D, and 3D (for finite volumes), using second-order finite volume algorithms, p=1 (second-order) discontinuous Galerkin algorithms, and p=2 (third-order) discontinuous Galerkin algorithms.
* **Took ~456 seconds for Lanyon to generate everything**.
  * With second-order finite volume algorithms: ~6 seconds for inviscid Burgers' in 1D, ~8 seconds for inviscid Burgers' in 2D, ~10 seconds for inviscid Burgers' in 3D, ~10 seconds for isotropic viscous Burgers' in 1D, ~13 seconds for isotropic viscous Burgers' in 2D, ~12 seconds for isotropic viscous Burgers' in 3D, ~13 seconds for full viscous Burgers' in 1D, ~14 seconds for full viscous Burgers' in 2D, ~15 seconds for full viscous Burgers' in 3D.
  * With p=1 (second-order) discontinuous Galerkin algorithms: ~19 seconds for inviscid Burgers' in 1D, ~26 seconds for inviscid Burgers' in 2D, ~19 seconds for isotropic viscous Burgers' in 1D, ~36 seconds for isotropic viscous Burgers' in 2D, ~23 seconds for full viscous Burgers' in 1D, ~26 seconds for full viscous Burgers' in 2D.
  * With p=2 (third-order) discontinuous Galerkin algorithms: ~19 seconds for inviscid Burgers' in 1D, ~42 seconds for inviscid Burgers' in 2D, ~22 seconds for isotropic viscous Burgers' in 1D, ~59 seconds for isotropic viscous Burgers' in 2D, ~20 seconds for full viscous Burgers' in 1D, ~44 seconds for full viscous Burgers' in 2D.
* Proofs transpile to **24,955 lines of Lean 4 code** to prove end-to-end correctness properties.
  * With second-order finite volume algorithms: 670 for inviscid Burgers' in 1D, 1,068 for inviscid Burgers' in 2D, 1,506 for inviscid Burgers' in 3D, 736 for isotropic viscous Burgers' in 1D, 1,244 for isotropic viscous Burgers' in 2D, 1,871 for isotropic viscous Burgers' in 3D, 736 for full viscous Burgers' in 1D, 1,340 for full viscous Burgers' in 2D, 2,231 for full viscous Burgers' in 3D.
  * With p=1 (second-order) discontinuous Galerkin algorithms: 728 for inviscid Burgers' in 1D, 1,222 for inviscid Burgers' in 2D, 794 for isotropic viscous Burgers' in 1D, 1,398 for isotropic viscous Burgers' in 2D, 794 for full viscous Burgers' in 1D, 1,500 for full viscous Burgers' in 2D.
  * With p=2 (third-order) discontinuous Galerkin algorithms: 748 for inviscid Burgers' in 1D, 1,429 for inviscid Burgers' in 2D, 814 for isotropic viscous Burgers' in 1D, 1,605 for isotropic viscous Burgers' in 2D, 814 for full viscous Burgers' in 1D, 1,707 for full viscous Burgers' in 2D.
* Alternatively, proofs transpile to **30,708 lines of Rocq code** to prove end-to-end correctness properties.
  * With second-order finite volume algorithms: 872 for inviscid Burgers' in 1D, 1,362 for inviscid Burgers' in 2D, 1,892 for inviscid Burgers' in 3D, 956 for isotropic viscous Burgers' in 1D, 1,562 for isotropic viscous Burgers' in 2D, 2,273 for isotropic viscous Burgers' in 3D, 956 for full viscous Burgers' in 1D, 1,658 for full viscous Burgers' in 2D, 2,633 for full viscous Burgers' in 3D.
  * With p=1 (second-order) discontinuous Galerkin algorithms: 944 for inviscid Burgers' in 1D, 1,476 for inviscid Burgers' in 2D, 1,028 for isotropic viscous Burgers' in 1D, 1,676 for isotropic viscous Burgers' in 2D, 1,028 for full viscous Burgers' in 1D, 1,778 for full viscous Burgers' in 2D.
  * With p=2 (third-order) discontinuous Galerkin algorithms: 965 for inviscid Burgers' in 1D, 1,683 for inviscid Burgers' in 2D, 1,049 for isotropic viscous Burgers' in 1D, 1,883 for isotropic viscous Burgers' in 2D, 1,049 for full viscous Burgers' in 1D, 1,985 for full viscous Burgers' in 2D.
* **2,278 total definitions** (across both Lean and Rocq) and **1,518 total theorems** (across both Lean and Rocq).
* **22,029 lines of formally verified C code**.
  * With second-order finite volume algorithms: 601 for inviscid Burgers' in 1D, 967 for inviscid Burgers' in 2D, 1,364 for inviscid Burgers' in 3D, 671 for isotropic viscous Burgers' in 1D, 1,118 for isotropic viscous Burgers' in 2D, 1,638 for isotropic viscous Burgers' in 3D, 671 for full viscous Burgers' in 1D, 1,193 for full viscous Burgers' in 2D, 1,918 for full viscous Burgers' in 3D.
  * With p=1 (second-order) discontinuous Galerkin algorithms: 659 for inviscid Burgers' in 1D, 1,064 for inviscid Burgers' in 2D, 729 for isotropic viscous Burgers' in 1D, 1,215 for isotropic viscous Burgers' in 2D, 729 for full viscous Burgers' in 1D, 1,296 for full viscous Burgers' in 2D.
  * With p=2 (third-order) discontinuous Galerkin algorithms: 675 for inviscid Burgers' in 1D, 1,216 for inviscid Burgers' in 2D, 745 for isotropic viscous Burgers' in 1D, 1,367 for isotropic viscous Burgers' in 2D, 745 for full viscous Burgers' in 1D, 1,448 for full viscous Burgers' in 2D.

## Further Details

The most general form of the viscous Burgers' equation is:

$$ \frac{\partial f}{\partial t} + f \cdot \nabla f = \boldsymbol\nu \nabla^2 u $$

for (scalar) advected quantity $f$ and viscosity tensor ${\boldsymbol\nu}$. For full details of the equation, the numerical methods used for solving it, and the specific prompts used within Lanyon for running simulations, see [our technical deep dive on Burgers' equation](https://lanyon.ai/research/burgers-equation/).

![Sine wave steepening and shock formation on a periodic domain](burgers-sin-evolve.png)