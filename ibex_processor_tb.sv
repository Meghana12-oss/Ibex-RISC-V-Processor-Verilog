
`timescale 1ns/1ps

module ibex_processor_tb;

    logic clk;
    logic reset;

    logic [31:0] result;
    logic done;

    ibex_processor uut (
        .clk(clk),
        .reset(reset),
        .result(result),
        .done(done)
    );

    always #5 clk = ~clk;

    initial begin

        $dumpfile("ibex_waveform.vcd");
        $dumpvars(0, ibex_processor_tb);

        clk = 0;
        reset = 1;

        #10;
        reset = 0;

        wait(done == 1);

        #10;

        $display("----------------------------");
        $display("IBEX PROCESSOR SIMULATION");
        $display("----------------------------");
        $display("Final Result = %0d", result);
        $display("Done = %b", done);
        $display("----------------------------");

        $finish;

    end

    initial begin
        $monitor("Time=%0t | Reset=%b | Result=%0d | Done=%b",
                 $time, reset, result, done);
    end

endmodule
