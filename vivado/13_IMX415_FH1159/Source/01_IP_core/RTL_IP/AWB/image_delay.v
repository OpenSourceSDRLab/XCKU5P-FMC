module image_delay #(
    parameter IMG_HEIGHT    =2160,
    parameter IMG_WIDTH     =3840,
    parameter DATA_WIDTH    =128,
    parameter DELAY_CYCLE   =68						
	)
	(


    input               	axi_video_clk				,          // Clock
    input               	axi_reset_n					,            // Active-low reset

    // ================= Input ports =================
    input       [119:0] 	axis_video_data_delay_in	, 
    input               	axis_video_TDEST			,
    input               	axis_video_TID				,
    input       [ 14:0]  	axis_video_TKEEP			,
    input               	axis_video_TLAST			,
    input       [ 14:0]     axis_video_TSTRB			,
    input               	axis_video_TUSER			,
    input               	axis_video_TVALID			,

    // ================= Output ports =================
    output  wire [119:0]	axis_video_data_delay_out	,
    output  wire        	axis_video_TDEST_out		,
    output  wire        	axis_video_TID_out			,
    output  wire [ 14:0] 	axis_video_TKEEP_out		,
    output  wire        	axis_video_TLAST_out		,
    output  wire [ 14:0]  	axis_video_TSTRB_out		,
    output  wire        	axis_video_TUSER_out		,
    output  wire        	axis_video_TVALID_out		
	
	
	
	);
	
	
	localparam IMG_WIDTH_4x = ( 3840 >>2) ;   //4 pixels per clock, so divide by 4
	
	
	reg	[ 9:0]	 	h_cnt		;
	reg	[11:0]		v_cnt		;
	
	reg [9:0]		rd_address	;
	reg				rd_flag		;
	reg [9:0]		wr_address	;
	reg 			wr_flag		;
	reg				tuser_flag	;
	reg [14:0]		axis_video_TKEEP_out_reg	;
	reg [14:0]		axis_video_TSTRB_out_reg	;
	
	
	
	
	


	reg [DELAY_CYCLE-1:0] axis_video_TDEST_shift;
	reg [DELAY_CYCLE-1:0] axis_video_TID_shift;
	reg [DELAY_CYCLE-1:0] axis_video_TLAST_shift;
	reg [DELAY_CYCLE-1:0] axis_video_TUSER_shift;
	reg [DELAY_CYCLE-1:0] axis_video_TVALID_shift;

	// Delay of 68 clock cycles
	always @(posedge axi_video_clk or negedge axi_reset_n) begin
		if (!axi_reset_n) begin
			axis_video_TDEST_shift  <= 0;
			axis_video_TID_shift    <= 0;
			axis_video_TLAST_shift  <= 0;
			axis_video_TUSER_shift  <= 0;
			axis_video_TVALID_shift <= 0;
		end
		else begin
			axis_video_TDEST_shift  <= {axis_video_TDEST_shift [DELAY_CYCLE-2:0],  axis_video_TDEST};
			axis_video_TID_shift    <= {axis_video_TID_shift   [DELAY_CYCLE-2:0],  axis_video_TID  };
			axis_video_TLAST_shift  <= {axis_video_TLAST_shift [DELAY_CYCLE-2:0],  axis_video_TLAST};
			axis_video_TUSER_shift  <= {axis_video_TUSER_shift [DELAY_CYCLE-2:0],  axis_video_TUSER};
			axis_video_TVALID_shift <= {axis_video_TVALID_shift[DELAY_CYCLE-2:0],  axis_video_TVALID};
		end
	end
	
	//Extra one-cycle delay for the data
	reg [119:0]		axis_video_data_delay_in_reg	;
	always @(posedge axi_video_clk or negedge axi_reset_n) begin
		if(!axi_reset_n)
			axis_video_data_delay_in_reg <= 1'b0;
		else
			axis_video_data_delay_in_reg <= axis_video_data_delay_in;
	end
	
	
	
	
	
	
	//Extra delay of KEEP, captured at MSB-1 of the shift register so that KEEP is all ones (all bytes valid)
	always @(posedge axi_video_clk or negedge axi_reset_n) 
	begin
		if (!axi_reset_n)
			axis_video_TKEEP_out_reg <= 15'd0;
		else if(axis_video_TVALID_shift[66] )
			axis_video_TKEEP_out_reg <= 15'b111_1111_1111_1111 ;
		else
			axis_video_TKEEP_out_reg <= 1'b0;
	end
	
		//Extra delay of TSTRB, captured at MSB-1 of the shift register so that all bytes are valid
	always @(posedge axi_video_clk or negedge axi_reset_n) 
	begin
		if (!axi_reset_n)
			axis_video_TSTRB_out_reg <= 15'd0;
		else if(axis_video_TVALID_shift[66] )
			axis_video_TSTRB_out_reg <= 15'b111_1111_1111_1111 ;
		else
			axis_video_TSTRB_out_reg <= 1'b0;
	end
			
			
			

	// Outputs are the delayed signals
	assign axis_video_TDEST_out		= axis_video_TDEST_shift [DELAY_CYCLE-1];
	assign axis_video_TID_out		= axis_video_TID_shift   [DELAY_CYCLE-1];
	assign axis_video_TLAST_out		= axis_video_TLAST_shift [DELAY_CYCLE-1];
	assign axis_video_TSTRB_out		= axis_video_TSTRB_out_reg;
	assign axis_video_TUSER_out		= axis_video_TUSER_shift [DELAY_CYCLE-1];
	assign axis_video_TVALID_out	= axis_video_TVALID_shift[DELAY_CYCLE-1];
    assign axis_video_TKEEP_out     = axis_video_TKEEP_out_reg  ;
		
	
	
	
	/**************** Data delay ************/
	
	
	
	//Row and column counters
	always @(posedge axi_video_clk or negedge axi_reset_n )
	begin
		if(!axi_reset_n)
		begin
			h_cnt <= 1'b0;
			v_cnt <= 1'b0;
		end 
		else
		begin
			h_cnt <= axis_video_TVALID ? ( (h_cnt == IMG_WIDTH_4x -1 ) ? 0 : h_cnt +1) :h_cnt ;
		    v_cnt <= ( axis_video_TVALID && (h_cnt == IMG_WIDTH_4x -1 ) ) ? ( ( v_cnt == IMG_HEIGHT-1 ) ? 0 : v_cnt +1 ) :   v_cnt ;
		end
	end
	
	
	
	//tuser stays high for 2 or 3 cycles
	//Needs rework (change to delete); not finished
	
	//Read address counter
	always @(posedge axi_video_clk or negedge axi_reset_n )
	begin
		if(!axi_reset_n || axis_video_TUSER )	begin
			rd_address 	<= 1'b0;
			rd_flag    	<= 1'b0;
		end
		else if( rd_address == IMG_WIDTH_4x -1 && axis_video_TVALID_shift[67]  )begin
			rd_address 	<= 1'b0;
			rd_flag	    <= 1'b0;
		end
		else if(axis_video_TVALID_shift[65] && rd_flag == 1'b0 )begin
			rd_address 	<=  1'b0;
			rd_flag	   	<=  1'b1;
		end
		else if(axis_video_TVALID_shift[65] && rd_flag == 1'b1 )begin
			rd_address 	<=  rd_address + 1'b1 ;
			rd_flag	   	<=  rd_flag	;
		end
		else begin
			rd_address 	<= rd_address;
			rd_flag		<= rd_flag;
		end
	end
	
	
	
	
	//Write address counter
	always @(posedge axi_video_clk or negedge axi_reset_n )
	begin
		if(!axi_reset_n || axis_video_TUSER )begin	
			wr_address 	<= 1'b0;
			wr_flag		<= 1'b1;
			tuser_flag	<= 1'b0;
		end
		else if(wr_address == IMG_WIDTH_4x -1 && axis_video_TVALID_shift[0] )begin
			wr_address  <= 1'b0;
			wr_flag		<= 1'b0;			
		end
		else if(axis_video_TVALID && wr_flag == 1'b0 )begin
			wr_address  <=  1'b0;
			wr_flag		<=  1'b1;	
		end
		else if(axis_video_TVALID && wr_flag == 1'b1)begin
			wr_address  <= wr_address + 1'b1 ;
			wr_flag		<= wr_flag;	
		end
		else begin
			wr_address  <= wr_address;
		end
	end
	
	
		
	

	
	//Signals are delayed with registers
	//Data is stored in BRAM
	//Delay of 68 cycles

	blk_mem_gen_0 bram_120_1000 (
		.clka	(axi_video_clk					),    	// input wire clka
		.wea	(axis_video_TVALID_shift[0]	 	),      // input wire [0 : 0] wea
		.addra	(wr_address						),  	// input wire [9 : 0] addra
		.dina	(axis_video_data_delay_in_reg	),    	// input wire [119 : 0] dina
		.clkb	(axi_video_clk					),    	// input wire clkb
		.addrb	(rd_address						),  	// input wire [9 : 0] addrb
		.doutb	(axis_video_data_delay_out		)  		// output wire [119 : 0] doutb
	);
	
	
endmodule

























