# EC1801-DLC-EXP1

## EXPERIMENT 1
### MINIMIZATION AND IMPLEMENTATION OF BOOLEAN FUNCTION

## Aim
To minimize and implement a Boolean function using logic gates and verify the functionality using Synopsys VCS and DVE.

## Software Required
- Synopsys VCS
- Synopsys DVE
- Linux Terminal
- Verilog HDL

## Boolean Function
Consider the Boolean function:

$$F(A,B) = \Sigma m(0,1,3)$$

The minimized Boolean expression is:

$$F = A' + B$$

The function is implemented using Verilog HDL.

## Files Used
| File | Description |
| :--- | :--- |
| `fun.v` (`exp1_boolean_min.v`) | Verilog design file |
| `tb.v` (`exp1_boolean_min_tb.v`) | Verilog testbench |
| `fun.vcd` (`exp1_boolean_min.vcd`) | VCD waveform dump generated during simulation |

## 1. Verilog Design File (`fun.v`)
```verilog
// gedit fun.v
module fun (
    input wire A,
    input wire B,
    output wire F
);
    assign F = (~A) | B; // F = A' + B
endmodule
```

## 2. Testbench (`tb.v`)
```verilog
// gedit tb.v
module tb;
    reg A, B;
    wire F;

    // Instantiate the design under test (DUT)
    fun uut (
        .A(A),
        .B(B),
        .F(F)
    );

    initial begin
        // ---- VCD dump setup ----
        $dumpfile("fun.vcd"); // name of the VCD file to be generated
        $dumpvars(0, tb);     // dump all signals in this testbench hierarchy

        // ---- Apply all 4 input combinations ----
        $monitor("Time=%0t A=%b B=%b | F=%b", $time, A, B, F);
        A = 0; B = 0; #10;
        A = 0; B = 1; #10;
        A = 1; B = 0; #10;
        A = 1; B = 1; #10;
        #10 $finish;
    end
endmodule
```

## 3. Truth Table
| A | B | A' | F = A' + B |
| :---: | :---: | :---: | :---: |
| 0 | 0 | 1 | **1** |
| 0 | 1 | 1 | **1** |
| 1 | 0 | 0 | **0** |
| 1 | 1 | 0 | **1** |

## 4. Simulation Procedure

**STEP 1 – Open Terminal**
Open a terminal in the experiment folder (`bash`).

**STEP 2 – Load Synopsys Environment**
```bash
source /synopsys/start.sh
```

**STEP 3 – Compile Using VCS**
```bash
vcs fun.v tb.v -full64
```
If compilation is successful, VCS generates the simulation executable:
`simv`

**STEP 4 – Run Simulation**
```bash
./simv
```
The terminal displays the input combinations and corresponding output `F`.
A VCD waveform file is also generated:
`fun.vcd`

**STEP 5 – Open DVE**
```bash
dve -full64
```
Other option:
```bash
dve -full64 &
```
A DVE environment will open.

## 5. DVE Waveform Verification
In DVE:
1. Open the testbench hierarchy.
2. Locate the signals:
   - `A`
   - `B`
   - `F`
3. Add the signals to the waveform window.
4. Run/inspect the waveform.
5. Verify that `F = 1` whenever `A = 0` (regardless of `B`), since `A' = 1` dominates the OR expression.
6. Verify that `F = 1` whenever `B = 1` (regardless of `A`), since `B` alone can force the OR output high.
7. Verify that `F = 0` only when `A = 1` AND `B = 0` — this is the single combination where both `A'` and `B` are `0`.

The waveform should agree with the truth table.

## 6. Expected Result
The Boolean function $F(A,B) = \Sigma m(0,1,3)$ was minimized to $F = A' + B$ and successfully implemented using Verilog HDL.
The design was compiled and simulated using Synopsys VCS, and the functionality was verified using DVE waveform analysis.

### Output (DVE Waveform)
![DVE Waveform](dve_waveform.png)

## 7. Viva-Voce Questions
1. What is Boolean function minimization?
2. What is a minterm?
3. What is a Karnaugh map?
4. Why is Boolean minimization required?
5. What are universal gates?
6. What is the difference between SOP and POS?
7. What is the purpose of a Verilog testbench?
8. Why is a VCD file generated?
9. What is the purpose of `./simv`?
10. What is the purpose of DVE?
11. What is the difference between simulation and synthesis?
12. What is the purpose of `$dumpfile`?
13. What is the purpose of `$dumpvars`?

## Result
Thus, the Boolean function was minimized, implemented using Verilog HDL, successfully simulated using Synopsys VCS, and verified using Synopsys DVE.
