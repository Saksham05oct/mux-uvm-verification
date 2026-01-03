module Mux(
    input logic [1:0] sel,
    input logic [3:0] inp,
    output logic out
);
    always_comb begin
        case(sel)
            2'b00: out = inp[0];
            2'b01: out = inp[1];
            2'b10: out = inp[2];
            2'b11: out = inp[3];
        endcase
    end
endmodule