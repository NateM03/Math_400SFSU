# Project 1 — What to put on your **hard copy** (handwritten or typed)

Use this as a checklist. Run your MATLAB (`.m` files in `canvas_upload/`) first, then copy the **numeric results** and **figures** into your report.

**Header (on the first page):** Course (Math 400), your name, date, “Project 1.”

---

## Problem 1 — Radiation dosage at 2.5 in.

**1. State the data**  
Copy the table (position vs dosage in $10^5$ rads/hr) from the assignment PDF.

**2. Explain what you computed** (a few sentences is enough)  
- Least-squares polynomials; which **smallest degree** gives max nodal error $< 10^{-4}$ and $< 10^{-6}$ (fill in after running `project1_problem1.m`).  
- Two **different degrees** (e.g. degrees 5 and 6) and their **max residuals** on the eight points.  
- The **degree-7 interpolating** polynomial (through all eight points).  
- **Cubic splines** (not-a-knot; natural too if your MATLAB ran it).

**3. Give a small results table at $x = 2.5$ in.**  
Fill in from your MATLAB output (units: $10^5$ rads/hr):

| Method | Estimate at 2.5 in. |
|--------|---------------------|
| LS degree 5 | ___ |
| LS degree 6 | ___ |
| Degree-7 interpolant | ___ |
| Natural cubic spline (if available) | ___ |
| Not-a-knot cubic spline | ___ |

**4. Include one figure**  
Paste or print the plot from Problem 1 (data vs curves, mark $x = 2.5$).

**5. Short answer (paragraph)**  
- Compare polynomial vs spline estimates.  
- State which value you think is the **best estimate** for the dosage at 2.5 in. and **why** (e.g. smoothness, oscillation, physical plausibility).

---

## Problem 2 — Quadratic spline (mostly **math on paper**)

**1. Setup**  
Write the two-piece quadratic spline $S_0$ on $[x_0,x_1]$ and $S_1$ on $[x_1,x_2]$ with unknowns $\{a_i,b_i,c_i\}$.

**2. List the conditions**  
From interpolation at $x_0,x_1,x_2$ and $C^1$ at $x_1$, show that you get **five independent equations in six unknowns** (you can number them (1)–(5)).

**3. Extra condition**  
Explain that **one more condition** is needed for a **unique** solution. Give **one or two examples** (e.g. clamped derivative at an endpoint, “natural”-type condition on a quadratic piece, not-a-knot style idea—whatever matches what you discussed in lecture).

**4. $C^2$ question**  
Answer clearly: Does requiring $S \in C^2$ give a meaningful solution in general?  
- Note $S_0''$ and $S_1''$ are constants ($2c_0$ and $2c_1$).  
- $C^2$ at $x_1$ forces $c_0 = c_1$, so the spline is a **single** quadratic on $[x_0,x_2]$.  
- Conclude: **only works if** the three points $(x_0,f(x_0))$, $(x_1,f(x_1))$, $(x_2,f(x_2))$ lie on **one** parabola; **not** meaningful for arbitrary data.

---

## Problem 3 — Periodic spline, star S

**1. Describe the periodic setup**  
- Training phases and magnitudes (table from the PDF).  
- Map $t = \text{phase} + 120$ so one period is $t \in [0,240]$.  
- State that magnitude at phase $-120^\circ$ equals that at $120^\circ$; explain how you set $y(0)=y(240)$ (e.g. seam value you used).

**2. Say what you built**  
One sentence: periodic **cubic** spline interpolating your extended $(t,y)$ points.

**3. Results table (test set)**  
From `project1_problem3.m`, copy **phase**, **observed magnitude**, **spline prediction**, and **error** for each test phase.

**4. Give RMSE**  
Report the root-mean-square error on the test phases.

**5. Include one figure**  
Plot of the spline + training points + test observed vs predicted (from MATLAB).

**6. One sentence**  
Whether the spline **agrees reasonably** with the second set of observations, or where it differs most.

---

## Before you print

- [ ] All three problems addressed  
- [ ] Problem 1 and 3 have **printed plots**  
- [ ] Numbers match your **final MATLAB run**  
- [ ] Your **name** and **course** on the front  

**Canvas upload (separate from hard copy):** upload the contents of `Project1/canvas_upload/` (the `.m` files), or zip that folder.
