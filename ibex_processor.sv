
module ibex_processor #(
    parameter DATA_WIDTH = 32,
    parameter NUM_REGS = 8
)(
    input  logic clk,
    input  logic reset,
    output logic [DATA_WIDTH-1:0] result,
    output logic done
);

    logic [DATA_WIDTH-1:0] registers [0:NUM_REGS-1];

    logic [1:0] state;
    logic [2:0] program_counter;

    logic [DATA_WIDTH-1:0] instruction;

    localparam FETCH   = 2'b00;
    localparam DECODE  = 2'b01;
    localparam EXECUTE = 2'b10;

    always_ff @(posedge clk or posedge reset) begin

        if (reset) begin
            state <= FETCH;
            program_counter <= 0;
            result <= 0;
            done <= 0;

            registers[0] <= 0;
            registers[1] <= 10;
            registers[2] <= 20;
            registers[3] <= 5;
            registers[4] <= 0;
            registers[5] <= 0;
            registers[6] <= 0;
            registers[7] <= 0;

            instruction <= 0;
        end

        else begin

            case (state)

                FETCH: begin
                    instruction <= program_counter;
                    state <= DECODE;
                end

                DECODE: begin
                    state <= EXECUTE;
                end

                EXECUTE: begin

                    case (program_counter)

                        0: result <= registers[1] + registers[2];

                        1: result <= registers[1] - registers[2];

                        2: result <= registers[1] & registers[2];

                        3: result <= registers[1] | registers[2];

                        4: result <= registers[1] ^ registers[3];

                        default: result <= 0;

                    endcase

                    if (program_counter == 4) begin
                        done <= 1;
                    end
                    else begin
                        program_counter <= program_counter + 1;
                    end

                    state <= FETCH;

                end

                default: state <= FETCH;

            endcase

        end
    end

endmodule
