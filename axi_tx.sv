class axi_tx extends uvm_sequence_item;
  rand bit wr_rd;
  rand bit [`ADDR_WIDTH-1:0] addr;
  rand bit [3:0] burst_len;
  rand bit [2:0] burst_size;
  rand burst_type_t burst_type;
  rand bit [3:0] tx_id;
  rand bit [`DATA_WIDTH-1:0] dataQ[$];
  RESP_t respQ[$];
  `uvm_object_utils_begin(axi_tx)
    `uvm_field_int(wr_rd,UVM_ALL_ON)
    `uvm_field_int(addr,UVM_ALL_ON)
    `uvm_field_int(burst_size,UVM_ALL_ON)
  	`uvm_field_enum(burst_type_t,burst_type,UVM_ALL_ON)
    `uvm_field_int(tx_id,UVM_ALL_ON)
  	`uvm_field_queue_int(dataQ,UVM_ALL_ON)
  	`uvm_field_queue_enum(RESP_t,respQ,UVM_ALL_ON)
  `uvm_object_utils_end
  `NEW_OBJ
  
  constraint cons{
    dataQ.size()==burst_len+1;
    burst_type!=RSVD;
    soft burst_size==$clog2(`DATA_WIDTH/8);
  	burst_len==5;
    soft burst_type==INCR;
  }
  
  
  
endclass