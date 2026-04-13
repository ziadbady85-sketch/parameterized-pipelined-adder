module par_pip_full_half_adder #(parameter WIDTH=4 ,
	                             parameter PIPLINE_ENAPLE=1 ,
	                             parameter USE_FULL_ADDER=1 )(
	input clk , cin , rst ,
	input [WIDTH-1:0] a , b ,
	output reg [WIDTH-1:0] sum ,
	output reg cout);

generate
	
	if (PIPLINE_ENAPLE) begin
		always @(posedge clk) begin
			if (rst) begin
				sum <= 0 ;
				cout <= 0 ;
				
			end
			else begin
			    if (USE_FULL_ADDER) 
			    	{cout,sum} = a + b + cin ;
			    
			    else 
			        {cout,sum} = a + b  ;
				
			end
		end
	end

	else begin
	  always @(*) begin
		if (USE_FULL_ADDER) 
			{cout,sum} = a + b + cin ;
			    
		else 
			{cout,sum} = a + b  ;
	  end
	end
endgenerate

endmodule