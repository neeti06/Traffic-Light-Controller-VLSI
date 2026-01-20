# 🚦 Traffic Light Controller (Verilog RTL)

## 📌 Project Overview
This project implements a **Traffic Light Controller** for a **two‑road intersection** using **Verilog HDL**.  
The design is based on a **Finite State Machine (FSM)** approach and is verified using a **SystemVerilog testbench**.

The project is intended as a **VLSI / RTL mini‑project** and is fully compatible with **Xilinx Vivado**.

---

## 🎯 Features
- FSM‑based traffic control logic
- Pure **Verilog RTL design**
- **SystemVerilog testbench**
- Synchronous reset
- Simple and beginner‑friendly
- Simulation verified in Vivado

---

## 🧠 FSM Description

The controller has **4 states**:

| State | Road‑1 | Road‑2 |
|------|-------|-------|
| S0 | Green | Red |
| S1 | Yellow | Red |
| S2 | Red | Green |
| S3 | Red | Yellow |

The states change sequentially on each rising edge of the clock.

---
---

## 🧩 Module Interface

### Inputs
- `clk` : System clock
- `rst` : Active‑high reset

### Outputs
- `R1_G`, `R1_Y`, `R1_R` : Road‑1 signals
- `R2_G`, `R2_Y`, `R2_R` : Road‑2 signals
<img width="1920" height="1020" alt="image" src="https://github.com/user-attachments/assets/aaa5190d-2361-4672-a71b-8e204bfb4275" />

---

## 🧪 Simulation Details
- Tool: **Xilinx Vivado**
- Clock period: 10 time units
- Reset applied for first 10 time units
- Outputs verified using waveform simulation

---

## ▶️ How to Run Simulation (Vivado)

1. Create a new Vivado project
2. Add `traffic_light_controller.v` as **Design Source**
3. Add `tb_traffic_light_controller.sv` as **Simulation Source**
4. Set testbench as **Simulation Top**
5. Run **Behavioral Simulation**
6. Observe output waveforms

---

## 📊 Expected Output
- Only one signal active per road at a time
- No conflicting green signals
- Proper alternation between roads
- Repeating traffic sequence

---

## 🛠 Tools Used
- **Language**: Verilog, SystemVerilog
- **Simulator**: Xilinx Vivado 2024.1
- **Design Style**: Moore FSM

---

## 🚀 Future Enhancements
- Counter‑based timing control
- Pedestrian crossing support
- Three‑road traffic controller
- Parameterized signal timings

---

## 👩‍💻 Author
**Neeti K**  
VLSI / RTL Mini Project

---

## 📜 License
This project is open‑source and created for **educational purposes**.
