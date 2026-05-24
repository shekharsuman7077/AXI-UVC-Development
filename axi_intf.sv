interface axi_intf(input aclk, arst);
  //write_request channel
  
  bit [3:0] AWID;
  bit AWVALID;
  bit AWREADY;
  bit [`ADDR_WIDTH-1:0]AWADDR;
  bit [7:0] AWLEN;
  bit [3:0] AWSIZE;
  bit [1:0] AWBURST;
  
  
  //write_data channel
  
  bit WVALID;
  bit WREADY;
  bit [3:0] WID;
  bit WLAST;
  bit [`DATA_WIDTH-1:0]WDATA;
  bit [`STRB_WIDTH-1:0] WSTRB;
  
  //write_response channel
  
  bit BVALID;
  bit BREADY;
  bit [3:0] BID;
  RESP_t [1:0] BRESP;
  
  
  //read_request channel
  
  bit ARVALID;
  bit ARREADY;
  bit [3:0] ARID;
  bit [`ADDR_WIDTH-1:0] ARADDR;
  bit [7:0] ARLEN;
  bit [2:0] ARSIZE;
  bit [1:0] ARBURST;
  
  //read_data channel
  
  bit RVALID;
  bit RREADY;
  bit [3:0] RID;
  bit [`DATA_WIDTH-1:0] RDATA;
  bit [1:0] RRESP;
  bit RLAST;
  
  
  
endinterface
