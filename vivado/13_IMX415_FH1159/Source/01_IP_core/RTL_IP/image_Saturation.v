//Image saturation adjustment
/*****************************************
@Description :
    Y = 0.2989*R + 0.5870*G + 0.1140*B;
    R_new = -Y * value + R * (1+value);
    G_new = -Y * value + G * (1+value);
    B_new = -Y * value + B * (1+value);
    value = (-1~1)
******************************************/

module image_Saturarion#(
	parameter adjust_data = 512
	)
	(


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


/*****************************************************************
                        Split the 120-bit input into four 30-bit pixels for processing
*****************************************************************/


  // wire [29:0] s_axis_video_data_d0 = s_axis_video_data[ 29: 0];    // pixel 1
  // wire [29:0] s_axis_video_data_d1 = s_axis_video_data[ 59:30];     // pixel 2
  // wire [29:0] s_axis_video_data_d2 = s_axis_video_data[ 89:60];     // pixel 3
  // wire [29:0] s_axis_video_data_d3 = s_axis_video_data[119:90];     // pixel 4

    // RGB888 arrays holding the R, G and B of each pixel
    wire [9:0]  rgb888_r[3:0];
    wire [9:0]  rgb888_g[3:0];
    wire [9:0]  rgb888_b[3:0];

    // Extract R, G and B of each pixel (mind width and position)
    assign   rgb888_r[0] = s_axis_video_data[ 20+:10] ;   // Pixel 1, R
    assign   rgb888_b[0] = s_axis_video_data[ 10+:10] ;   // Pixel 1, B
    assign   rgb888_g[0] = s_axis_video_data[  0+:10] ;   // Pixel 1, G

    assign   rgb888_r[1] = s_axis_video_data[ 50+:10] ;   // Pixel 2, R
    assign   rgb888_b[1] = s_axis_video_data[ 40+:10] ;   // Pixel 2, B
    assign   rgb888_g[1] = s_axis_video_data[ 30+:10] ;   // Pixel 2, G

    assign   rgb888_r[2] = s_axis_video_data[ 80+:10] ;   // Pixel 3, R
    assign   rgb888_b[2] = s_axis_video_data[ 70+:10] ;   // Pixel 3, B
    assign   rgb888_g[2] = s_axis_video_data[ 60+:10] ;   // Pixel 3, G

    assign   rgb888_r[3] = s_axis_video_data[110+:10] ;   // Pixel 4, R
    assign   rgb888_b[3] = s_axis_video_data[100+:10] ;   // Pixel 4, B
    assign   rgb888_g[3] = s_axis_video_data[ 90+:10] ;   // Pixel 4, G



/*****************************************************************
                        Signal declarations
*****************************************************************/
    // Adjustment value array, one per pixel
    wire 	[10:0]   adjust_val[3:0];

    // Assign parameter ADJUST_VAL to each pixel
    assign  adjust_val[0] = adjust_data;
    assign  adjust_val[1] = adjust_data;
    assign  adjust_val[2] = adjust_data;
    assign  adjust_val[3] = adjust_data;

    // Intermediate variables for luma Y
    reg  	[18:0]  Y_R_m[3:0];
    reg  	[19:0]  Y_G_m[3:0];
    reg  	[16:0]  Y_B_m[3:0];

    // First pipeline stage RGB values
    reg     [9:0]   rgb888_r_r0[3:0];
    reg     [9:0]   rgb888_g_r0[3:0];
    reg     [9:0]   rgb888_b_r0[3:0];
    reg     [10:0]  RGB_C[3:0];



    // Y result
    wire	[19:0]  Y_w[3:0];
    reg 	[ 9:0]  Y[3:0];

    // Second pipeline stage RGB values
    reg 	[9:0]   rgb888_r_r1[3:0];
    reg 	[9:0]   rgb888_g_r1[3:0];
    reg 	[9:0]   rgb888_b_r1[3:0];



    // Sign and absolute value of Y_C (sign of the adjustment)
    reg          Y_C_sign[3:0];
    reg  [10:0]  Y_C_abs[3:0];

    // Third pipeline stage intermediate results
    reg  [20:0]   Y_m[3:0];


	reg  [20:0]   rgb888_r_r2[3:0];
    reg  [20:0]   rgb888_g_r2[3:0];
    reg  [20:0]   rgb888_b_r2[3:0];

    // Sign-extension variables such as Y_m_s
    wire [22:0] Y_m_s[3:0];
    wire [22:0] Y_R_m_s[3:0];
    wire [22:0] Y_G_m_s[3:0];
    wire [22:0] Y_B_m_s[3:0];


    reg  			[9:0]  R_new[3:0];
    reg  			[9:0]  G_new[3:0];
    reg  			[9:0]  B_new[3:0];

    // Constant coefficients for luma
    localparam C0 = 9'd306;  // 0.299*1024, coefficient for R
    localparam C1 = 10'd601; // 0.587*1024, coefficient for G
    localparam C2 = 7'd117;  // 0.114*1024, coefficient for B

	//Delayed signal declarations
	// =====================================
	// Delay AXIS control signals by 4 cycles (shift registers)
	// =====================================
	reg [3:0]  tdest_r;
	reg [3:0]  tid_r;
	reg [59:0] tkeep_r;   // 4 × 15-bit = 60 bits
	reg [3:0]  tlast_r;
	reg [59:0] tstrb_r;   // 4 × 15-bit = 60 bits
	reg [3:0]  tuser_r;
	reg [3:0]  tvalid_r;


	genvar i ;
	generate for(i=0; i<4; i=i+1)
	begin : Y_transfer

		always @(posedge axi_video_clk or negedge axi_reset_n)
		begin
			if(!axi_reset_n )
			begin
                {Y_R_m[i], Y_G_m[i], Y_B_m[i]} <= 0;
                {rgb888_r_r0[i], rgb888_g_r0[i], rgb888_b_r0[i]} <= 0;
                RGB_C[i] <= 0;
            end
            else if(s_axis_video_TVALID)begin
                Y_R_m[i] <= rgb888_r[i]*C0; // R times coefficient C0
                Y_G_m[i] <= rgb888_g[i]*C1; // G times coefficient C1
                Y_B_m[i] <= rgb888_b[i]*C2; // B times coefficient C2
                {rgb888_r_r0[i], rgb888_g_r0[i], rgb888_b_r0[i]} <= {rgb888_r[i], rgb888_g[i], rgb888_b[i]};
                RGB_C[i] <= 10'd1023 + adjust_val[i]; // Compute RGB_C for the following stages
            end
        end
        // Sum Y_R_m, Y_G_m and Y_B_m into Y_w
        assign Y_w[i] = Y_R_m[i] + Y_G_m[i] + Y_B_m[i] ;

        // Stage 2: truncate Y, align RGB and the sign and magnitude of the adjustment
        always @(posedge axi_video_clk or negedge axi_reset_n) begin
            if(!axi_reset_n) begin
                Y[i] <= 0;
                {rgb888_r_r1[i], rgb888_g_r1[i], rgb888_b_r1[i]} <= 0;
                {Y_C_sign[i], Y_C_abs[i]} <= 0;
            end
            else if(tvalid_r[0])begin
                Y[i] <= Y_w[i][19:10]; // Take the upper bits of Y_w as Y
                {rgb888_r_r1[i], rgb888_g_r1[i], rgb888_b_r1[i]} <= {rgb888_r_r0[i], rgb888_g_r0[i], rgb888_b_r0[i]};
                Y_C_sign[i] <= adjust_val[i][10]; // Sign bit of the adjustment value (MSB)
                Y_C_abs[i] <= adjust_val[i][10] ? (~adjust_val[i][9:0] + 1) : adjust_val[i];// If negative take two's complement, else use as is
            end
        end


	    // Stage 3: compute Y_m and RGB intermediates
        always @(posedge axi_video_clk or negedge axi_reset_n) begin
            if(!axi_reset_n) begin
                Y_m[i] <= 0;
                {rgb888_r_r2[i], rgb888_g_r2[i], rgb888_b_r2[i]} <= 0;
            end
            else if(tvalid_r[1])begin
                Y_m[i] <= Y[i]*Y_C_abs[i]; // Y times the magnitude of the adjustment
                rgb888_r_r2[i] <= rgb888_r_r1[i]*RGB_C[i]; // R times RGB_C
                rgb888_g_r2[i] <= rgb888_g_r1[i]*RGB_C[i]; // G times RGB_C
                rgb888_b_r2[i] <= rgb888_b_r1[i]*RGB_C[i]; // B times RGB_C
            end
        end

		// Negate Y_m or keep it, depending on the sign bit
        assign Y_m_s[i] = (~Y_C_sign[i]) ? (~{2'b0, Y_m[i]} + 1) : {2'b0, Y_m[i]};


        // Compute the new RGB components
        assign Y_R_m_s[i] = Y_m_s[i] + rgb888_r_r2[i];
        assign Y_G_m_s[i] = Y_m_s[i] + rgb888_g_r2[i];
        assign Y_B_m_s[i] = Y_m_s[i] + rgb888_b_r2[i];



        // Stage 4: saturate to prevent overflow and produce the final RGB
        always @(posedge axi_video_clk or negedge axi_reset_n) begin
            if(!axi_reset_n) begin
                {R_new[i], G_new[i], B_new[i]} <= 0;
            end
            else if(tvalid_r[2])begin
                // Clip negative or overflowing results
                R_new[i] <= Y_R_m_s[i][22] ? 0 : Y_R_m_s[i][21:20] > 0 ? 10'd1023 : Y_R_m_s[i][19:10];
                G_new[i] <= Y_G_m_s[i][22] ? 0 : Y_G_m_s[i][21:20] > 0 ? 10'd1023 : Y_G_m_s[i][19:10];
                B_new[i] <= Y_B_m_s[i][22] ? 0 : Y_B_m_s[i][21:20] > 0 ? 10'd1023 : Y_B_m_s[i][19:10];
            end
        end


        end
    endgenerate







always @(posedge axi_video_clk or negedge axi_reset_n) begin
	if (!axi_reset_n) begin
		tdest_r  <= 0;
		tid_r    <= 0;
		tkeep_r  <= 0;
		tlast_r  <= 0;
		tstrb_r  <= 0;
		tuser_r  <= 0;
		tvalid_r <= 0;
	end else begin
		// Delay single-bit control signals by 4 cycles
		tdest_r  <= {tdest_r[2:0], s_axis_video_TDEST};
		tid_r    <= {tid_r  [2:0], s_axis_video_TID};
		tlast_r  <= {tlast_r[2:0], s_axis_video_TLAST};
		tuser_r  <= {tuser_r[2:0], s_axis_video_TUSER};
		tvalid_r <= {tvalid_r[2:0], s_axis_video_TVALID};

		// Delay 15-bit signals by 4 cycles (60-bit shift)
		tkeep_r  <= {tkeep_r[44:0], s_axis_video_TKEEP}; // Shift right by 15 bits each cycle
		tstrb_r  <= {tstrb_r[44:0], s_axis_video_TSTRB};
	end
end

// ===========================
// Output the last stage (4th cycle)
// ===========================
assign m_axis_video_TDEST  = tdest_r [3];
assign m_axis_video_TID    = tid_r   [3];
assign m_axis_video_TKEEP  = tkeep_r [59:45];
assign m_axis_video_TLAST  = tlast_r [3];
assign m_axis_video_TSTRB  = tstrb_r [59:45];
assign m_axis_video_TUSER  = tuser_r [3];
assign m_axis_video_TVALID = tvalid_r[3];

// READY is passed straight through (not delayed)
assign s_axis_video_TREADY = m_axis_video_TREADY;


assign m_axis_video_data   = {  R_new[3],B_new[3],G_new[3],
								R_new[2],B_new[2],G_new[2],
								R_new[1],B_new[1],G_new[1],
								R_new[0],B_new[0],G_new[0]};



endmodule