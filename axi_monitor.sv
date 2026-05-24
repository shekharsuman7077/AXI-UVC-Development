class axi_monitor extends uvm_monitor;
	`uvm_component_utils(axi_monitor)
  virtual axi_intf vif;
  axi_tx tx;
  uvm_analysis_port#(axi_tx) ap_port;
	`NEW_COMP
  
  function void build();
    ap_port=new("ap_port",this);
    if(uvm_config_db#(virtual axi_intf)::get(this,"","vif",vif))begin
      `uvm_info("AXI_MONITOR","CONFIG DB FOR MONITOR IS SET",UVM_MEDIUM)
    end
    else begin  
      `uvm_info("AXI_MONITOR","!!!!!!!!!!!!!CONFIG DB FOR MONITOR IS NOT SET!!!!!!!!!!!!!",UVM_MEDIUM)
    end

  endfunction
  
 task run();
  	forever begin
      @(posedge vif.aclk);
      if(vif.AWVALID && vif.AWREADY)begin
        tx=axi_tx::type_id::create("tx");
        
      		tx.addr=vif.AWADDR;
      		tx.burst_len=vif.AWLEN;
      		tx.burst_size=vif.AWSIZE;
      		tx.tx_id=vif.AWID;
      		tx.burst_type=vif.AWBURST;
        	tx.wr_rd=1;
        
      end
      
      if(vif.WVALID && vif.WREADY) begin
        tx.dataQ.push_back(vif.WDATA);
      end
      
      if(vif.BVALID && vif.BREADY) begin
        tx.respQ.push_back(vif.BRESP);
        ap_port.write(tx);
      end
      
      if(vif.ARVALID && vif.ARREADY) begin
        tx=axi_tx::type_id::create("tx");
     
      		tx.addr=vif.ARADDR;
      		tx.burst_len=vif.ARLEN;
      		tx.burst_size=vif.ARSIZE;
      		tx.tx_id=vif.ARID;
      		tx.burst_type=vif.ARBURST;
        	tx.wr_rd=0;
 
      end
      
      if(vif.RVALID && vif.RREADY)begin
        tx.dataQ.push_back(vif.RDATA);
        
        if(vif.RLAST)begin
          ap_port.write(tx);
         // tx.print();
      end
      end
    end
  endtask
  

endclass
