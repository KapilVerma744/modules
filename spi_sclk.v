module SCLK(clk,rst,Sclk);

input clk,rst;
output Sclk;

reg [7:0] count;

always@(posedge clk) begin

	if(rst) begin 
		count <= 0;
	end

	else begin
		if(count == 100) begin
			count <= 0;
		end
		else begin
			count <= count + 1'b1;
		end
	end
end

assign Sclk = (count == 100) ? 1'b1 : 1'b0;

endmodule	
