`timescale 1ps/1ps
module dpram_tb;
parameter WIDTH = 8,
          DEPTH = 256;

reg clk_a, reset_a;
reg wr_en_a, rd_en_a;
reg [WIDTH-1:0] addr_a;
reg [WIDTH-1:0] data_in_a;
wire [WIDTH-1:0] data_out_a;

reg clk_b, reset_b;
reg wr_en_b, rd_en_b;
reg [WIDTH-1:0] addr_b;
reg [WIDTH-1:0] data_in_b;
wire [WIDTH-1:0] data_out_b;

dpram uut(
    .clk_a(clk_a),
    .reset_a(reset_a),
    .addr_a(addr_a),
    .data_in_a(data_in_a),
    .data_out_a(data_out_a),

    .clk_b(clk_b),
    .reset_b(reset_b),
    .addr_b(addr_b),
    .data_in_b(data_in_b),
    .data_out_b(data_out_b),

    .wr_en_a(wr_en_a),
    .rd_en_a(rd_en_a),

    .wr_en_b(wr_en_b),
    .rd_en_b(rd_en_b)
);

always #5 clk_a = ~clk_a;
always #7 clk_b = ~clk_b;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0,dpram_tb);
    $monitor("time=%0t | wr_a=%b rd_a=%b | wr_b=%b rd_b=%b | addr_a=%d data_in_a=%02h data_out_a=%02h | addr_b=%d data_in_b=%02h data_out_b=%02h",
             $time,
             wr_en_a, rd_en_a,
             wr_en_b, rd_en_b,
             addr_a, data_in_a, data_out_a,
             addr_b, data_in_b, data_out_b);

    clk_a = 0;
    clk_b = 0;
    reset_a = 1;
    reset_b = 1;
    wr_en_a = 0;
    rd_en_a = 0;
    wr_en_b = 0;
    rd_en_b = 0;
    addr_a = 0;
    addr_b = 0;
    data_in_a = 0;
    data_in_b = 0;

    #15;
    reset_a = 0;
    reset_b = 0;
    // Write AF at address 50 through Port A
    wr_en_a = 1;
    rd_en_a = 0;
    wr_en_b = 0;
    rd_en_b = 0;
    addr_a = 8'd50;
    data_in_a = 8'hAF;
    #10;

    // Read address 50 from both ports
    wr_en_a = 0;
    rd_en_a = 1;
    wr_en_b = 0;
    rd_en_b = 1; //t=25 arrive but wait for posedge previous one miss...to enter in this therefore wait for 35 posedge.
    addr_a = 8'd50;
    addr_b = 8'd50;//clock edge pr nai aave atle t=25 a dout_b=00 j aavse

    #10;
    // Write BD at address 100 through Port A
    wr_en_a = 1;
    rd_en_a = 0;
    wr_en_b = 0;
    rd_en_b = 0;
    addr_a = 8'd100;
    data_in_a = 8'hBD;

    #10;
    // Read address 100 from Port B
    wr_en_a = 0;
    rd_en_a = 0;
    wr_en_b = 0;
    rd_en_b = 1;
    addr_b = 8'd100;// address change but wait for posedge clk_b. no update at t=45

    #10;
    // Write CE at address 150 through Port A
    wr_en_a = 1;
    rd_en_a = 0;
    wr_en_b = 0;
    rd_en_b = 0;
    addr_a = 8'd150;
    data_in_a = 8'hCE;

    #10;
    // Read address 150 from Port B
    wr_en_a = 0;
    rd_en_a = 0;
    wr_en_b = 0;
    rd_en_b = 1;
    addr_b = 8'd150;

    #10;
    // Simultaneous write collision test
    wr_en_a = 1;
    rd_en_a = 0;
    wr_en_b = 1;
    rd_en_b = 0;
    addr_a = 8'd200;
    addr_b = 8'd200;
    data_in_a = 8'hAA;
    data_in_b = 8'h55;

    #20;
    // Read collision address from both ports
    wr_en_a = 0;
    rd_en_a = 1;
    wr_en_b = 0;
    rd_en_b = 1;
    addr_a = 8'd200;
    addr_b = 8'd200;
    #20;
    $finish;
end
endmodule


// `timescale 1ps/1ps
// module dpram_tb;
// parameter WIDTH = 8,
//           DEPTH = 256;
// reg clk_a,reset_a;
// reg rd_en,wr_en;
// reg [WIDTH-1:0] addr_a;
// reg [WIDTH-1:0] data_in_a;
// wire [WIDTH-1:0] data_out_a;

// reg clk_b,reset_b;
// reg [WIDTH-1:0] addr_b;
// wire [WIDTH-1:0] data_out_b;

// dpram uut(
//     .clk_a(clk_a),
//     .reset_a(reset_a),
//     .data_out_a(data_out_a),
//     .data_in_a(data_in_a),
//     .addr_a(addr_a),
//     .rd_en(rd_en),
//     .wr_en(wr_en),
    
//     .clk_b(clk_b),
//     .reset_b(reset_b),
//     .data_out_b(data_out_b),
//     .addr_b(addr_b)
// );

// always #5 clk_a = ~clk_a;
// always #7 clk_b = ~clk_b;
// // always @(posedge clk_a) begin
// //     $display("time=%0t wr_en=%b rd_en=%b addr_a=%d mem=%h",
// //               $time, wr_en, rd_en, addr_a, uut.mem[addr_a]); //temporarly checking
// //end
// initial begin
//     $dumpfile("wave.vcd");
//     $dumpvars(0,dpram_tb);
//     $monitor("time=%0t |wr_en=%b | rd_en=%b | addr_a=%d | data_in_a=%02h | data_out_a=%02h | addr_b=%d | data_out_b=%02h"
//                  ,$time,wr_en,rd_en,addr_a,data_in_a,data_out_a,addr_b,data_out_b);
//     clk_a = 0;
//     clk_b = 0;
//     reset_a =1;
//     reset_b =1;
//     addr_a = 0;
//     addr_b = 0;
//     wr_en = 0;
//     rd_en = 0;

//     #15 reset_a = 0; reset_b = 0;
     
//      @(posedge clk_a) #1;
//      wr_en = 1;
//      rd_en =0;
//      addr_a = 8'd50;
//      data_in_a = 8'hAF; 
//      #10;
//      @(posedge clk_a) #1;//t=25 arrive but wait for posedge...to enter in this therefore wait for 35 posedge.
//      wr_en = 0;
//      rd_en = 1;
//      addr_a = 8'd50;
//      addr_b = 8'd50; //clock edge pr nai aave atle t=25 a dout_b=00 j aavse
//      #10;
//      @(posedge clk_a) #1;
//      wr_en = 1;
//      rd_en = 1;
//      addr_a = 8'd100;
//      data_in_a = 8'hBD; 
//      #10;
//      @(posedge clk_b) #1;
//      rd_en = 1;
//      wr_en = 0;
//      addr_b = 8'd100;// address change but wait for posedge clk_b. no update at t=45
//       #10;
//      @(posedge clk_a) #1;
//      wr_en = 1;
//      rd_en = 0;
//      addr_a = 8'd150;
//      data_in_a = 8'hCE; 
//      #10;
//      @(posedge clk_b) #1;
//       rd_en = 1;
//       wr_en = 0;
//      addr_b = 8'd150;

//      #20 $finish;
// end
// endmodule

