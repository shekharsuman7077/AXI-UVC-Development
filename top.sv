module top;
  bit aclk,arst;
  axi_intf pif(aclk,arst);
  always #5 aclk=~aclk;
  
  initial begin
  	aclk=0;
    arst=1; 
    repeat(2)@(posedge aclk);
    arst=0;
  end
  initial begin
    uvm_config_db#(virtual axi_intf)::set(uvm_root::get(),"*","vif",pif);
  end
  
	initial  begin
      run_test("axi_test");
	end
  
  initial  begin
    $dumpfile("GABBAR.vcd");
    $dumpvars;
  end
  
endmodule
