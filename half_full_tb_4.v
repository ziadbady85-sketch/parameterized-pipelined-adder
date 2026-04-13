module par_pip_full_half_adder_tb_4();

parameter WIDTH=4 ;
parameter PIPLINE_ENAPLE=1 ;
parameter USE_FULL_ADDER=1 ;

reg clk , cin , rst ;
reg [WIDTH-1:0] a , b ;
reg [WIDTH-1:0] sum_gm ;
reg cout_gm ;
wire [WIDTH-1:0] sum ;
wire cout ;

par_pip_full_half_adder #(.WIDTH(WIDTH),.PIPLINE_ENAPLE(PIPLINE_ENAPLE),.USE_FULL_ADDER(USE_FULL_ADDER))
                     DUT (.clk(clk),.a(a),.b(b),.cin(cin),.rst(rst),.sum(sum),.cout(cout)) ;

initial begin
	clk = 0 ;
	forever #1 clk = ~clk ;
end                     

initial begin
	rst = 1  ;
	a   = 0  ;
	b   = 0  ;
	cin = 0  ;
	@(negedge clk) ;
	sum_gm=0 ;
	cout_gm=0;
	@(negedge clk) ;
	rst = 0 ;
	repeat(20) begin
		a   = $urandom_range(5,15) ;
		b   = $urandom_range(5,15) ;
		cin = $random ;
		@(negedge clk);
		{cout_gm,sum_gm} = a + b + cin ;

		if (sum != sum_gm && cout != cout_gm) begin
			$display ("ERORR") ;
			$stop ;
		end
	end 
	$stop;
end

endmodule