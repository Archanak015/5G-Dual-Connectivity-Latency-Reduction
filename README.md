# Latency Reduction During Handoff in 5G Dual Connectivity Using CQI-Based Adaptive PDCP Packet Duplication

[![MATLAB](https://img.shields.io/badge/MATLAB-R2022b%2B-0076A8?logo=mathworks&logoColor=white)](MATLAB/main.m)
[![Simulink](https://img.shields.io/badge/Simulink-5G__DC__Model-orange)](Simulink/build_5G_DC_Model.m)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![5G NR](https://img.shields.io/badge/5G%20NR-3.5%20GHz%20%7C%20100%20MHz-0077B6)](#simulation-parameters)
[![Latency Reduction](https://img.shields.io/badge/Latency%20Reduction-44.79%25-brightgreen)](#performance-comparison)
[![PDR](https://img.shields.io/badge/Packet%20Delivery%20Ratio-100%25-success)](#results)

---

## Table of Contents

- [Project Overview](#project-overview)
- [Problem Statement](#problem-statement)
- [Proposed Solution](#proposed-solution)
- [System Architecture](#system-architecture)
- [Workflow](#workflow)
- [CQI-Based Adaptive Duplication](#cqi-based-adaptive-duplication)
- [MATLAB Implementation](#matlab-implementation)
- [Simulink Implementation](#simulink-implementation)
- [Simulation Parameters](#simulation-parameters)
- [Results](#results)
- [Performance Comparison](#performance-comparison)
- [Future Scope](#future-scope)
- [Technologies Used](#technologies-used)
- [Folder Structure](#folder-structure)
- [Installation Steps](#installation-steps)
- [Execution Guide](#execution-guide)
- [Sample Outputs](#sample-outputs)
- [References](#references)
- [License](#license)
- [Author Information](#author-information)

---

## Project Overview

**Latency Reduction During Handoff in 5G Dual Connectivity Using CQI-Based Adaptive PDCP Packet Duplication** is a research-grade 5G New Radio (NR) mobility optimization framework. It demonstrates how combining **Multi-Radio Dual Connectivity (MR-DC)** with **CQI-triggered PDCP Packet Duplication** and **Earliest Packet Selection** eliminates handoff latency spikes while conserving radio resources compared to always-on duplication.

Across a 30-second high-mobility simulation (`301` packets at `100 ms` intervals, `20 m/s` UE speed, `3.5 GHz` carrier, `100 MHz` bandwidth), the proposed framework achieves:
- **44.79% reduction in average latency** (`11.69 ms` → `6.45 ms`)
- **82.69% reduction in peak handoff latency** (`46.21 ms` → `8.00 ms`)
- **100.0% Packet Delivery Ratio (PDR)** (`0` lost packets vs. `8` lost under Basic DC)
- **45.51% radio resource savings** compared to Always-On PDCP Duplication (`108.97%` vs. `200.0%`)

---

## Problem Statement

5G Ultra-Reliable Low-Latency Communications (URLLC) require deterministic, sub-10 ms end-to-end packet latency even when User Equipment (UE) moves across cell boundaries at vehicular speeds (`72 km/h`).

- **Conventional / Basic Dual Connectivity** transmits data over a single active link and switches reactively during handoff, triggering Radio Resource Control (RRC) signaling overhead (`15–25 ms`), buffer queuing (`up to 25 ms`), and packet drops (`97.34%` PDR).
- **Always-On PDCP Duplication** resolves latency spikes by sending every packet on both Master Node (MN) and Secondary Node (SN) links continuously, but consumes **200% radio resources** unnecessarily even when channel quality is strong.

---

## Proposed Solution

We introduce a **CQI-Based Adaptive PDCP Packet Duplication** mechanism that achieves the low latency and reliability of dual-path transmission *only when needed*:

1. **Dual Association**: UE maintains simultaneous radio links to **Master Node (`gNB-1`)** and **Secondary Node (`gNB-2`)**.
2. **Continuous RSRP & CQI Monitoring**: `measureRSRP.m` and `CQIManager.m` continuously convert `RSRP(MN)` and `RSRP(SN)` (`-120 dBm` to `-60 dBm`) into CQI indices (`1–15`).
3. **Adaptive Trigger**: `duplicationController.m` activates PDCP Packet Duplication **only when CQI falls below a configurable threshold** (`CQI_th = 10` inside the handoff zone).
4. **Parallel Transmission & Earliest Selection**: `packetDuplicator.m` clones packet `P` into `P1 → MN` and `P2 → SN`. `earliestPacketSelection.m` delivers the earliest arriving packet (`min(L_MN, L_SN)`) and `discardDuplicate.m` drops the redundant copy.
5. **Automatic Recovery**: Once CQI improves above threshold near `gNB-2`, duplication is disabled and single-path transmission resumes.

---

## System Architecture

The framework comprises **18 modular architectural components**:

1. User Equipment (`UE`) · 2. Master Node (`gNB-1`) · 3. Secondary Node (`gNB-2`) · 4. RSRP Measurement Module · 5. CQI Manager · 6. RSRP-to-CQI Mapping · 7. CQI Threshold Decision Logic · 8. Duplication Controller · 9. PDCP Packet Duplication Module · 10. Packet Scheduler · 11. Earliest Packet Selection Module · 12. Duplicate Packet Removal · 13. Packet Delivery Module · 14. Performance Logger · 15. Latency Analyzer · 16. Throughput Analyzer · 17. Packet Loss Analyzer · 18. Resource Utilization Analyzer.

![System Architecture](Figures/01_system_architecture.png)

---

## Workflow

![Workflow Diagram](Figures/02_workflow_diagram.png)

| Diagram | Preview |
| --- | --- |
| **Sequence Diagram** | ![Sequence Diagram](Figures/03_sequence_diagram.png) |
| **State Diagram (States 1–7)** | ![State Diagram](Figures/04_state_diagram.png) |
| **CQI Monitoring Flowchart** | ![CQI Monitoring](Figures/05_cqi_monitoring_flowchart.png) |
| **Packet Duplication Flowchart** | ![Packet Duplication](Figures/06_packet_duplication_flowchart.png) |

---

## CQI-Based Adaptive Duplication

```text
If CQI >= Threshold:
    Transmit Packet P through Master/Serving Node only (Single-Path, 1x radio resource)
Else:
    Enable PDCP Packet Duplication
    Transmit P1 -> Master Node (gNB-1) AND P2 -> Secondary Node (gNB-2)
    Receiver selects min(Latency_MN, Latency_SN)
    Discard duplicate packet at PDCP reordering entity
```

![Dual Connectivity Protocol Architecture](Figures/07_dual_connectivity_architecture.png)
![Earliest Packet Selection](Figures/09_earliest_packet_selection.png)

---

## MATLAB Implementation

Every architectural block is implemented as a standalone, documented MATLAB function under [`MATLAB/`](MATLAB/):

| File | Responsibility |
| --- | --- |
| [`main.m`](MATLAB/main.m) | End-to-end simulation driver comparing Algorithm 1 vs. Algorithm 2 |
| [`networkInitialization.m`](MATLAB/networkInitialization.m) | Initializes RF parameters, `gNB-1`, `gNB-2`, `UE-1`, `UE-2`, and logger |
| [`measureRSRP.m`](MATLAB/measureRSRP.m) | 3GPP Urban Macro path loss + shadowing RSRP (`-120` to `-60 dBm`) |
| [`calculateCQI.m`](MATLAB/calculateCQI.m) | Quantizes RSRP into 5G NR CQI (`1–15`) |
| [`CQIManager.m`](MATLAB/CQIManager.m) | Tracks MN/SN CQI, identifies preferred link, flags threshold crossings |
| [`duplicationController.m`](MATLAB/duplicationController.m) | Enables/disables PDCP duplication adaptively from CQI & handoff zone |
| [`packetDuplicator.m`](MATLAB/packetDuplicator.m) | Creates identical PDCP copies `P1` (MN) and `P2` (SN) |
| [`packetScheduler.m`](MATLAB/packetScheduler.m) | Allocates radio paths and accounts for resource units (`1` vs. `2`) |
| [`earliestPacketSelection.m`](MATLAB/earliestPacketSelection.m) | Selects earliest arriving packet `min(latMN, latSN)` |
| [`discardDuplicate.m`](MATLAB/discardDuplicate.m) | Removes redundant PDCP PDU copies before upper-layer delivery |
| [`latencyCalculator.m`](MATLAB/latencyCalculator.m) | Computes propagation, processing, fading, and handoff queuing delays |
| [`throughputCalculator.m`](MATLAB/throughputCalculator.m) | Computes instantaneous user-plane throughput (Mbps) |
| [`packetLossCalculator.m`](MATLAB/packetLossCalculator.m) | Models outage/deadline packet loss for Basic DC vs. Adaptive PDCP |
| [`performanceLogger.m`](MATLAB/performanceLogger.m) | Records per-packet metrics and exports `Results/simulation_results.csv` |
| [`plotResults.m`](MATLAB/plotResults.m) | Generates MATLAB plots for CQI, RSRP, latency, throughput, and bars |

---

## Simulink Implementation

The Simulink model is constructed programmatically by [`Simulink/build_5G_DC_Model.m`](Simulink/build_5G_DC_Model.m) to produce `Simulink/5G_DC_Model.slx` with:

- `UE_Packet_Generator` (`100 ms` periodic pulse)
- `Master_Node_Delay_Block` & `Secondary_Node_Delay_Block`
- `CQI_Monitor_Signal`, `CQI_Threshold`, and `CQI_Decision_Block`
- `Packet_Duplication` & `Duplication_Switch`
- `Path_Merge` & `Earliest_Packet_Selection` (`MinMax` block)
- `Latency_Scope`, `Performance_Display`, and `Performance_Measurement` (`To Workspace`)

![Simulink Model](Figures/10_simulink_model.png)
![Scope Output](Figures/11_scope_output.png)

---

## Simulation Parameters

| Parameter | Value |
| --- | --- |
| **Simulation Duration** | `30 seconds` |
| **Carrier Frequency** | `3.5 GHz` (n78 5G NR) |
| **Channel Bandwidth** | `100 MHz` |
| **UE Mobility Speed** | `20 m/s` (`72 km/h`) |
| **CQI Range** | `1 – 15` |
| **RSRP Range** | `-120 dBm` to `-60 dBm` |
| **Packet Size** | `1024 Bytes` |
| **Packet Interval** | `100 ms` (`301` packets) |
| **CQI Threshold** | `10` (configurable) |
| **Packet Duplication** | Adaptive (`CQI < Threshold`) |

---

## Results

| Figure | Description |
| --- | --- |
| ![Handoff Topology](Figures/08_handoff_region_diagram.png) | **Handoff Region & Network Topology** |
| ![CQI Plot](Figures/12_cqi_plot.png) | **CQI Monitoring (`1–15`) Across MN & SN** |
| ![RSRP Plot](Figures/13_rsrp_plot.png) | **RSRP Variation (`-120` to `-60 dBm`)** |
| ![Packet Delay](Figures/14_packet_delay_plot.png) | **MN vs. SN vs. Earliest Selected Delay** |
| ![Latency vs Time](Figures/15_latency_vs_time.png) | **End-to-End Latency Over Time** |
| ![Throughput](Figures/16_throughput_vs_time.png) | **Throughput Comparison (Mbps)** |
| ![Packet Loss](Figures/17_packet_loss_graph.png) | **Packet Delivery Ratio & Packet Loss** |
| ![Resource Utilization](Figures/19_resource_utilization_graph.png) | **Radio Resource Utilization (`45.51%` Saved)** |

---

## Performance Comparison

![Average Latency Comparison](Figures/18_average_latency_comparison.png)
![Final Performance Dashboard](Figures/20_final_performance_comparison.png)

| Performance Metric | Algorithm 1: Basic DC | Algorithm 2: CQI-Adaptive PDCP | Improvement |
| --- | :---: | :---: | --- |
| **Average Latency** | `11.69 ms` | `6.45 ms` | **44.79% reduction (`-5.24 ms`)** |
| **Maximum Latency** | `46.21 ms` | `8.00 ms` | **82.69% peak reduction** |
| **Minimum Latency** | `5.03 ms` | `4.79 ms` | **4.77% faster** |
| **Standard Deviation (Jitter)** | `10.15 ms` | `0.86 ms` | **91.53% jitter reduction** |
| **Packet Delivery Ratio (PDR)** | `97.34%` | `100.00%` | **+2.66% reliability** |
| **Packet Loss (301 pkts)** | `8` | `0` | **Zero packet loss** |
| **Average Throughput** | `0.997 Mbps` | `1.292 Mbps` | **+29.59% throughput** |
| **Duplicated Packets** | `0` (`0%`) | `27` (`8.97%`) | Selective handoff protection |
| **Radio Resource Utilization** | `100.00%` | `108.97%` | **45.51% saved vs. Always-On (`200%`)** |

---

## Future Scope

- **AI/ML Proactive CQI Prediction**: Use LSTM/GRU sequence predictors to anticipate CQI degradation prior to cell-edge entry.
- **Multi-UE & Dense HetNet Scenarios**: Evaluate inter-cell interference and multi-user PRB contention across overlapping small cells.
- **5G NR Testbed Validation**: Port the PDCP controller to OpenAirInterface (OAI) or srsRAN software-defined radio testbeds.
- **6G Multi-Connectivity & NTN**: Extend CQI-adaptive duplication across terrestrial gNBs and LEO non-terrestrial links.

---

## Technologies Used

- **MATLAB** (`R2022b+` / `R2025b`) — Modular 5G physical/PDCP simulation & plotting
- **Simulink** — Block-level dynamic model (`5G_DC_Model.slx`)
- **Python 3.11** (`NumPy`, `SciPy`, `Matplotlib`, `ReportLab`) — Analytical verification, 20-figure suite, IEEE paper & report generation

---

## Folder Structure

```text
5G-Dual-Connectivity-Latency-Reduction/
│
├── MATLAB/
│   ├── main.m
│   ├── networkInitialization.m
│   ├── measureRSRP.m
│   ├── calculateCQI.m
│   ├── CQIManager.m
│   ├── duplicationController.m
│   ├── packetDuplicator.m
│   ├── packetScheduler.m
│   ├── earliestPacketSelection.m
│   ├── discardDuplicate.m
│   ├── latencyCalculator.m
│   ├── throughputCalculator.m
│   ├── packetLossCalculator.m
│   ├── performanceLogger.m
│   └── plotResults.m
│
├── Simulink/
│   ├── build_5G_DC_Model.m
│   └── README.md
│
├── Figures/
│   ├── 01_system_architecture.png ... 20_final_performance_comparison.png
│
├── Results/
│   ├── simulation_results.csv
│   ├── performance_summary.json
│   └── comparison_table.csv
│
├── Docs/
│   ├── Project_Report.pdf
│   ├── IEEE_Paper.pdf
│   └── Presentation.pptx
│
├── README.md
└── LICENSE
```

---

## Installation Steps

1. Clone the repository:
   ```bash
   git clone https://github.com/team31-5g/5G-Dual-Connectivity-Latency-Reduction.git
   cd 5G-Dual-Connectivity-Latency-Reduction
   ```
2. Open **MATLAB** (`R2022b` or newer) with Simulink installed.

---

## Execution Guide

### Run MATLAB Simulation
```matlab
cd MATLAB
main
```

### Build & Run Simulink Model
```matlab
cd Simulink
build_5G_DC_Model
sim('5G_DC_Model')
```

---

## Sample Outputs

- **Summary Metrics**: [`Results/performance_summary.json`](Results/performance_summary.json)
- **Per-Packet Log**: [`Results/simulation_results.csv`](Results/simulation_results.csv)
- **Comparison Table**: [`Results/comparison_table.csv`](Results/comparison_table.csv)
- **Academic Deliverables**: [`Docs/Project_Report.pdf`](Docs/Project_Report.pdf) · [`Docs/IEEE_Paper.pdf`](Docs/IEEE_Paper.pdf) · [`Docs/Presentation.pptx`](Docs/Presentation.pptx)

---

## References

1. **3GPP TS 37.340** — *NR; Multi-connectivity; Overall description; Stage-2*.
2. **3GPP TS 38.323** — *NR; Packet Data Convergence Protocol (PDCP) specification*.
3. **3GPP TS 38.214** — *NR; Physical layer procedures for data*.
4. **3GPP TR 38.901** — *Study on channel model for frequencies from 0.5 to 100 GHz*.
5. M. Polese, M. Giordani, M. Mezzavilla, S. Rangan, and M. Zorzi, *"Improved Handover Through Dual Connectivity in 5G mmWave Mobile Networks,"* IEEE Journal on Selected Areas in Communications, 2017.

---

## License

Licensed under the [MIT License](LICENSE).

---

## Author Information

**Team 31 — School of Computer Science and Engineering**  
KLE Technological University, Hubballi (Under the guidance of **Dr. Vijayalakshmi M.**)

- **Archana Koti**
- **Rithika R**
- **Rehan B**
- **Anvay N**
