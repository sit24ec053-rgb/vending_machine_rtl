
module vending_machine(
  input clk,rst,
  input [1:0]coin,
  input cancel,
  output reg dispense,
  output reg change,
  output reg [1:0]refund
);
  parameter s0=2'b00;
  parameter s5=2'b01;
  parameter s10=2'b10;
  
  reg [1:0] current_state,next_state;
  
  always@(posedge clk)begin
    if(rst)
      current_state<=s0;
    else
      current_state<=next_state;
  end
  
 always@(*)begin
   next_state=current_state;
    dispense=1'b0;
    change=1'b0;
    refund=2'b00;
 case(current_state)
      s0:begin
        if(coin==2'b01)
        next_state=s5;
        else if(coin==2'b10)
        next_state=s10;
    end
      s5:begin
        if(cancel==1'b1)begin
          refund=2'b01;
          next_state=s0;
        end
        else if(coin==2'b01)
          next_state=s10;
        else if(coin==2'b10)begin
          dispense=1'b1;
          next_state=s0;
        end
        
      end
      s10:begin
        if(cancel==1'b1)begin
          refund=2'b10;
          next_state=s0;
        end
        else if(coin==2'b01)begin
          dispense=1'b1;
          next_state=s0;
        end
        else if(coin==2'b10)begin
          dispense=1'b1;
          change=1'b1;
          next_state=s0;
        end
        
      end
      default:next_state=s0;
   
      endcase
      end
  endmodule
      
      
