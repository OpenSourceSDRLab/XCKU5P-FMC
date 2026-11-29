//Black level correction (BLC)
module image_BLC(

    input           axi_video_clk       ,
    input           axi_reset_n         ,

    // =======================
    // Input AXIS signals (slave)
    // =======================
    (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME video_in, FREQ_HZ 300000000, ASSOCIATED_CLOCK axi_video_clk" *)
    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 video_in TDATA" *)
    input   [39:0]  video_in_data       ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 video_in TDEST" *)
    input   [9:0]   video_in_tdest      ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 video_in TLAST" *)
    input           video_in_tlast      ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 video_in TREADY" *)
    output          video_in_tready     ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 video_in TUSER" *)
    input           video_in_tuser      ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 video_in TVALID" *)
    input           video_in_tvaild     ,


    // =======================
    // Output AXIS signals (master)
    // =======================
    (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME video_out, FREQ_HZ 300000000, ASSOCIATED_CLOCK axi_video_clk" *)
    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 video_out TDATA" *)
    output  wire [39:0] video_out_data  ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 video_out TDEST" *)
    output  wire [9:0]  video_out_tdest ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 video_out TLAST" *)
    output  wire        video_out_tlast ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 video_out TREADY" *)
    input   wire        video_out_tready,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 video_out TUSER" *)
    output  wire        video_out_tuser ,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis_rtl:1.0 video_out TVALID" *)
    output  wire        video_out_tvaild
);

	
	parameter [9:0] Black_level_offset_r0 = 50	;
	parameter [9:0] Black_level_offset_r1 = 50	;
	parameter [9:0] Black_level_offset_r2 = 50	;
	parameter [9:0] Black_level_offset_r3 = 50	;
	
	
	
	
	
	
	wire	[9:0]	video_out_data_BLC		[3:0]		;
	reg		[9:0]	video_out_data_BLC_out	[3:0]		;
	
	assign	video_out_data_BLC[0] = video_in_data[ 9: 0];
	assign	video_out_data_BLC[1] = video_in_data[19:10];
	assign  video_out_data_BLC[2] = video_in_data[29:20];
	assign  video_out_data_BLC[3] = video_in_data[39:30];
	
	wire	[9:0]	black_level_offset	[3:0]		;
	
	assign black_level_offset[0] = Black_level_offset_r0;
    assign black_level_offset[1] = Black_level_offset_r1;
    assign black_level_offset[2] = Black_level_offset_r2;
    assign black_level_offset[3] = Black_level_offset_r3;
	
	reg		[9:0]	video_in_tdest_d				;
	reg     		video_in_tlast_d				;
	reg     		video_in_tuser_d				;
	reg     		video_in_tvaild_d				;
	
	
	
	genvar i;
	generate for(i=0; i<4; i=i+1)
	begin:BLACK_LEVEL_offest
		always @(posedge axi_video_clk or negedge axi_reset_n)
		begin
			if(!axi_reset_n)
			begin
				video_out_data_BLC_out[i] <= 1'b0;
			end
			else if(video_in_tvaild)
			begin
				if(video_out_data_BLC[i] >= black_level_offset[i])
					video_out_data_BLC_out[i]<= video_out_data_BLC[i]  -  black_level_offset[i];
				else
					video_out_data_BLC_out[i] <= 1'b0;
			end
			else
			begin
				video_out_data_BLC_out[i] <= 1'b0;
			end
		end
	end
	endgenerate
	
	
	always @(posedge axi_video_clk or negedge axi_reset_n)
	begin
		if(!axi_reset_n)
		begin
			video_in_tdest_d	<=	1'b0;		
	        video_in_tlast_d	<=	1'b0;				
	        video_in_tuser_d	<=	1'b0;		
			video_in_tvaild_d	<=	1'b0;	
		end
		else 
		begin
			video_in_tdest_d	<=	video_in_tdest	;
			video_in_tlast_d	<=	video_in_tlast	;
			video_in_tuser_d	<=	video_in_tuser	;	
	        video_in_tvaild_d	<=	video_in_tvaild	;	
		end
	end
	
	
	
	assign 	video_out_data		=	{video_out_data_BLC_out[3],video_out_data_BLC_out[2],video_out_data_BLC_out[1],video_out_data_BLC_out[0]};
    assign  video_out_tdest		=   video_in_tdest_d	;
    assign  video_out_tlast		= 	video_in_tlast_d	;
    assign  video_in_tready		= 	video_out_tready	;
    assign  video_out_tuser		= 	video_in_tuser_d	;
    assign  video_out_tvaild	= 	video_in_tvaild_d	;
	
	
	
endmodule

