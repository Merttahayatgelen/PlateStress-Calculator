[gemini-code-1798281919962 (1).txt](https://github.com/user-attachments/files/36862898/gemini-code-1798281919962.1.txt)
# PlateStress-Calculator

Analytical deflection and stress calculator for rectangular thin plates using **Kirchhoff–Love plate theory** and the **Navier double sine series solution**, implemented in MATLAB.

---

## Overview

This project calculates the out-of-plane deflection, bending moments, and Von Mises stress distribution of a **four-edge simply supported (SSSS)** rectangular thin plate subjected to a uniform transverse load. It is designed as a lightweight, transparent analytical verification tool for machine design and structural mechanics.

### Key Features
- **Navier Series Solver:** Computes deflection ($w$) and bending moments ($M_x, M_y, M_{xy}$) using double Fourier sine series.
- **Automatic Theory Validity Checks:** Verifies both the thin-plate assumption ($h / \min(a,b) \le 0.1$) and the small-deflection assumption ($w_{\max} < h/2$) before reporting results.
- **Timoshenko Benchmark Validation:** Compares numerical center deflection and bending moment against classic Timoshenko coefficients.
- **3D Visualization:** Generates and exports 3D deflection surface and Von Mises stress contour plots to `results/plate_analysis_results.png`.

---

## Theoretical Background & Assumptions

The solver is based on classical **Kirchhoff–Love thin plate theory** under the following assumptions:
- The plate material is homogeneous, isotropic, and linearly elastic.
- Straight lines normal to the mid-surface remain straight and normal after deformation (transverse shear deformation is neglected).
- Boundary conditions are **simply supported on all four edges (SSSS)**:
  - $w = 0$ and $M_x = 0$ at $x = 0, a$
  - $w = 0$ and $M_y = 0$ at $y = 0, b$
- All internal calculations are performed in **SI units**.

### Validity Criteria
| Condition | Criterion | Purpose |
| :--- | :--- | :--- |
| **Thin Plate** | $h / \min(a, b) \le 0.1$ | Ensures transverse shear effects are negligible (Kirchhoff–Love validity). |
| **Small Deflection** | $w_{\max} < h / 2$ | Ensures linear strain-displacement relations hold without membrane stiffening. |

---

## Input Parameters (Default Steel Plate Case)

The script (`plate_stress_navier.m`) is configured with the following default geometric, material, and loading parameters:

| Parameter | Symbol | Default Value | Unit | Description |
| :--- | :---: | :---: | :---: | :--- |
| Plate Length | $a$ | `1.0` | $\text{m}$ | Dimension along the $x$-axis |
| Plate Width | $b$ | `1.0` | $\text{m}$ | Dimension along the $y$-axis |
| Plate Thickness | $h$ | `0.01` | $\text{m}$ | Uniform thickness of the plate ($10\text{ mm}$) |
| Young's Modulus | $E$ | `210e9` | $\text{Pa}$ | Elastic modulus (structural steel, $210\text{ GPa}$) |
| Poisson's Ratio | $\nu$ | `0.3` | $-$ | Ratio of transverse to axial strain |
| Uniform Load | $q_0$ | `10000` | $\text{Pa}$ | Uniformly distributed transverse pressure ($10\text{ kPa}$) |
| Series Terms | $m, n$ | `1, 3, ..., 51` | $-$ | Odd harmonic terms in the Navier series |

---

## Validation (Square Plate Benchmark)

To verify solver accuracy, the default square plate ($a = b$) under uniform load $q_0$ is benchmarked against **Timoshenko & Woinowsky-Krieger** (*Theory of Plates and Shells*):

$$w_{\max} = \alpha \frac{q_0 a^4}{D}, \qquad M_{\max} = \beta q_0 a^2$$

| Metric | Timoshenko Reference | MATLAB Navier Result | Relative Error (%) |
| :--- | :---: | :---: | :---: |
| Deflection Coefficient ($\alpha$) | `0.00406` | `0.00406` | `0.06%` |
| Moment Coefficient ($\beta$) | `0.04790` | `0.04789` | `0.03%` |

---

## Sample Output

Running `plate_stress_navier.m` prints the key engineering outputs to the MATLAB Command Window and saves the visual summary below:

![Plate Analysis Results](results/plate_analysis_results.png)

### Example Run Summary (Default Case)
| Output Parameter | Value | Unit |
| :--- | :---: | :---: |
| Flexural Rigidity ($D$) | `19,230.77` | $\text{N}\cdot\text{m}$ |
| Maximum Deflection ($w_{\max}$) | `2.1124` | $\text{mm}$ |
| Maximum Bending Moment ($M_{\max}$) | `478.86` | $\text{N}\cdot\text{m/m}$ |
| Maximum Von Mises Stress ($\sigma_{\text{vm,max}}$) | `28.73` | $\text{MPa}$ |
| Thin-Plate Check ($h / \min(a,b) \le 0.1$) | `0.010` (Pass) | $-$ |
| Small-Deflection Check ($w_{\max} < h/2$) | `2.11 mm < 5.00 mm` (Pass) | $-$ |

---

## How to Run

1. Clone the repository:
   ```bash
   git clone [https://github.com/Merttahayatgelen/PlateStress-Calculator.git](https://github.com/Merttahayatgelen/PlateStress-Calculator.git)
Open MATLAB and navigate to the project directory.

Edit the input parameters at the top of plate_stress_navier.m if needed.

Run the script:[Uploading gemini-code-179plate_stress_navier8281919962 (1).txt…]()


References
Timoshenko, S., & Woinowsky-Krieger, S. Theory of Plates and Shells (2nd ed.). McGraw-Hill.
