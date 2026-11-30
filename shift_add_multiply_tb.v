`include "add_shift.v"
module a_s_tb;

reg [7:0] q,m;
reg rst,start,clk;
wire [16:0] out;
wire done;

add_shift as1(rst,clk,q,start,m,out,done);

always begin
clk = 1;    #5;
clk = 0;    #5;
end

initial begin 
	rst = 1;	
	repeat(2)@(posedge clk);
	rst = 0;
	
	

    q = 255;
    m = 255;
    start = 1;
    repeat(2)@(posedge clk)
	start = 0;
	
    wait(done);
	q = 10;
	m = 10;
	start = 1;
	repeat(2)@(posedge clk);
	start = 0;
	
    //start = 0;

end



initial begin
	#300;
	$finish;
end

endmodule
