class axi_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(axi_scoreboard)
  `NEW_COMP
  axi_tx expected_data[$],tx_actual;
  uvm_analysis_imp#(axi_tx,axi_scoreboard) a_imp;
  bit[7:0] mem[int];
     byte Q[int][$];
  
  
  
  function void build();
    a_imp=new("a_imp",this);
  endfunction
  virtual function void write(axi_tx tx);
    if(tx.wr_rd==1)begin
      write_tx(tx);
    end
    if(tx.wr_rd==0 ) begin
      read_tx(tx);
    end

    
    
    
//     if(tx.wr_rd==1 && tx.burst_type==WRAP)begin
//       write_tx(tx);
//     end
//     if(tx.wr_rd==0 && tx.burst_type==WRAP) begin
//       read_tx(tx);
//     end

//     if(tx.wr_rd==1 && tx.burst_type==FIXED)begin
//       write_tx_fixed(tx);
//     end
    
//     if(tx.wr_rd==0 && tx.burst_type==FIXED)begin
//       read_tx_fixed(tx);
//     end
  endfunction
  
  
  function void write_tx(axi_tx tx);
    bit [`DATA_WIDTH-1:0] data;
    bit [`ADDR_WIDTH-1:0] addr;
    
	addr=tx.addr;
    for(int i=0;i<=tx.burst_len;i++)begin
      data=tx.dataQ[i];
      
      mem[addr]=data[7:0];
      mem[addr+1]=data[15:8];
      mem[addr+2]=data[23:16];
      mem[addr+3]=data[31:24];
      
       addr+=2**tx.burst_size;
      
    end
  endfunction
  
  function void read_tx(axi_tx tx);
    bit[`DATA_WIDTH-1:0] data;
    bit[`ADDR_WIDTH-1:0] addr;
    bit flag=1;
    int match;
    
     addr=tx.addr;
    for(int i=0;i<=tx.burst_len;i++)begin
      
      data[7:0]=mem[addr];
      data[15:8]=mem[addr+1];
      data[23:16]=mem[addr+2];
      data[31:24]=mem[addr+3];
      
      
      if(tx.dataQ[i]!=data)begin
      	flag=0;
        `uvm_warning("SCOREBOARD",$sformatf("!!!!!!!!!!!!!!!!!!!!READ MISMATCH at addr 0x%0h: expected=%h actual=%h time = %t", addr, data, tx.dataQ[i],$time))
      end
      addr+=2**tx.burst_size;
     if(tx.dataQ[i]==data)begin
      match++;
      `uvm_info("SCOREBOARD","HOORAY! *********MATCH found******" ,UVM_MEDIUM)
      $display(match);
    end
    end
   
    	
    
  endfunction
      
//    function void write_tx_f(axi_tx tx);
//     bit [`DATA_WIDTH-1:0] data;
//     bit [`ADDR_WIDTH-1:0] addr;
// 	addr=tx.addr;
//     for(int i=0;i<=tx.burst_len;i++)begin
//       data=tx.dataQ[i];
      
//       Q[addr].push_back(data[7:0]);
//       Q[addr].push_back(data[15:8]); 
//       Q[addr].push_back(data[23:16]); 
//       Q[addr].push_back(data[31:24]);
      
//        //addr+=2**tx.burst_size;
      
//     end
//   endfunction
  
//   function void read_tx_f(axi_tx tx);
//     bit[`DATA_WIDTH-1:0] data;
//     bit[`ADDR_WIDTH-1:0] addr;
//     bit flag=1;
//     int match;
    
//      addr=tx.addr;
//     for(int i=0;i<=tx.burst_len;i++)begin
      
//      data[7:0]    = Q[addr].pop_front();
//      data[15:8]   = Q[addr].pop_front();
//      data[23:16]  = Q[addr].pop_front();
//      data[31:24]  = Q[addr].pop_front();
      
      
//       if(tx.dataQ[i]!=data)begin
//       	flag=0;
//         `uvm_warning("SCOREBOARD",$sformatf("!!!!!!!!!!!!!!!!!!!!READ MISMATCH at addr 0x%0h: expected=%h actual=%h time = %t", addr, data, tx.dataQ[i],$time))
//       end
//       // addr+=2**tx.burst_size;
//      if(tx.dataQ[i]==data)begin
//       match++;
//       `uvm_info("SCOREBOARD","HOORAY! *********MATCH found******" ,UVM_MEDIUM)
//       $display(match);
//     end
//     end
   
    	
    
//   endfunction
      

      
//       	function void write_tx_fixed(axi_tx tx);
//       		bit [`DATA_WIDTH-1:0] data;
//       		bit [`ADDR_WIDTH-1:0] addr;
    
//       addr=tx.addr;
    	
//       for(int i=0;i<=tx.burst_len;i++)begin
//         data=tx.dataQ[i];
//         mem[addr]=data[7:0];
//         mem[addr+1]=data[15:8];
//         mem[addr+2]=data[23:16];
//         mem[addr+3]=data[31:24];
		

//       end
//   	endfunction
  
//   function void read_tx_fixed(axi_tx tx);
//       bit [`DATA_WIDTH-1:0] data;
//       bit [`ADDR_WIDTH-1:0] addr;
//       bit flag=1;
    
//       addr=tx.addr;

    
//     for(int i=0;i<=tx.burst_len;i++)begin
      
//       data[7:0]=mem[addr];
//       data[15:8]=mem[addr+1];
//       data[23:16]=mem[addr+2];
//       data[31:24]=mem[addr+3];
      
      
//       if(tx.dataQ[i]!=data)begin
//       	flag=0;
//         `uvm_warning("SCOREBOARD",$sformatf("!!!!!!!!!!!!!!!!!!!!READ MISMATCH at addr 0x%0h: expected=%h actual=%h", addr, data, tx.dataQ[i]))
//       end
      

//     end
//     $display("****************");
//     if(flag)
//       `uvm_info("SCOREBOARD","HOORAY! *********MATCH found******" ,UVM_MEDIUM)
    	
    
//   endfunction
  
endclass