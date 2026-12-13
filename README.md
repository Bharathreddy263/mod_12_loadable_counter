# MOD-12 Loadable Up-Down Counter – SystemVerilog Verification

## 📌 Project Overview

This project focuses on the functional verification of a **MOD-12 Loadable Up-Down Counter** using SystemVerilog.

A MOD-12 counter counts from 0 to 11 in both upward and downward directions. It also supports synchronous reset and parallel loading of a predefined binary value.

The verification environment is developed using SystemVerilog testbench components to generate randomized stimulus, drive inputs, monitor DUT signals, predict expected outputs, and compare actual results.

## 🎯 Project Objectives

- Verify MOD-12 up-counting and down-counting operations.
- Verify synchronous reset functionality.
- Verify parallel load functionality.
- Generate randomized test scenarios.
- Implement a reference model to predict expected counter values.
- Compare expected and actual outputs using a scoreboard.
- Measure functional coverage using covergroups and cross coverage.

## ⚙️ Design Specifications

| Signal | Description |
|---|---|
| `clk` | Clock input |
| `rst` | Synchronous reset |
| `load` | Parallel load enable |
| `bin[3:0]` | Binary input data |
| `up_down` | Selects up/down counting |
| `count[3:0]` | Counter output |

### Operating Modes

| Condition | Operation |
|---|---|
| `rst = 1` | Reset counter to 0 |
| `load = 1` | Load binary input |
| `up_down = 0` | Up counting (0 to 11) |
| `up_down = 1` | Down counting (11 to 0) |

**Note:** Reset has the highest priority, followed by load.

## 🏗️ Verification Environment Architecture

The testbench follows a modular, SystemVerilog-based verification architecture.

### Testbench Components

1. **Generator (`cnt_gen`)**
   - Generates randomized transactions.
   - Uses constraints to control input distributions.
   - Sends transactions to the driver through a mailbox.

2. **Driver (`cnt_drv`)**
   - Receives transactions from the generator.
   - Drives DUT inputs through a virtual interface and clocking block.

3. **Write Monitor (`cnt_wr_mon`)**
   - Monitors DUT input signals.
   - Sends sampled input transactions to the reference model.

4. **Read Monitor (`cnt_rd_mon`)**
   - Monitors the counter output.
   - Sends actual output transactions to the scoreboard.

5. **Reference Model (`cnt_ref`)**
   - Predicts expected counter values.
   - Models reset, load, up-counting, and down-counting operations.

6. **Scoreboard (`cnt_sb`)**
   - Compares expected and actual counter outputs.
   - Reports matching and mismatching results.
   - Tracks the number of verified transactions.

7. **Environment (`env`)**
   - Instantiates and connects all verification components.
   - Controls the overall testbench execution.

8. **Test (`cnt_test`)**
   - Configures the number of transactions.
   - Builds and runs the verification environment.

## 📊 Functional Coverage

Functional coverage is implemented using SystemVerilog covergroups.

The following coverage points are included:

- Reset active and inactive conditions.
- Load active and inactive conditions.
- Up-counting and down-counting operations.
- Binary input values from 2 to 10.
- Cross coverage of reset, load, direction, and binary input.

A cross coverage model is used to analyze combinations of the selected control signals and input values.

## 🧪 Test Scenarios

The verification environment is configured to generate 100 transactions.

The main scenarios include:

- Reset operation.
- Parallel loading of binary data.
- Up-counting from 0 to 11.
- Down-counting from 11 to 0.
- Counter rollover from 11 to 0.
- Counter underflow from 0 to 11.
- Randomized combinations of control signals.

## 🛠️ Tools and Technologies

- **HDL:** Verilog
- **Verification Language:** SystemVerilog
- **Simulation Tools:** Synopsys VCS / Siemens QuestaSim
- **Waveform Debugging:** Synopsys Verdi
- **Coverage:** Functional Coverage
- **Build Automation:** Makefile
- **Operating System:** Linux

## 📁 Project Structure

```text
MOD12_Loadable_UpDown_Counter/
│
├── rtl/
│   └── counter.v
│
├── env/
│   ├── cnt_trans.sv
│   ├── cnt_gen.sv
│   ├── cnt_drv.sv
│   ├── cnt_wr_mon.sv
│   ├── cnt_rd_mon.sv
│   ├── cnt_ref.sv
│   ├── cnt_sb.sv
│   └── env.sv
│
├── env_lib/
│   └── interface.sv
│
├── test/
│   ├── cnt_pkg.sv
│   ├── cnt_test.sv
│   └── cnt_top.sv
│
├── Makefile
└── README.md
```

## ▶️ Simulation Instructions

### Using Synopsys VCS

1. Clone the repository:

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
```

2. Navigate to the project directory:

```bash
cd MOD12_Loadable_UpDown_Counter
```

3. Compile the design and testbench:

```bash
make sv_cmp
```

4. Run Test Case 1:

```bash
make TC1
```

5. Run Test Case 2:

```bash
make TC2
```

6. View coverage reports:

```bash
make covhtml
```

### Using QuestaSim

Change the simulator setting in the Makefile:

```makefile
SIMULATOR = Questa
```

Then run:

```bash
make sv_cmp
make TC1
```

## 📈 Expected Verification Results

The simulation provides:

- Randomized transaction generation.
- Expected counter values from the reference model.
- Actual counter values from the DUT.
- Scoreboard comparison results.
- Functional coverage information.
- Verification transaction statistics.

## 🚀 Future Enhancements

- Extend the verification environment using UVM.
- Add SystemVerilog Assertions (SVA).
- Improve functional coverage closure.
- Add directed and corner-case test scenarios.
- Automate regression testing.
- Generate detailed verification reports.

## 👨‍💻 Author

**Bharath Reddy**

Electronics and Communication Engineering (ECE)  
Aspiring VLSI Design Verification Engineer

**Skills:** Verilog | SystemVerilog | RTL Verification | Functional Coverage | Testbench Development

---

⭐ If you find this project useful, feel free to explore the repository and provide feedback.

#SystemVerilog #Verilog #VLSI #DesignVerification #RTLVerification #FunctionalCoverage #ASICVerification
