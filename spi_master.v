module master(m_data_in,sclk,start,miso,rst,mosi,cs,done);

input [7:0] m_data_in;
input sclk,rst;
input start;
input miso;
output reg mosi;
output reg done;
output reg cs;

parameter idle_state = 2'b00;
parameter start_state = 2'b01;
parameter data_exchange = 2'b10;
parameter stop_state = 2'b11;

reg [7:0] master_data;
reg [7:0] slave_data;
reg [3:0] bit_count;
reg [1:0] state;

always@(*) begin
        if(rst) begin
                mosi <= 0;
                master_data <= 0;
                bit_count <= 0;
                slave_data <= 0;
                state <= 0;
                done <= 0;
                cs <= 1;
        end

        else begin
                case(state)
                idle_state: begin
                        if(start) begin
                                state <= start_state;
                        end
                end
                
                start_state: begin
                        master_data <= m_data_in;
                        bit_count <= 0;
                        slave_data <= 0;
                        done <= 0;                      
                end

                data_exchange: begin
                end

                stop_state: begin
                end

                endcase
        end
end

always@(posedge sclk) begin
        case(state)
                idle_state: begin
                	mosi <= 0;
                end
                start_state: begin
         		mosi <= 0;	       	
                	state <= data_exchange;
                end

                data_exchange: begin
                        cs <= 0;
                                if(bit_count == 4'b1001) begin
                                       bit_count <= 0;
                                       cs <= 1;
                                       mosi <= 0;
                                       state <= stop_state;
                                end
                                else begin                      
                                        mosi <= master_data[bit_count];                                 
                                        if(bit_count != 0) begin
                                        	slave_data[bit_count-1] <= miso;
                                        end
                                        if(bit_count == 8) begin
                                        	mosi <= 0;
                                        end
                                        
                                        bit_count <= bit_count + 1'b1;
                                                
                                end
                        end
                
                stop_state: begin
             		done <= 1;
                        state <= idle_state;
                end
        endcase
        
end

endmodule
