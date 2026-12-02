# 4-Bit Carry Look-Ahead Adder (CLA)

A structural Verilog implementation of a **4-bit Carry Look-Ahead Adder**, designed and verified using **Xilinx Vivado 2025.2**.

Unlike a ripple-carry adder, the CLA computes all carry bits simultaneously using generate and propagate logic, drastically reducing propagation delay from **O(n)** to **O(1)**.

## Architecture

```
        a[3:0]    b[3:0]
           |         |
           v         v
     +--------------------------+
     |   Propagate / Generate   |
     |   p_i = a_i XOR b_i     |
     |   g_i = a_i AND b_i     |
     +-----------+--------------+
                 |
                 v
     +--------------------------+
     |  Carry Look-Ahead Logic  |    cin ---+
     |                          |<----------+
     |  c1 = g0 | (p0 & cin)   |
     |  c2 = g1 | (p1 & g0)    |
     |       | (p1 & p0 & cin) |
     |  c3 = ...                |
     |  c4 = ...                |
     +-----------+--------------+
                 |
                 v
     +--------------------------+
     |     Sum Computation      |
     |   sum_i = p_i XOR c_i   |
     +--------------------------+
           |              |
           v              v
        sum[3:0]        cout
```

### Key Equations

| Signal | Equation |
|--------|----------|
| **Propagate** | `p_i = a_i XOR b_i` |
| **Generate**  | `g_i = a_i AND b_i` |
| **c1** | `g0 \| (p0 & cin)` |
| **c2** | `g1 \| (p1 & g0) \| (p1 & p0 & cin)` |
| **c3** | `g2 \| (p2 & g1) \| (p2 & p1 & g0) \| (p2 & p1 & p0 & cin)` |
| **c4** | `g3 \| (p3 & g2) \| (p3 & p2 & g1) \| (p3 & p2 & p1 & g0) \| (p3 & p2 & p1 & p0 & cin)` |
| **Sum** | `sum_i = p_i XOR c_i` |
| **Cout** | `c4` |

## Project Structure

```
.
├── rtl/
│   └── carr_lookAhead.v        # CLA adder design module
├── sim/
│   └── tb_carr_lookAhead.v     # Testbench with self-checking test vectors
├── simulation_result/
│   └── simulation_resualt_CLA/
│       └── pictures.png        # Vivado simulation waveform
└── README.md
```



## How to Run

### Using Vivado
1. Open Vivado and create a new project
2. Add `rtl/carr_lookAhead.v` as a design source
3. Add `sim/tb_carr_lookAhead.v` as a simulation source
4. Run **Behavioral Simulation**
5. Observe the waveform and console output


## Target Device

| Parameter | Value |
|-----------|-------|
| FPGA | Xilinx Artix-7 |
| Part | xc7s6csga225-1Q |
| Tool | Vivado 2025.2 |

## License

This project is open-source and available for educational purposes.
