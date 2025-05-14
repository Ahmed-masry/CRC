module CRC (
input wire          CLK, RST,
input wire          active, Data,
input wire [7:0]    seed,
output reg          valid, CRC_out  
);


reg [7:0] CRC ;

//****************counter for outputing the Data*****************
reg [3:0] counter;

//***************************for feedback************************
wire   feedback;
assign feedback = CRC[0] ^ Data;

always @(posedge CLK, negedge RST)
  begin
    if(!RST)
      begin                   //*****Reset operation*******
        CRC     <= seed;
        valid   <= 1'b0;
        CRC_out <= 1'b0;
        counter <= 3'b000;
      end
    else if(active)
      begin                  //******CRC operation*********
        CRC[0] <= CRC[1];
        CRC[1] <= CRC[2];
        CRC[2] <= CRC[3] ^ feedback;
        CRC[3] <= CRC[4];
        CRC[4] <= CRC[5];
        CRC[5] <= CRC[6];
        CRC[6] <= CRC[7] ^ feedback;
        CRC[7] <= feedback;
      end
    else 
      begin                //*****Data Exit operation******
        counter <= counter + 1;
        if(counter == 4'd8)
          begin
            CRC      <= CRC;
            counter  <= counter ;
            valid    <= 1'b0; 
          end
        else
          begin
            valid              <= 1'b1; 
            {CRC[6:0],CRC_out} <= CRC;
          end
      end
  end    
endmodule