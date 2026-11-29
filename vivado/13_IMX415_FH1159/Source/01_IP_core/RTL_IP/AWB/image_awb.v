/*****************************************************************
* Module: image_awb
* Function: auto white balance (AWB), corrects the R/B channel gains
*****************************************************************/
module image_awb(


    // =======================
    // Clock and reset
    // =======================
    (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME axi_video_clk, ASSOCIATED_BUSIF s_axis_video:m_axis_video, FREQ_HZ 300000000" *)
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 axi_video_clk CLK" *)
    input               axi_video_clk       ,

    (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME axi_reset_n, POLARITY ACTIVE_LOW" *)
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 axi_reset_n RST" *)
    input               axi_reset_n         ,


    // =======================
    // Input video stream (AXI-Stream slave)
    // =======================
    (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis_video, FREQ_HZ 300000000, ASSOCIATED_CLOCK axi_video_clk" *)
    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 s_axis_video TDATA" *)
    input       [119:0] s_axis_video_data   ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 s_axis_video TDEST" *)
    input               s_axis_video_TDEST  ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 s_axis_video TID" *)
    input               s_axis_video_TID    ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 s_axis_video TKEEP" *)
    input       [14:0]  s_axis_video_TKEEP  ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 s_axis_video TLAST" *)
    input               s_axis_video_TLAST  ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 s_axis_video TREADY" *)
    output              s_axis_video_TREADY ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 s_axis_video TSTRB" *)
    input       [14:0]   s_axis_video_TSTRB  ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 s_axis_video TUSER" *)
    input               s_axis_video_TUSER  ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 s_axis_video TVALID" *)
    input               s_axis_video_TVALID ,


    // =======================
    // Output video stream (AXI-Stream master)
    // =======================
    (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis_video, FREQ_HZ 300000000, ASSOCIATED_CLOCK axi_video_clk" *)
    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 m_axis_video TDATA" *)
    output  wire [119:0] m_axis_video_data   ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 m_axis_video TDEST" *)
    output  wire         m_axis_video_TDEST  ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 m_axis_video TID" *)
    output  wire         m_axis_video_TID    ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 m_axis_video TKEEP" *)
    output  wire [14:0]  m_axis_video_TKEEP  ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 m_axis_video TLAST" *)
    output  wire         m_axis_video_TLAST  ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 m_axis_video TREADY" *)
    input   wire         m_axis_video_TREADY ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 m_axis_video TSTRB" *)
    output  wire [14:0]  m_axis_video_TSTRB  ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 m_axis_video TUSER" *)
    output  wire         m_axis_video_TUSER  ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 m_axis_video TVALID" *)
    output  wire         m_axis_video_TVALID
    
    );


    /***************************************************************
    *                      Register the inputs twice
    * Purpose: a stable two-stage pipeline for parallel computation and timing closure
    ***************************************************************/
    reg [119:0] s_axis_video_data_d0, s_axis_video_data_d1;
    reg         s_axis_video_TVALID_d0, s_axis_video_TVALID_d1;
    reg         s_axis_video_TLAST_d0,  s_axis_video_TLAST_d1;
    reg         s_axis_video_TUSER_d0,  s_axis_video_TUSER_d1;
    reg [14:0]  s_axis_video_TSTRB_d0,  s_axis_video_TSTRB_d1;
    reg         s_axis_video_TDEST_d0,  s_axis_video_TDEST_d1;
    reg         s_axis_video_TID_d0,    s_axis_video_TID_d1;
    reg [14:0]  s_axis_video_TKEEP_d0,  s_axis_video_TKEEP_d1;

    // ================= Two-stage pipeline registers =================
    always @(posedge axi_video_clk or negedge axi_reset_n) begin
        if (!axi_reset_n) begin
            s_axis_video_data_d0   <= 1'b0;
            s_axis_video_data_d1   <= 1'b0;
            s_axis_video_TVALID_d0 <= 1'b0;
            s_axis_video_TVALID_d1 <= 1'b0;
            s_axis_video_TLAST_d0  <= 1'b0;
            s_axis_video_TLAST_d1  <= 1'b0;
            s_axis_video_TUSER_d0  <= 1'b0;
            s_axis_video_TUSER_d1  <= 1'b0;
            s_axis_video_TSTRB_d0  <= 1'b0;
            s_axis_video_TSTRB_d1  <= 1'b0;
            s_axis_video_TDEST_d0  <= 1'b0;
            s_axis_video_TDEST_d1  <= 1'b0;
            s_axis_video_TID_d0    <= 1'b0;
            s_axis_video_TID_d1    <= 1'b0;
            s_axis_video_TKEEP_d0  <= 1'b0;
            s_axis_video_TKEEP_d1  <= 1'b0;
        end
        else begin
            // First stage
            s_axis_video_data_d0   <= s_axis_video_data;
            s_axis_video_TVALID_d0 <= s_axis_video_TVALID;
            s_axis_video_TLAST_d0  <= s_axis_video_TLAST;
            s_axis_video_TUSER_d0  <= s_axis_video_TUSER;
            s_axis_video_TSTRB_d0  <= s_axis_video_TSTRB;
            s_axis_video_TDEST_d0  <= s_axis_video_TDEST;
            s_axis_video_TID_d0    <= s_axis_video_TID;
            s_axis_video_TKEEP_d0  <= s_axis_video_TKEEP;

            // Second stage
            s_axis_video_data_d1   <= s_axis_video_data_d0;
            s_axis_video_TVALID_d1 <= s_axis_video_TVALID_d0;
            s_axis_video_TLAST_d1  <= s_axis_video_TLAST_d0;
            s_axis_video_TUSER_d1  <= s_axis_video_TUSER_d0;
            s_axis_video_TSTRB_d1  <= s_axis_video_TSTRB_d0;
            s_axis_video_TDEST_d1  <= s_axis_video_TDEST_d0;
            s_axis_video_TID_d1    <= s_axis_video_TID_d0;
            s_axis_video_TKEEP_d1  <= s_axis_video_TKEEP_d0;
        end
    end

    /***************************************************************
    *                      RGB accumulation
    ***************************************************************/
    reg [32:0] sum_r[0:3];
    reg [32:0] sum_g[0:3];
    reg [32:0] sum_b[0:3];
    reg [11:0] sum_RGB[0:3];

	
	
	
	// Split the input into the RGB components of four pixels
	wire	[9:0]	RGB_101010_R_d0	[3:0];
	wire	[9:0]	RGB_101010_B_d0	[3:0];
	wire	[9:0]	RGB_101010_G_d0	[3:0];
	
	
	assign	RGB_101010_R_d0[0] = s_axis_video_data[	20+:10]	;
	assign	RGB_101010_B_d0[0] = s_axis_video_data[	10+:10]    ;
	assign  RGB_101010_G_d0[0] = s_axis_video_data[	 0+:10]    ;
				
	assign	RGB_101010_R_d0[1] = s_axis_video_data[	50+:10]	;
	assign  RGB_101010_B_d0[1] = s_axis_video_data[	40+:10]    ;
	assign  RGB_101010_G_d0[1] = s_axis_video_data[	30+:10]    ;
					
	assign	RGB_101010_R_d0[2] = s_axis_video_data[	80+:10]	;
	assign  RGB_101010_B_d0[2] = s_axis_video_data[	70+:10]    ;
	assign  RGB_101010_G_d0[2] = s_axis_video_data[	60+:10]    ;
			
	assign	RGB_101010_R_d0[3] = s_axis_video_data[110+:10]	;
	assign  RGB_101010_B_d0[3] = s_axis_video_data[100+:10]    ;
	assign  RGB_101010_G_d0[3] = s_axis_video_data[ 90+:10]    ;	
	
	
	
	// Split the input into the RGB components of four pixels
	wire	[9:0]	RGB_101010_R_d1	[3:0];
	wire	[9:0]	RGB_101010_B_d1	[3:0];
	wire	[9:0]	RGB_101010_G_d1	[3:0];
	
	assign	RGB_101010_R_d1[0] = s_axis_video_data_d0[ 20+:10]		;
	assign	RGB_101010_B_d1[0] = s_axis_video_data_d0[ 10+:10]    	;
	assign  RGB_101010_G_d1[0] = s_axis_video_data_d0[  0+:10]    	;
	
	assign	RGB_101010_R_d1[1] = s_axis_video_data_d0[ 50+:10]		;
	assign  RGB_101010_B_d1[1] = s_axis_video_data_d0[ 40+:10]    	;
	assign  RGB_101010_G_d1[1] = s_axis_video_data_d0[ 30+:10]    	;
	
	assign	RGB_101010_R_d1[2] = s_axis_video_data_d0[ 80+:10]		;
	assign  RGB_101010_B_d1[2] = s_axis_video_data_d0[ 70+:10]    	;
	assign  RGB_101010_G_d1[2] = s_axis_video_data_d0[ 60+:10]    	;
	
	assign	RGB_101010_R_d1[3] = s_axis_video_data_d0[110+:10]		;
	assign  RGB_101010_B_d1[3] = s_axis_video_data_d0[100+:10]    	;
	assign  RGB_101010_G_d1[3] = s_axis_video_data_d0[ 90+:10]    	;
	
	
	
	
	
	genvar i;
	
	generate for(i=0; i<4; i=i+1)
	begin :white_filter
		
		
		//Pipeline step 1
		always @(posedge axi_video_clk or negedge axi_reset_n )
		begin
		
			//Attenuate white
			if(!axi_reset_n)
			begin
				sum_RGB [i] <= 1'b0;
			end
			else if( s_axis_video_TVALID )
			begin
				sum_RGB [i] <= RGB_101010_R_d0[i] + RGB_101010_B_d0[i] + RGB_101010_G_d0[i] ;
			end
			else
			begin
				sum_RGB [i] <= sum_RGB [i] ;
			end
		end
		
		//Pipeline step 2
		always @(posedge axi_video_clk or negedge axi_reset_n )
		begin
			if(!axi_reset_n || s_axis_video_TUSER )
			begin
				sum_r[i] <= 1;		
		        sum_b[i] <= 1;
		        sum_g[i] <= 1;
			end
			else if(s_axis_video_TVALID_d0 && sum_RGB[i] < 2700 )
			begin
				sum_r[i] <= sum_r[i] + RGB_101010_R_d1[i] ;
		        sum_b[i] <= sum_b[i] + RGB_101010_B_d1[i] ;
		        sum_g[i] <= sum_g[i] + RGB_101010_G_d1[i] ;
			end
			else
			begin
				sum_r[i] <= sum_r[i];
				sum_b[i] <= sum_b[i];
				sum_g[i] <= sum_g[i];
			end	
		end
	end
	endgenerate
	
	
	
/******************** Division ***************/
//Compute the G/B and G/R gains, then multiply R and B by them to white-balance


//Divider outputs
/*****************************************************************
							Division                                       
*****************************************************************/

	wire			result_done	[3:0]	;
	wire	[71:0]	result_G_B	[3:0]	;
	wire	[71:0]	result_G_R	[3:0]	;
	
	// Extract the divider results for the gain computation
	wire  [48:0]   in_r_x1;
	wire  [48:0]   in_b_x1;
	assign in_r_x1 = result_G_R[0][65:17];
	assign in_b_x1 = result_G_B[0][65:17];
	
	wire  [48:0]   in_r_x2;
	wire  [48:0]   in_b_x2;
	assign in_r_x2 = result_G_R[1][65:17];
	assign in_b_x2 = result_G_B[1][65:17];
	
	wire  [48:0]   in_r_x3;
	wire  [48:0]   in_b_x3;
	assign in_r_x3 = result_G_R[2][65:17];
	assign in_b_x3 = result_G_B[2][65:17];
	
	
	wire  [48:0]   in_r_x4;
	wire  [48:0]   in_b_x4;
	assign in_r_x4 = result_G_R[3][65:17];
	assign in_b_x4 = result_G_B[3][65:17];
	
	
	
	
	genvar j;
	
	generate
		for (j = 0; j < 4; j = j + 1)
		begin : div_G_B_G_R
	
			// ============================================================
			// Divider IP with 68 clock cycles latency:
			// Instance 1: G / R
			// ============================================================
			div_gen_0 u_div_G_R (
				.aclk                    (axi_video_clk          ),  // input wire aclk
				.s_axis_divisor_tvalid   (s_axis_video_TVALID_d1 ),  // input wire s_axis_divisor_tvalid
				.s_axis_divisor_tdata    (sum_r[j]               ),  // input wire [39:0] s_axis_divisor_tdata (divisor R)
				.s_axis_dividend_tvalid  (s_axis_video_TVALID_d1 ),  // input wire s_axis_dividend_tvalid
				.s_axis_dividend_tdata   (sum_g[j]               ),  // input wire [39:0] s_axis_dividend_tdata (dividend G)
				.m_axis_dout_tvalid      (result_done[j]         ),  // output wire m_axis_dout_tvalid
				.m_axis_dout_tdata       (result_G_R[j]          )   // output wire [71:0] m_axis_dout_tdata -> G/R
			);
	
			// ============================================================
			// Divider IP with 68 clock cycles latency:
			// Instance 2: G / B
			// ============================================================
			div_gen_0 u_div_G_B (
				.aclk                    (axi_video_clk          ),  // input wire aclk
				.s_axis_divisor_tvalid   (s_axis_video_TVALID_d1 ),  // input wire s_axis_divisor_tvalid
				.s_axis_divisor_tdata    (sum_b[j]               ),  // input wire [39:0] s_axis_divisor_tdata (divisor B)
				.s_axis_dividend_tvalid  (s_axis_video_TVALID_d1 ),  // input wire s_axis_dividend_tvalid
				.s_axis_dividend_tdata   (sum_g[j]               ),  // input wire [39:0] s_axis_dividend_tdata (dividend G)
				.m_axis_dout_tvalid      (                       ),  // output wire m_axis_dout_tvalid (unused)
				.m_axis_dout_tdata       (result_G_B[j]          )   // output wire [71:0] m_axis_dout_tdata -> G/B
			);
	
		end
	endgenerate
	
	
//Delay of the other AXI-Stream signals
	/************ Gain synchronisation with the delay module **************/	
	
	wire[119:0]	 axis_video_data_delay_out	;
	wire		 axis_video_TDEST_delay_out	;
	wire		 axis_video_TID_delay_out	;
	wire[ 14:0]	 axis_video_TKEEP_delay_out	;
	wire		 axis_video_TLAST_delay_out	;
	wire[ 14:0]  axis_video_TSTRB_delay_out	;
	wire		 axis_video_TUSER_delay_out	;
	wire		 axis_video_TVALID_delay_out;		
// =============================================================
// Example instantiation of image_delay module
// Delay: 68 clock cycles
// =============================================================
	image_delay #(
		.IMG_HEIGHT (2160),       // Image height
		.IMG_WIDTH  (3840),       // Image width
		.DATA_WIDTH (120),        // Data bus width
		.DELAY_CYCLE(68)          // Delay in clock cycles
	) u_image_delay (
		// ================= Clock and reset =================
		.axi_video_clk              (axi_video_clk),           // Input clock
		.axi_reset_n                (axi_reset_n),             // Active-low reset
	
		// ================= Input signals =================
		.axis_video_data_delay_in   (s_axis_video_data_d1		), 			// Input data
		.axis_video_TDEST           (s_axis_video_TDEST_d1		),         	// Input TDEST
		.axis_video_TID             (s_axis_video_TID_d1		),         	// Input TID
		.axis_video_TKEEP           (s_axis_video_TKEEP_d1		),         	// Input TKEEP
		.axis_video_TLAST           (s_axis_video_TLAST_d1		),         	// Input TLAST
		.axis_video_TSTRB           (s_axis_video_TSTRB_d1		),         	// Input TSTRB
		.axis_video_TUSER           (s_axis_video_TUSER_d1		),         	// Input TUSER
		.axis_video_TVALID          (s_axis_video_TVALID_d1		),        	// Input TVALID
	
		    // ===== Outputs (all with the delay suffix) =====
		.axis_video_data_delay_out (axis_video_data_delay_out	),     // Output data
		.axis_video_TDEST_out      (axis_video_TDEST_delay_out	),    // Output TDEST
		.axis_video_TID_out        (axis_video_TID_delay_out	),      // Output TID
		.axis_video_TKEEP_out      (axis_video_TKEEP_delay_out	),    // Output TKEEP
		.axis_video_TLAST_out      (axis_video_TLAST_delay_out	),    // Output TLAST
		.axis_video_TSTRB_out      (axis_video_TSTRB_delay_out	),    // Output TSTRB
		.axis_video_TUSER_out      (axis_video_TUSER_delay_out	),    // Output TUSER
		.axis_video_TVALID_out     (axis_video_TVALID_delay_out	)    // Output TVALID
	);




	
/*****************************************************************
							Gain computation                                      
*****************************************************************/	

	reg  [20:0]   in_r_r1;
	reg  [20:0]   in_b_r1;
		  
	reg  [20:0]   in_r_r2;
	reg  [20:0]   in_b_r2;
		  
	reg  [20:0]   in_r_r3;
	reg  [20:0]   in_b_r3;
		 
	reg  [20:0]   in_r_r4;
	reg  [20:0]   in_b_r4;
	
	// Compute the gain, limited to 0xFFFFF to prevent overflow
	always @(posedge axi_video_clk or negedge axi_reset_n)begin 
		if(!axi_reset_n  || s_axis_video_TUSER)begin
			in_r_r1 <= 21'h10000;
			in_b_r1 <= 21'h10000;
		end
		else if(result_done[0])begin
			if(|in_r_x1[48:21])        // Check the upper bits to prevent overflow
				in_r_r1 <= 21'h1fffff;
			else 
				in_r_r1 <= in_r_x1[20:0];
			if(|in_b_x1[48:21])
				in_b_r1 <= 21'h1fffff;
			else 
				in_b_r1 <= in_b_x1[20:0];
		end
	end
	
	always @(posedge axi_video_clk or negedge axi_reset_n)begin 
		if(!axi_reset_n || s_axis_video_TUSER)begin
			in_r_r2 <= 21'h10000;
			in_b_r2 <= 21'h10000;
		end
		else if(result_done[1])begin
			if(|in_r_x2[48:21])
				in_r_r2 <= 21'h1fffff;
			else 
				in_r_r2 <= in_r_x2[20:0];
			if(|in_b_x2[48:21])
				in_b_r2 <= 21'h1fffff;
			else 
				in_b_r2 <= in_b_x2[20:0];
		end
	end
	
	always @(posedge axi_video_clk or negedge axi_reset_n)begin 
		if(!axi_reset_n || s_axis_video_TUSER)begin
			in_r_r3 <= 21'h10000;
			in_b_r3 <= 21'h10000;
		end
		else if(result_done[2])begin
			if(|in_r_x3[48:21])
				in_r_r3 <= 21'h1fffff;
			else 
				in_r_r3 <= in_r_x3[20:0];
			if(|in_b_x3[48:21])
				in_b_r3 <= 21'h1fffff;
			else 
				in_b_r3 <= in_b_x3[20:0];
		end
	end
	
	always @(posedge axi_video_clk or negedge axi_reset_n)begin 
		if(!axi_reset_n || s_axis_video_TUSER)begin
			in_r_r4 <= 21'h10000;
			in_b_r4 <= 21'h10000;
		end
		else if(result_done[3])begin
			if(|in_r_x4[48:21])
				in_r_r4 <= 21'h1fffff;
			else 
				in_r_r4 <= in_r_x4[20:0];
			if(|in_b_x4[48:21])
				in_b_r4 <= 21'h1fffff;
			else 
				in_b_r4 <= in_b_x4[20:0];
		end
	end
	
	
	
	
	
	

	
	
	reg	[119:0]	axis_video_data_delay_out_d0	;
	reg 		axis_video_TDEST_delay_out_d0	;
	reg 		axis_video_TID_delay_out_d0	    ;
	reg [ 14:0]	axis_video_TKEEP_delay_out_d0	;
	reg 		axis_video_TLAST_delay_out_d0	;
	reg [ 14:0] axis_video_TSTRB_delay_out_d0	;
	reg 		axis_video_TUSER_delay_out_d0	;
	reg 		axis_video_TVALID_delay_out_d0	;
	
	
	
	
	/************ Gain synchronisation **************/
	
	
	
	always @(posedge axi_video_clk or negedge axi_reset_n)begin 
		if (!axi_reset_n)
		begin
			axis_video_data_delay_out_d0	<= 1'b0;	
			axis_video_TDEST_delay_out_d0   <= 1'b0;
			axis_video_TID_delay_out_d0	    <= 1'b0;
			axis_video_TKEEP_delay_out_d0   <= 1'b0;
			axis_video_TLAST_delay_out_d0   <= 1'b0;
			axis_video_TSTRB_delay_out_d0   <= 1'b0;
			axis_video_TUSER_delay_out_d0   <= 1'b0;
			axis_video_TVALID_delay_out_d0  <= 1'b0;			
		end 
		else 
		begin
			axis_video_data_delay_out_d0	<= axis_video_data_delay_out		;
			axis_video_TDEST_delay_out_d0   <= axis_video_TDEST_delay_out		;
			axis_video_TID_delay_out_d0	    <= axis_video_TID_delay_out			;
			axis_video_TKEEP_delay_out_d0   <= axis_video_TKEEP_delay_out		;
			axis_video_TLAST_delay_out_d0   <= axis_video_TLAST_delay_out		;
			axis_video_TSTRB_delay_out_d0   <= axis_video_TSTRB_delay_out		;
			axis_video_TUSER_delay_out_d0   <= axis_video_TUSER_delay_out		;
			axis_video_TVALID_delay_out_d0  <= axis_video_TVALID_delay_out		;
		end
	end	
	
	
/*****************************************************************
                               Pixel computation                                       
*****************************************************************/

	reg [32:0] R_new_r1;
	reg [32:0] G_new_r1;
	reg [32:0] B_new_r1;
	
	reg [32:0] R_new_r2;
	reg [32:0] G_new_r2;
	reg [32:0] B_new_r2;
	
	reg [32:0] R_new_r3;
	reg [32:0] G_new_r3;
	reg [32:0] B_new_r3;

	reg [32:0] R_new_r4;
	reg [32:0] G_new_r4;
	reg [32:0] B_new_r4;	
	
	
	wire [119:0] data_d2;
	
	// Extract the delayed RGB values
	wire   [9:0] rgb888_r_d2[3:0];
	wire   [9:0] rgb888_g_d2[3:0];
	wire   [9:0] rgb888_b_d2[3:0];	


    assign data_d2 = axis_video_data_delay_out_d0;

	assign  rgb888_r_d2[0] = data_d2[ 20+:10];
	assign  rgb888_b_d2[0] = data_d2[ 10+:10];
	assign  rgb888_g_d2[0] = data_d2[  0+:10];
										
	assign  rgb888_r_d2[1] = data_d2[ 50+:10];
	assign  rgb888_b_d2[1] = data_d2[ 40+:10];
	assign  rgb888_g_d2[1] = data_d2[ 30+:10];
									
	assign  rgb888_r_d2[2] = data_d2[ 80+:10];
	assign  rgb888_b_d2[2] = data_d2[ 70+:10];
	assign  rgb888_g_d2[2] = data_d2[ 60+:10];
									
	assign  rgb888_r_d2[3] = data_d2[110+:10];
	assign  rgb888_b_d2[3] = data_d2[100+:10];
	assign  rgb888_g_d2[3] = data_d2[ 90+:10];	
		
	
	
// Apply the gain to get the new RGB values
	always @(posedge axi_video_clk or negedge axi_reset_n)begin 
    if(!axi_reset_n)begin
        R_new_r1 <= 0;
        G_new_r1 <= 0;
        B_new_r1 <= 0;

        R_new_r2 <= 0;
        G_new_r2 <= 0;
        B_new_r2 <= 0;

        R_new_r3 <= 0;
        G_new_r3 <= 0;
        B_new_r3 <= 0;

        R_new_r4 <= 0;
        G_new_r4 <= 0;
        B_new_r4 <= 0;
    end
    else if(axis_video_TVALID_delay_out_d0) begin
        R_new_r1 <= in_r_r1 * rgb888_r_d2[0];
        G_new_r1 <=           rgb888_g_d2[0];
        B_new_r1 <= in_b_r1 * rgb888_b_d2[0];
										
        R_new_r2 <= in_r_r2 * rgb888_r_d2[1];
        G_new_r2 <=           rgb888_g_d2[1];
        B_new_r2 <= in_b_r2 * rgb888_b_d2[1];
										
        R_new_r3 <= in_r_r3 * rgb888_r_d2[2];
        G_new_r3 <=           rgb888_g_d2[2];
        B_new_r3 <= in_b_r3 * rgb888_b_d2[2];
										
        R_new_r4 <= in_r_r4 * rgb888_r_d2[3];
        G_new_r4 <=           rgb888_g_d2[3];
        B_new_r4 <= in_b_r4 * rgb888_b_d2[3];
    end
end	


/*****************************************************************
                                Pixel truncation                                      
*****************************************************************/
	
	
	wire [9:0] R_new_x1;
	wire [9:0] G_new_x1;
	wire [9:0] B_new_x1;

	wire [9:0] R_new_x2;
	wire [9:0] G_new_x2;
	wire [9:0] B_new_x2;

	wire [9:0] R_new_x3;
	wire [9:0] G_new_x3;
	wire [9:0] B_new_x3;

	wire [9:0] R_new_x4;
	wire [9:0] G_new_x4;
	wire [9:0] B_new_x4;	
	
	
	// Truncate the new pixel values to prevent overflow
	assign R_new_x1 = (|R_new_r1[32:26]) ? 10'b11_1111_1111 : R_new_r1[25:16];
	assign G_new_x1 =  G_new_r1[9:0];
	assign B_new_x1 = (|B_new_r1[32:26]) ? 10'b11_1111_1111 : B_new_r1[25:16];
	
	assign R_new_x2 = (|R_new_r2[32:26]) ? 10'b11_1111_1111 : R_new_r2[25:16];
	assign G_new_x2 =  G_new_r2[9:0];
	assign B_new_x2 = (|B_new_r2[32:26]) ? 10'b11_1111_1111 : B_new_r2[25:16];
	
	assign R_new_x3 = (|R_new_r3[32:26]) ? 10'b11_1111_1111 : R_new_r3[25:16];
	assign G_new_x3 =  G_new_r3[9:0];
	assign B_new_x3 = (|B_new_r3[32:26]) ? 10'b11_1111_1111 : B_new_r3[25:16];
	
	assign R_new_x4 = (|R_new_r4[32:26]) ? 10'b11_1111_1111 : R_new_r4[25:16];
	assign G_new_x4 =  G_new_r4[9:0];
	assign B_new_x4 = (|B_new_r4[32:26]) ? 10'b11_1111_1111 : B_new_r4[25:16];	
	
	
	
/*****************************************************************
                               Synchronisation signals                                       
*****************************************************************/	
	
// ============================================================
// First delay register (from *_delay_out_d0 to *_delay_out_d1)
// ============================================================
	reg	[119:0]	axis_video_data_delay_out_d1	;
	reg 		axis_video_TDEST_delay_out_d1	;
	reg 		axis_video_TID_delay_out_d1	    ;
	reg [14:0]	axis_video_TKEEP_delay_out_d1	;
	reg 		axis_video_TLAST_delay_out_d1	;
	reg [14:0]  axis_video_TSTRB_delay_out_d1	;
	reg 		axis_video_TUSER_delay_out_d1	;
	reg 		axis_video_TVALID_delay_out_d1	;

	always @(posedge axi_video_clk or negedge axi_reset_n)begin 
		if (!axi_reset_n) begin
			axis_video_data_delay_out_d1	<= 1'b0;	
			axis_video_TDEST_delay_out_d1   <= 1'b0;
			axis_video_TID_delay_out_d1	    <= 1'b0;
			axis_video_TKEEP_delay_out_d1   <= 1'b0;
			axis_video_TLAST_delay_out_d1   <= 1'b0;
			axis_video_TSTRB_delay_out_d1   <= 1'b0;
			axis_video_TUSER_delay_out_d1   <= 1'b0;
			axis_video_TVALID_delay_out_d1  <= 1'b0;
		end 
		else begin
			axis_video_data_delay_out_d1	<= axis_video_data_delay_out_d0;
			axis_video_TDEST_delay_out_d1   <= axis_video_TDEST_delay_out_d0;
			axis_video_TID_delay_out_d1	    <= axis_video_TID_delay_out_d0;
			axis_video_TKEEP_delay_out_d1   <= axis_video_TKEEP_delay_out_d0;
			axis_video_TLAST_delay_out_d1   <= axis_video_TLAST_delay_out_d0;
			axis_video_TSTRB_delay_out_d1   <= axis_video_TSTRB_delay_out_d0;
			axis_video_TUSER_delay_out_d1   <= axis_video_TUSER_delay_out_d0;
			axis_video_TVALID_delay_out_d1  <= axis_video_TVALID_delay_out_d0;
		end
	end
	
	
	
	
	//Output the white-balanced data and signals
	assign m_axis_video_TDEST   =	axis_video_TDEST_delay_out_d1	;
	assign m_axis_video_TID    	=	axis_video_TID_delay_out_d1		;
	assign m_axis_video_TKEEP  	=	axis_video_TKEEP_delay_out_d1	;
	assign m_axis_video_TLAST  	=	axis_video_TLAST_delay_out_d1	;
	assign s_axis_video_TREADY 	=	m_axis_video_TREADY				;
	assign m_axis_video_TSTRB  	=	axis_video_TSTRB_delay_out_d1	;
	assign m_axis_video_TUSER  	=	axis_video_TUSER_delay_out_d1	;
	assign m_axis_video_TVALID 	=	axis_video_TVALID_delay_out_d1	;
	assign m_axis_video_data    =   {R_new_x4,B_new_x4,G_new_x4,
	                                 R_new_x3,B_new_x3,G_new_x3,
	                                 R_new_x2,B_new_x2,G_new_x2,
	                                 R_new_x1,B_new_x1,G_new_x1	} 	;
	
	
	
	
endmodule

	




	
