# 🧠 UVM-Based Memory Verification Environment

## 📌 Overview

This project demonstrates the development of a **SystemVerilog testbench migrated to UVM (Universal Verification Methodology)** for verifying a simple synchronous memory DUT.

The goal was to understand:

* UVM architecture and components
* Transition from directed testing to constrained-random verification
* Debugging real-world UVM issues

---

## 🏗️ DUT Description

A simple synchronous memory model with ready-valid handshake:

* **Data Width:** 16 bits
* **Depth:** 8 locations *(configurable)*
* **Protocol:** Ready/Valid handshake

### 📥 Inputs

* `clk_i` – clock
* `rst_i` – reset
* `addr_i` – address
* `wdata_i` – write data
* `wr_rd_i` – write/read control
* `valid_i` – request valid

### 📤 Outputs

* `rdata_o` – read data
* `ready_o` – response ready

---

## 🧪 UVM Testbench Architecture

The testbench is structured using standard UVM components:

```
Test
 └── Env
      ├── Agent
      │    ├── Driver
      │    ├── Sequencer
      │    └── Monitor (planned)
      └── Scoreboard (planned)
```

### ✔️ Implemented Components

* **Sequence** – Generates read/write transactions
* **Driver** – Drives DUT interface using handshake protocol
* **Sequencer** – Controls transaction flow
* **Agent** – Encapsulates driver + sequencer
* **Environment** – Integrates components

---

## 🔁 Test Scenarios

* Single write followed by read
* Multiple write-read sequences
* Error injection using factory override

---

## ⚙️ Key Features

* ✅ Migration from SystemVerilog TB → UVM
* ✅ Constrained random stimulus generation
* ✅ Factory override for error testing
* ✅ Config DB usage for virtual interface
* ✅ Transaction-level modeling

---

## 🐞 Debug Learnings (Key Highlights)

During development, several UVM-specific issues were identified and debugged:

* **Simulation hang due to missing `item_done()`**
  → Learned sequencer-driver handshake

* **Null pointer issue (virtual interface not set)**
  → Learned importance of `uvm_config_db`

* **Incorrect read data due to early sampling**
  → Learned timing synchronization

* **Infinite wait on ready signal**
  → Added timeout handling

---

## ⚠️ Limitations

* Monitor not fully implemented
* Scoreboard not implemented
* No functional coverage
* Fixed latency memory model
* Limited protocol complexity

---

## 🚀 Future Enhancements

* Add scoreboard for data integrity checking
* Implement monitor with analysis ports
* Add functional and code coverage
* Introduce assertions (SVA)
* Add backpressure and latency modeling
* Extend to burst transactions

---

## 📚 Key Learnings

* UVM component architecture and phasing
* Transaction vs signal-level modeling
* Debugging UVM-specific issues
* Importance of modular and reusable verification

---

## 👩‍💻 Author

Developed as part of SystemVerilog and UVM verification learning.
Focus on building strong fundamentals in **functional verification and protocol-based testing**.

---
