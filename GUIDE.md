# Verilog Workflow: Icarus Verilog + GTKWave

**Write → Compile → Run → View**

---

## Step 1: Create a project folder

```bash
mkdir -p ~/Projects/HDL-VERILOG/and_gate && cd ~/Projects/HDL-VERILOG/and_gate
```

## Step 2: Write the design: `and_gate.v`

```verilog
`timescale 1ns/1ns
module and_gate (
    input  wire a,
    input  wire b,
    output wire y
);
    assign y = a & b;
endmodule
```

## Step 3: Write the testbench: `and_gate_tb.v`

```verilog
`timescale 1ns/1ns
module and_gate_tb;
    reg  a, b;
    wire y;

    and_gate dut (.a(a), .b(b), .y(y));

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, and_gate_tb);
        $monitor("t=%0t a=%b b=%b y=%b", $time, a, b, y);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;
        $finish;
    end
endmodule
```

## Step 4: Compile and run

```bash
iverilog -Wall -o sim.vvp *.v
```

```bash
vvp sim.vvp
```

Expected output:

```
t=0 a=0 b=0 y=0
t=10 a=0 b=1 y=0
t=20 a=1 b=0 y=0
t=30 a=1 b=1 y=1
```

## Step 5: View the waveform

```bash
gtkwave wave.vcd &
```

1. Click **`and_gate_tb`** in the top-left panel.
2. Select all signals below it and click **Append**.
3. Click **Zoom Fit**.

After editing code: repeat Step 4, then press **Ctrl+Shift+R** in GTKWave to reload.

---

## Every new project

1. New folder in `~/Projects/HDL-VERILOG`
2. `name.v` (design) + `name_tb.v` (testbench)
3. Testbench must include `$dumpfile`, `$dumpvars` and `$finish`
4. Run Step 4 and Step 5

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| `Unknown module type` | Design file missing from the folder or misspelled module name |
| Signal shows `x` | Signal never given a value: initialise it or apply reset |
| Simulation never stops | Add `$finish;` (Ctrl+C to stop) |
| No `wave.vcd` | Add `$dumpfile` and `$dumpvars` to the testbench |
| `not a valid l-value` | Signal assigned in `always`/`initial` must be `reg` |
