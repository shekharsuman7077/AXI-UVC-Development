class axi_responder extends uvm_component;
  `NEW_COMP

  virtual axi_intf vif;
  byte mem[int];
  event e;
  byte Q[int][$];
  
  bit[`ADDR_WIDTH-1:0] upper_addr, lower_addr;

  int bytenum,offset;
  // Write address registers
  bit [`ADDR_WIDTH-1:0] write_addr_t;
  bit [3:0] write_len_t;
  bit [2:0] write_size_t;
  bit [1:0] write_type_t;
  bit [3:0] write_id_t;

  // Read address registers
  bit [`ADDR_WIDTH-1:0] read_addr_t;
  bit [3:0] read_len_t;
  bit [2:0] read_size_t;
  bit [1:0] read_type_t;
  bit [3:0] read_id_t;

  `uvm_component_utils_begin(axi_responder)
  `uvm_field_aa_int_int(mem,UVM_DEC)
  `uvm_component_utils_end

  function void build();
    super.build();
    if (!uvm_config_db#(virtual axi_intf)::get(this, "", "vif", vif))
      `uvm_fatal("AXI_RESPONDER", "Failed to get VIF from config DB")
    else
      `uvm_info("AXI_RESPONDER", "CONFIG DB SET", UVM_MEDIUM)
  endfunction

  task run_phase(uvm_phase phase);
    bit [31:0] rdata;
    int r_count;
    bit r_valid = 0;

    forever begin
     
      @(posedge vif.aclk);

      // Write Address Channel
      if (vif.AWVALID && !vif.AWREADY) begin
        write_addr_t = vif.AWADDR;
        write_len_t  = vif.AWLEN;
        write_size_t = vif.AWSIZE;
        write_type_t = vif.AWBURST;
        write_id_t   = vif.AWID;
        vif.AWREADY  = 1;
        bytenum=(2**write_size_t)*(write_len_t+1);
        offset=write_addr_t%bytenum;
        lower_addr=write_addr_t-offset;
        upper_addr=lower_addr+(bytenum-1);
      
      end else begin
        vif.AWREADY = 0;
      end

      // Write Data Channel
      //INCR
      if(write_type_t==INCR)begin
            if (vif.WVALID && !vif.WREADY) begin
              mem[write_addr_t]     = vif.WDATA[7:0];
              mem[write_addr_t + 1] = vif.WDATA[15:8];
              mem[write_addr_t + 2] = vif.WDATA[23:16];
              mem[write_addr_t + 3] = vif.WDATA[31:24];
              write_addr_t += 2** write_size_t;
              vif.WREADY = 1;
             

              if (vif.WLAST) begin
                vif.BVALID = 1;
                vif.BRESP  = 2'b00; // OKAY
                vif.BID = read_id_t;
              end
            end else begin
              vif.WREADY = 0;
            end
      end
      
      
      //WRAP
      if(write_type_t==WRAP)begin

        
          
        if(vif.WVALID && !vif.WREADY)begin
            mem[write_addr_t]	=vif.WDATA[7:0];
            mem[write_addr_t+1]	=vif.WDATA[15:8];
            mem[write_addr_t+2]	=vif.WDATA[23:16];
            mem[write_addr_t+3]	=vif.WDATA[31:24];
       		vif.WREADY=1;          
            
            
          if(write_addr_t > upper_addr)
              write_addr_t=lower_addr;
              write_addr_t+=2**write_size_t;
            
          
              if (vif.WLAST) begin
                vif.BVALID = 1;
                vif.BRESP  = 2'b00; // OKAY
                vif.BID = read_id_t;
              end
        end 
        	else begin
              vif.WREADY = 0;
            end
          
      end
      
      //FIXED
      if(write_type_t==FIXED)begin
            if (vif.WVALID && !vif.WREADY) begin
              Q[write_addr_t].push_back(vif.WDATA[7:0]);
              Q[write_addr_t].push_back(vif.WDATA[15:8]);
              Q[write_addr_t].push_back(vif.WDATA[23:16]);
              Q[write_addr_t].push_back(vif.WDATA[31:24]);
              
//               Q[write_id_t].push_back(vif.WDATA);
				vif.WREADY = 1;
              if (vif.WLAST) begin
                vif.BVALID = 1;
                vif.BRESP  = 2'b00; // OKAY
                vif.BID = read_id_t;
              end
            end else begin
              vif.WREADY = 0;
            end
      end

      // Write Response Channel
      if (vif.BVALID && vif.BREADY) begin
        vif.BVALID = 0;
        vif.BID=0;
      end

      // Read Address Channel
      if (vif.ARVALID && !vif.ARREADY) begin
        read_addr_t = vif.ARADDR;
        read_len_t  = vif.ARLEN;
        read_size_t = vif.ARSIZE;
        read_type_t = vif.ARBURST;
        read_id_t   = vif.ARID;
        vif.ARREADY = 1;
        r_count     = 0;
        r_valid     = 1;
      end else begin
        vif.ARREADY = 0;
      end

      // Read Data Channel
      if(read_type_t inside {INCR,WRAP})begin
        if (r_valid==1) begin
          vif.RVALID = 1;
          vif.RID    = read_id_t;
          vif.RDATA[7:0]    = mem[read_addr_t];
          vif.RDATA[15:8]   = mem[read_addr_t + 1];
          vif.RDATA[23:16]  = mem[read_addr_t + 2];
          vif.RDATA[31:24]  = mem[read_addr_t + 3];
          vif.RRESP         = 2'b00; // OKAY
          vif.RLAST         = (r_count == read_len_t);

          if (vif.RVALID && vif.RREADY) begin
            read_addr_t += 2** read_size_t;
            r_count++;
            if (vif.RLAST) begin
              r_valid     = 0;
             // vif.RVALID  = 0;
              vif.RLAST   = 0;
            end
          end
        end else 
          vif.RVALID = 0;
      end
      
      if(read_type_t inside {FIXED})begin
      
        if (r_valid==1) begin
          vif.RVALID = 1;
          vif.RID    = read_id_t;
         vif.RDATA[7:0]    = Q[read_addr_t].pop_front();
         vif.RDATA[15:8]   = Q[read_addr_t].pop_front();
         vif.RDATA[23:16]  = Q[read_addr_t].pop_front();
         vif.RDATA[31:24]  = Q[read_addr_t].pop_front();
         
//          vif.RDATA    = Q[read_id_t].pop_front();

          vif.RRESP         = 2'b00; // OKAY
          vif.RLAST         = (r_count == read_len_t);
         
         

          if (vif.RVALID && vif.RREADY) begin
            r_count++;
            if (vif.RLAST) begin
              r_valid     = 0;
             // vif.RVALID  = 0;
              vif.RLAST   = 0;
            end
          end
        end else 
          vif.RVALID = 0;
      end
  
    end//forever begin end
    endtask
endclass
