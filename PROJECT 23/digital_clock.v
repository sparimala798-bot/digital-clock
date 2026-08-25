module digital_clock (
    input clk,
    input reset,
    output reg [4:0] hours,
    output reg [5:0] minutes,
    output reg [5:0] seconds
);

    always @(posedge clk or posedge reset) begin

        if (reset) begin
            hours   <= 0;
            minutes <= 0;
            seconds <= 0;
        end

        else begin

            // Increment seconds
            if (seconds == 59) begin
                seconds <= 0;

                // Increment minutes
                if (minutes == 59) begin
                    minutes <= 0;

                    // Increment hours
                    if (hours == 23)
                        hours <= 0;
                    else
                        hours <= hours + 1;

                end
                else begin
                    minutes <= minutes + 1;
                end

            end
            else begin
                seconds <= seconds + 1;
            end

        end
    end

endmodule