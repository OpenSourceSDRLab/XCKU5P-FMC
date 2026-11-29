/*------------------------------
Data: 2025-08-30
Code: UTF-8
Version: Vivado 2023.1
Function: V1.0: UART receiver
-------------------------------*/
module uart_rx
#(
    parameter CLK_FREQ = 50000000,               //System clock frequency
    parameter UART_BPS = 115200                  //UART baud rate
)
(
    input               clk         ,  //System clock
    input               rst_n       ,  //System reset, active low

    input               uart_rxd    ,  //UART receive pin
    output  reg         uart_rx_done,  //UART receive done
    output  reg  [7:0]  uart_rx_data   //UART received data
    );

//parameter define

localparam BAUD_CNT_MAX = CLK_FREQ/UART_BPS; //Count system clocks (BPS_CNT) to obtain the baud rate

//reg define
reg          uart_rxd_d0;
reg          uart_rxd_d1;
reg          uart_rxd_d2;
reg          rx_flag    ;  //Receive-in-progress flag
reg  [3:0 ]  rx_cnt     ;  //Received bit counter
reg  [15:0]  baud_cnt   ;  //Baud rate counter
reg  [7:0 ]  rx_data_t  ;  //Receive data register

//wire define
wire        start_en;

//*****************************************************
//**                    main code
//*****************************************************
//Detect the falling edge of RX (start bit) as a one-cycle pulse
assign start_en = uart_rxd_d2 & (~uart_rxd_d1) & (~rx_flag);

//Synchronise the asynchronous input
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        uart_rxd_d0 <= 1'b0;
        uart_rxd_d1 <= 1'b0;
        uart_rxd_d2 <= 1'b0;
    end
    else begin
        uart_rxd_d0 <= uart_rxd;
        uart_rxd_d1 <= uart_rxd_d0;
        uart_rxd_d2 <= uart_rxd_d1;
    end
end

//Set the receive flag
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) 
        rx_flag <= 1'b0;
    else if(start_en)    //Start bit detected
        rx_flag <= 1'b1; //rx_flag is high during reception
    //rx_flag goes low in the middle of the stop bit, when reception ends
    else if((rx_cnt == 4'd9) && (baud_cnt == BAUD_CNT_MAX/2 - 1'b1))
        rx_flag <= 1'b0;
    else
        rx_flag <= rx_flag;
end        

//Baud rate counter
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) 
        baud_cnt <= 16'd0;
    else if(rx_flag) begin     //While receiving, baud_cnt counts cyclically
        if(baud_cnt < BAUD_CNT_MAX - 1'b1)
            baud_cnt <= baud_cnt + 16'b1;
        else 
            baud_cnt <= 16'd0; //Clear after one baud period
    end    
    else
        baud_cnt <= 16'd0;     //Clear the counter when reception ends
end

//Update the received bit counter rx_cnt
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) 
        rx_cnt <= 4'd0;
    else if(rx_flag) begin                  //rx_cnt counts only while receiving
        if(baud_cnt == BAUD_CNT_MAX - 1'b1) //When baud_cnt reaches one baud period
            rx_cnt <= rx_cnt + 1'b1;        //increment the received bit counter
        else
            rx_cnt <= rx_cnt;
    end
    else
        rx_cnt <= 4'd0;                     //Clear the counter when reception ends
end        

//Latch the rxd bit according to rx_cnt
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) 
        rx_data_t <= 8'b0;
    else if(rx_flag) begin                           //While receiving
        if(baud_cnt == BAUD_CNT_MAX/2 - 1'b1) begin  //Check whether baud_cnt is at the middle of the data bit
           case(rx_cnt)
               4'd1 : rx_data_t[0] <= uart_rxd_d2;   //Store the least significant bit
               4'd2 : rx_data_t[1] <= uart_rxd_d2;
               4'd3 : rx_data_t[2] <= uart_rxd_d2;
               4'd4 : rx_data_t[3] <= uart_rxd_d2;
               4'd5 : rx_data_t[4] <= uart_rxd_d2;
               4'd6 : rx_data_t[5] <= uart_rxd_d2;
               4'd7 : rx_data_t[6] <= uart_rxd_d2;
               4'd8 : rx_data_t[7] <= uart_rxd_d2;   //Store the most significant bit
               default : ;
            endcase  
        end
        else
            rx_data_t <= rx_data_t;
    end
    else
        rx_data_t <= 8'b0;
end        

//Drive the done flag and the received data
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        uart_rx_done <= 1'b0;
        uart_rx_data <= 8'b0;
    end
    //When the bit counter reaches the stop bit and baud_cnt reaches its middle
    else if(rx_cnt == 4'd9 && baud_cnt == BAUD_CNT_MAX/2 - 1'b1) begin
        uart_rx_done <= 1'b1     ;  //Assert the receive-done flag
        uart_rx_data <= rx_data_t;  //and output the received data
    end    
    else begin
        uart_rx_done <= 1'b0;
        uart_rx_data <= uart_rx_data;
    end
end

endmodule
