## Why This Project?
In structural design, it is easy to treat FEA software as a black box and accept colorful stress plots without questioning the mesh or boundary conditions. This script serves as a fast analytical baseline for thin rectangular plates. Before running a full FEA simulation, it allows quick parametric checks (thickness, load, material) and provides a reliable reference to verify whether the numerical simulation setup is physically accurate.
[gemini-code-1798284569445.md](https://github.com/user-attachments/files/36863788/gemini-code-1798284569445.md)## CAD Model & FEA Comparison
The same plate geometry ($1000 \times 1000 \times 10\text{ mm}$) was modeled in CAD and analyzed using FEA under identical SSSS boundary conditions and uniform load ($q_0$) to cross-check the analytical Navier solution.

| Metric | Analytical (MATLAB) | FEA Result | Difference (%) |
| :--- | :---: | :---: | :---: |
| Max Deflection ($w_{\max}$) | `... mm` | `... mm` | `... %` |
| Max Von Mises Stress ($\sigma_{vm}$) | `... MPa` | `... MPa` | `... %` |
