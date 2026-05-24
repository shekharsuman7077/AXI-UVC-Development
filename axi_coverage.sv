class axi_coverage extends uvm_subscriber#(axi_tx);
	`uvm_component_utils(axi_coverage)
	
  axi_tx t;
  
  covergroup cg;
    addr_cp:coverpoint t.addr{
    	option.auto_bin_max=1;
    }
    wr_rd_cp:coverpoint t.wr_rd;
    burst_len_cp:coverpoint t.burst_len;
    burst_size_cp: coverpoint t.burst_size;
    id_cp:coverpoint t.tx_id;
    
    burst_type_cp: coverpoint t.burst_type{
      illegal_bins ib={RSVD};
      bins bin[]={FIXED,INCR,WRAP};
    }
    
    cross_wr_rd_addr:cross wr_rd_cp,addr_cp;
    cross_wr_rd_burst_len:cross wr_rd_cp,addr_cp;
    cross_wr_rd_burst_type:cross wr_rd_cp,burst_type_cp;
    cross_burst_type_burst_len:cross burst_type_cp,burst_len_cp;
    
  endgroup
  
  function new(string name="", uvm_component parent=null);
    super.new(name,parent);
    cg=new();
  endfunction
  
  virtual function void write(axi_tx tx);  
    $cast(t,tx);
   // `uvm_info("COVERAGE","PRINT FROM COVERAGE",UVM_MEDIUM)
    //tx.print();
    cg.sample();
  endfunction
endclass
