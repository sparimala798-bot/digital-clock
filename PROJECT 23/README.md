# Digital Clock Using Verilog HDL

## 📌 Project Title

**Digital Clock Using Verilog HDL**

## 📖 Project Description

This project implements a **24-hour digital clock using Verilog HDL**. The clock keeps track of hours, minutes, and seconds and automatically updates the time according to the input clock signal.

The design also includes a reset function that sets the clock to `00:00:00`.

## 🎯 Objectives

* Design a digital clock using Verilog HDL.
* Implement hours, minutes, and seconds counters.
* Implement a 24-hour clock format.
* Implement reset functionality.
* Verify the design using a testbench.
* Observe the simulation output.

## ⚙️ Working Principle

The digital clock uses three counters:

### Seconds

The seconds counter counts from:

```text
0 to 59
```

When seconds reach `59`, they return to `0` and the minutes counter increases by `1`.

### Minutes

The minutes counter counts from:

```text
0 to 59
```

When minutes reach `59`, they return to `0` and the hours counter increases by `1`.

### Hours

The hours counter counts from:

```text
0 to 23
```

When the clock reaches:

```text
23:59:59
```

the next value becomes:

```text
00:00:00
```

## 🔄 Clock Sequence

```text
00:00:00
     ↓
00:00:01
     ↓
00:00:02
     ↓
   ...
00:00:59
     ↓
00:01:00
     ↓
   ...
23:59:59
     ↓
00:00:00
```

## 🔌 Inputs

| Input   |  Size | Description                |
| ------- | ----: | -------------------------- |
| `clk`   | 1 bit | Clock signal               |
| `reset` | 1 bit | Resets clock to `00:00:00` |

## 📤 Outputs

| Output    |   Size | Description          |
| --------- | -----: | -------------------- |
| `hours`   | 5 bits | Hours from 0 to 23   |
| `minutes` | 6 bits | Minutes from 0 to 59 |
| `seconds` | 6 bits | Seconds from 0 to 59 |

## 🛠️ Technologies Used

* Verilog HDL
* Icarus Verilog
* ModelSim / Vivado
* GTKWave (optional)
* GitHub

## 📂 Project Structure

```text
Digital-Clock-Verilog/
│
├── README.md
├── digital_clock.v
├── digital_clock_tb.v
└── simulation_output.txt
```

## 📄 File Description

| File                    | Description                     |
| ----------------------- | ------------------------------- |
| `README.md`             | Project documentation           |
| `digital_clock.v`       | Main digital clock Verilog code |
| `digital_clock_tb.v`    | Testbench for verification      |
| `simulation_output.txt` | Simulation result               |

## 🧪 Test Cases

| Test              | Expected Result |
| ----------------- | --------------- |
| Reset             | `00:00:00`      |
| Seconds increment | `00:00:01`      |
| 59 seconds        | `00:01:00`      |
| 59 minutes        | Next hour       |
| 23:59:59          | `00:00:00`      |

## ▶️ Simulation

Using Icarus Verilog, compile the design and testbench:

```bash
iverilog -o digital_clock_sim digital_clock.v digital_clock_tb.v
```

Run the simulation:

```bash
vvp digital_clock_sim
```

The output displays the current simulated time.

## 📊 Example Simulation Output

```text
Time
-------------
00:00:01
00:00:02
00:00:03
00:00:04
00:00:05
00:00:06
00:00:07
00:00:08
00:00:09
00:00:10
```

## 🔄 Reset Operation

When:

```text
reset = 1
```

the clock is reset to:

```text
hours   = 00
minutes = 00
seconds = 00
```

Therefore:

```text
00:00:00
```

## ✅ Advantages

* Simple and easy to understand.
* Uses basic sequential logic.
* Supports a 24-hour format.
* Includes reset functionality.
* Easy to simulate.
* Suitable for FPGA and digital electronics learning.

## 📚 Applications

Digital clock concepts are used in:

* Digital watches
* Electronic clocks
* Microcontroller systems
* FPGA projects
* Embedded systems
* Digital timers

## 🏁 Conclusion

The 24-hour Digital Clock was successfully designed using Verilog HDL. The clock maintains hours, minutes, and seconds and automatically rolls over from `23:59:59` to `00:00:00`. The testbench verifies the operation through simulation.

## 👩‍💻 Author

**ECE Student**

## 🔑 Keywords

`Verilog` `Digital Clock` `HDL` `FPGA` `Digital Electronics` `VLSI` `GitHub`
