module dpram#(   // Dual clock synchronous dual port RAM.
parameter WIDTH = 8,
          DEPTH = 256
)
  (input clk_a,reset_a,
  input [WIDTH-1:0] addr_a,
  input [WIDTH-1:0] data_in_a,
  output reg [WIDTH-1:0] data_out_a,

  input clk_b,reset_b,
  input [WIDTH-1:0] addr_b,//[WIDTH-1:0] valid for 8bit data only because depth is 256 we required 8 address bit.
  input [WIDTH-1:0] data_in_b,//but if the width change the number of address bit also chenge but we don't want it because still we have 256 location
  output reg [WIDTH-1:0] data_out_b,

  input wr_en_a,
  input rd_en_a,

  input wr_en_b,
  input rd_en_b
);


reg [WIDTH-1:0] mem[0:DEPTH-1];

always @(posedge clk_b or posedge reset_b) begin
    if(reset_b)
        data_out_b <= 0;
    else if(wr_en_b)
        mem[addr_b] <= data_in_b;
    else if(rd_en_b)
        data_out_b <= mem[addr_b];
end
always @(posedge clk_a or posedge reset_a) begin
    if(reset_a)
        data_out_a <= 0;
    else if(wr_en_a)
        mem[addr_a] <= data_in_a;
    else if(rd_en_a)
        data_out_a <= mem[addr_a];
end
always @(*) begin
    if(wr_en_a && wr_en_b && (addr_a == addr_b))
        $error("Write collision detected!");//display pela thse because it first layer ma thai and monitor last layer ma.
end
endmodule
