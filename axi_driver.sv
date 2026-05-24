class axi_driver extends uvm_driver#(axi_tx);
	`uvm_component_utils(axi_driver)
	`NEW_COMP
  
  virtual axi_intf vif;
  
  
  function void build();
    if(uvm_config_db#(virtual axi_intf)::get(this,"","vif",vif))
      `uvm_info("AXI_DRIVER","CONFIG DB SET",UVM_MEDIUM)
    else 
      `uvm_info("AXI_DRIVER","!!!!!!!!!!!!!!CONFIG DB ERROR!!!!!!!!!!",UVM_MEDIUM)
      
  endfunction
  
  task run_phase(uvm_phase phase);
  	forever begin
      seq_item_port.get_next_item(req);
//       req.print();
      	drive_tx(req);
      seq_item_port.item_done();
    end
  endtask

  task drive_tx(axi_tx tx);
    case(tx.wr_rd)
    	1:begin
          write_addr_phase(tx);
          write_data_phase(tx);
          write_resp_phase(tx);
        end
      0:begin
        read_addr_phase(tx);
        read_data_phase(tx);
      end
    endcase
  endtask
  
  task write_addr_phase(axi_tx tx);
    @(posedge vif.aclk)
    vif.AWADDR=tx.addr;
    vif.AWLEN=tx.burst_len;
    vif.AWSIZE=tx.burst_size;
    vif.AWID=tx.tx_id;
    vif.AWBURST=tx.burst_type;
    vif.AWVALID=1;
    
    wait(vif.AWREADY==1)
    
    @(posedge vif.aclk)
    vif.AWADDR=0;
    vif.AWLEN=0;
    vif.AWSIZE=0;
    vif.AWID=0;
    vif.AWBURST=0;
    vif.AWVALID=0;
    
  endtask
  
  task write_data_phase(axi_tx tx);
    for(int i=0;i<=tx.burst_len;i++)begin
      @(posedge vif.aclk);
	  vif.WDATA=tx.dataQ.pop_front();
      vif.WSTRB=4'b1111;
      vif.WID=tx.tx_id;
      vif.WLAST=(i==tx.burst_len)?1:0;
      vif.WVALID=1;
      wait(vif.WREADY==1);
    end
    
    @(posedge vif.aclk);
	  vif.WDATA=0;
      vif.WSTRB=0;
      vif.WID=0;
      vif.WLAST=0;
      vif.WVALID=0;
    
  endtask
  
  task write_resp_phase(axi_tx tx);
    
    while(vif.BVALID==0)begin
      @(posedge vif.aclk);
    end
    vif.BREADY=1;
    tx.respQ.push_back(vif.BRESP);
    @(posedge vif.aclk)
    vif.BREADY=0;
  endtask
  

  task read_addr_phase(axi_tx tx);
    @(posedge vif.aclk)
    vif.ARVALID=1;
   	vif.ARID=tx.tx_id;
    vif.ARADDR=tx.addr;
    vif.ARLEN=tx.burst_len;
    vif.ARSIZE=tx.burst_size;
    vif.ARBURST=tx.burst_type;
    
    wait(vif.ARREADY==1);
    
    @(posedge vif.aclk)
    
    vif.ARVALID=0;
   	vif.ARID=0;
    vif.ARADDR=0;
    vif.ARLEN=0;
    vif.ARSIZE=0;
    vif.ARBURST=0;
  endtask
    


  task read_data_phase(axi_tx tx);
    for(int i=0;i<=tx.burst_len;i++)begin
      @(posedge vif.aclk)
      vif.RREADY=1;
      wait(vif.RVALID);
      
      tx.dataQ.push_back(vif.RDATA);
      
      @(posedge vif.aclk)
      vif.RREADY=0;
    end

  endtask
endclass

