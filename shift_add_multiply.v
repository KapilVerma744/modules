module add_shift(rst,clk,q,start,m,out,done);

input [7:0] q,m;
input rst,start,clk;
output reg [16:0] out;
output reg done;

reg [7:0] Q,M;
reg [16:0] A;
reg [3:0] index;
reg [1:0] state;

parameter start_state = 2'b00;
parameter data_state = 2'b01;
parameter calculation_state = 2'b10;
parameter stop_state = 2'b11;

always@(*) begin
  case(state)
  
    start_state: begin
    end
     
     calculation_state: begin
        if(index == 4'b1000)
            state <= stop_state;
        else 
            state <= calculation_state;
      end
         
      stop_state: begin     
      end
      
      default:
        state = state;

    endcase
end
      
always@(posedge clk or posedge rst) begin
    if(rst) begin
		Q <= 0;
		M <= 0;
		A <= 0;
		index <= 0;
		out <= 0;
		state <= start_state;
	end

	else begin
	case(state)
		start_state: begin
		      Q <= q;
			  M <= m;
			  A <= 0;
			  out <= 0;
			  done <= 0;
			  state <= calculation_state;
//			  if(done == 0) begin
//			     if(start) begin
//                     state <= calculation_state;
//                 end
//              end
          end

		calculation_state: begin
			if(Q[index] == 1) begin
				//a[15:8] = A[15:8]+M;
				//A = A+a;
				A[16:8] = A[16:8]+M;
				A = A >> 1;
				index = index + 1'b1;
				
			end
			else begin
				A = A >> 1;
				index = index + 1'b1;
			end
			end


		stop_state: begin
			out <= A;
            index <= 3'b0;
            state <= start_state;
            done <= 1;
		end

   	 endcase 
	end
  end

endmodule
