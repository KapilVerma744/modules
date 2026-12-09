`include "spi_top.v"

module spi_tb;

reg rst,start,clk;
reg [7:0] data_in_s,data_in_m;
wire done;

spi_top tb1(clk,data_in_m,data_in_s,rst,start,done);



always begin
	#5; clk = ~clk;
end

initial begin
	$fsdbDumpfile("spi.fsdb");
	$fsdbDumpvars(0, spi_tb);
end

initial begin
	clk = 0;
	start = 0;
	rst = 1;
	repeat(2)@(posedge clk);
	rst = 0;

	data_in_m = 8'b10101011;
	data_in_s = 8'b11100011;

	start = 1;  
	repeat(2)@(posedge clk);
	start = 0;
	
	wait(done);
	repeat(1)@(posedge clk);
	
	data_in_m = 455;
	data_in_s = 555;
	
	start = 1;  
	repeat(2)@(posedge clk);
	start = 0;
	end
	

initial begin
	//wait(done);
	#300;
	$finish;

end

endmodule
