// Code your testbench here
// or browse Examples
module tb_vending_machine;
  reg clk;
  reg rst;
  reg [1:0]coin;
  reg cancel;
  wire dispense;
  wire change;
  wire [1:0] refund;

  
  vending_machine uut(
    .clk(clk),
    .rst(rst),
    .coin(coin),
    .cancel(cancel),
    .dispense(dispense),
    .change(change),
    .refund(refund)
  );
  always #5 clk=~clk;
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0,tb_vending_machine);
 clk=0;
 rst=1;
 coin=2'b00;
 cancel=1'b0;   
    #12 rst=0;
    #10 coin=2'b01;
    #10 coin=2'b01;
    #10 coin=2'b00;
    
    #20 coin=2'b10;
    #10 coin=2'b00;
        cancel=1'b1;
    #10 cancel=1'b0;
    
    #20 coin=2'b10;
    #10 coin=2'b00;
        cancel=1'b1;
    #10 cancel=1'b0;
    
    #30 $finish;
    
  end
endmodule

    
  
  
  
