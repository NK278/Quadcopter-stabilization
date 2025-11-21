
# ✈️ Quadcopter Stabilization & Control

### *PD vs LQR — MATLAB/Simulink Project*

<p align="center">
  <img src="https://img.shields.io/badge/MATLAB-R2024b-orange?logo=matlab&logoColor=white" />
  <img src="https://img.shields.io/badge/Simulink-Control%20Design-blue?logo=Mathworks&logoColor=white" />
  <img src="https://img.shields.io/badge/Controller-PD%20%2F%20LQR-green" />
  <img src="https://img.shields.io/badge/Status-Completed-success" />
</p>

A complete modelling & control project for a **2D Quadcopter**, including:

✔️ System derivation
✔️ Linearisation
✔️ PD & LQR controller design
✔️ Simulink implementation
✔️ Animations & performance plots
✔️ Detailed project report

---

## 🚀 Overview

This project stabilizes a planar quadcopter in:

* **Horizontal position** ( x )
* **Altitude** ( y )
* **Pitch angle** ( \phi )

Using two controllers:

### 🔹 **1. Cascaded PD Controller**

* Inner pitch loop
* Altitude control loop
* Position control loop → generates pitch reference
* Simple but slower with overshoot

### 🔹 **2. Linear Quadratic Regulator (LQR)**

* Full-state feedback:
  [
  u = -K(x - x_{\text{ref}})
  ]
* Smooth, well-damped, fast settling
* Significantly better than PD for all performance metrics

---

## 📁 Repository Structure

```
├── LQR_cnt.slx              # LQR Simulink model
├── pd_cnt.slx               # PD cascaded control model
│
├── lqr.m                    # State-space + LQR gain computation
├── pd_tune.m                # PD gain tuning script
├── pd_ani.m                 # PD animation generator
├── lqr_ani.m                # LQR animation generator
│
├── plot_x.png               # PD x-response
├── plot_y.png               # PD y-response
├── plot_phi.png             # PD pitch response
├── plot_x_lqr.png           # LQR x-response
├── plot_y_lqr.png           # LQR y-response
├── plot_phi_lqr.png         # LQR pitch response
│
├── quad_anim_pd.mp4         # PD control animation
├── quad_anim_lqr.mp4        # LQR control animation
│
└── LST_project_report-2.pdf # Full written report
```

---

## 📦 Requirements

* MATLAB
* Simulink
* Control System Toolbox

No extra toolboxes needed.

---

## ▶️ Running the Simulation

### **PD Controller**

```matlab
open('pd_cnt.slx')
pd_tune       % optional tuning
sim('pd_cnt')
pd_ani        % generate animation
```

### **LQR Controller**

```matlab
lqr           % compute system matrices and gain K
open('LQR_cnt.slx')
sim('LQR_cnt')
lqr_ani       % generate animation
```

---

## 📊 Performance Comparison

| Metric             | PD Controller | LQR Controller |
| ------------------ | ------------- | -------------- |
| Rise Time (x)      | ~0.8 s        | ~1.2 s         |
| Settling Time (x)  | ~9.5 s        | ~3.1 s         |
| Overshoot          | High          | Minimal        |
| Control Smoothness | Medium        | Very High      |
| Stability          | Good          | Excellent      |

### ⭐ Key Insight

**LQR decisively outperforms PD**, offering smoother motion, faster settling, less oscillation, and more stability.

---

## 🎥 Animations (PD vs LQR)

If you'd like I can convert your `.mp4` into **GIFs** for GitHub display.

For now:

* `quad_anim_pd.mp4` → PD Behavior
* `quad_anim_lqr.mp4` → LQR Behavior

---

## 📄 Full Technical Report

All derivations, modelling steps, linearisation equations, block diagrams, controller design logic, and performance tables are fully described in:

📘 **`LST_project_report-2.pdf`**

---

## 👥 Author

**Nishchal Gaur**
IIIT–Delhi — Linear Systems & Control Project

---

## 📜 License

MIT License — Free to use, learn, and build upon.

---


