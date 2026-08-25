`timescale 1s/1ms

module digital_clock_tb;

    reg clk;
    reg reset;

    wire [4:0] hours;
    wire [5:0] minutes;
    wire [5:0] seconds;

    // Instantiate Digital Clock
    digital_clock uut (
        .clk(clk),
        .reset(reset),
        .hours(hours),
        .minutes(minutes),
        .seconds(seconds)
    );

    // Clock generation
    initial begin
        clk = 0;

        forever #0.5 clk = ~clk;
    end

    // Display clock
    initial begin

        $display("Time");
        $display("-------------");

        // Reset
        reset = 1;
        #1;

        reset = 0;

        // Display several clock values
        repeat (10) begin
            #1;
            $display("%02d:%02d:%02d",
                     hours, minutes, seconds);
        end

        $finish;
    end

endmodule