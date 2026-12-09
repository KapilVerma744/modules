`include "spi_master.v"
`include "spi_slave.v"
`include "spi_SCLK.v"

module spi_top(clk,data_in_m,data_in_s,rst,start,done_data);

input [7:0] data_in_m;
input [7:0] data_in_s;
input rst,start,clk;
output done_data;

wire mosi_wire;
wire miso_wire;
wire cs_wire;
wire sclk_wire;

master m1(data_in_m,clk,start,miso_wire,rst,mosi_wire,cs_wire,done_data);

slave s1(data_in_s,clk,start,cs_wire,rst,mosi_wire,miso_wire);

SCLK sclk1(clk,rst,sclk_wire);

endmodule
