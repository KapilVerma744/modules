module slave(s_data_in,sclk,start,cs,rst,mosi,miso);

input [7:0] s_data_in;
input sclk,rst,start;
input cs;
input mosi;
output reg miso;

reg [7:0] s_data;
reg [7:0] m_data;
reg [3:0] bit_count;

always@(*) begin
	if(rst) begin 
		miso <= 0;
		m_data <= 0;
		s_data <= 0;
		bit_count <= 0;
	end
	else begin 
	s_data <= s_data_in;
	end
	
end

always@(negedge sclk) begin
	if(cs == 0) begin	
		m_data[bit_count] <= mosi;	
		miso <= s_data[bit_count];		
		bit_count <= bit_count + 1'b1;	
		if(bit_count == 8) begin
			miso <= 0;
		end
		
	end
	else begin
		miso <= 0;
		m_data <= 0;
		bit_count <= 0;
	end	
end

endmodule
	
	
	
			
