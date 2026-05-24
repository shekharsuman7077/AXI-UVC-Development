class axi_seq extends uvm_sequence#(axi_tx);
  `uvm_object_utils(axi_seq)
  `NEW_OBJ
  
  task pre_body();
  endtask
  
  task post_body();
  endtask
endclass


class seq_wr_rd extends axi_seq;
  `uvm_object_utils(seq_wr_rd)
  `NEW_OBJ
  axi_tx tx,txQ[$];
  
  task body();
    repeat(5)begin
    `uvm_do_with(req,{req.wr_rd==1;})
	tx=new req;
    txQ.push_back(req);
    end
    
    repeat(5)begin
      tx=txQ.pop_front();
      `uvm_do_with(req,{req.wr_rd==0;
                  req.addr==tx.addr;
                  req.burst_len==tx.burst_len;
                  req.burst_type==tx.burst_type;
                  req.tx_id==tx.tx_id;})
    end
  endtask
endclass

class seq_out_of_order extends axi_seq;
  `uvm_object_utils(seq_out_of_order)
  `NEW_OBJ
  axi_tx txQ[$],tx;

  
  task body();
    repeat(5)begin
      `uvm_do_with(req,{req.wr_rd==1;})	
      txQ.push_back(req);
    end
    txQ.shuffle();
    
    repeat(5)begin
      tx=txQ.pop_front();
    
      `uvm_do_with(req,{req.wr_rd==0;
                       	req.addr==tx.addr;
                       	req.burst_len==tx.burst_len;
                       	req.burst_type==tx.burst_type;
                       	req.tx_id==tx.tx_id;})
    end
  endtask
endclass


class seq_wrap extends axi_seq;
  `uvm_object_utils(seq_wrap)
  `NEW_OBJ
  axi_tx txQ[$],tx;

  
  task body();
    repeat(5)begin
      `uvm_do_with(req,{req.wr_rd==1;req.burst_type==WRAP;})	
      txQ.push_back(req);
    end
    
    repeat(5)begin
      tx=txQ.pop_front();
    
      `uvm_do_with(req,{req.wr_rd==0;
                       	req.addr==tx.addr;
                       	req.burst_len==tx.burst_len;
                       	req.burst_type==tx.burst_type;
                       	req.tx_id==tx.tx_id;})
    end
  endtask
endclass


class seq_fixed extends axi_seq;
  `uvm_object_utils(seq_fixed)
  `NEW_OBJ
  axi_tx txQ[$],tx;

  
  task body();
    repeat(5)begin
      `uvm_do_with(req,{req.wr_rd==1;req.burst_type==FIXED;})	
      txQ.push_back(req);
    end
    
    repeat(5)begin
      tx=txQ.pop_front();
    
      `uvm_do_with(req,{req.wr_rd==0;
                       	req.addr==tx.addr;
                       	req.burst_len==tx.burst_len;
                       	req.burst_type==tx.burst_type;
                       	req.tx_id==tx.tx_id;})
    end
  endtask
endclass





// class seq_wrap extends axi_seq;
//   `uvm_object_utils(seq_wrap)
//   `NEW_OBJ

//   axi_tx txQ[$], tx, req;
//   bit [`ADDR_WIDTH-1:0] lower_addr;
//   bit [`ADDR_WIDTH-1:0] upper_addr;
// //   rand bit wr_rd;
// //   rand bit [`ADDR_WIDTH-1:0] addr;
// //   rand bit [3:0] burst_len;
// //   rand bit [2:0] burst_size;
// //   rand burst_type_t burst_type;
// //   rand bit [3:0] tx_id;
// //   rand bit [`DATA_WIDTH-1:0] dataQ[$];
//   task body();
//     repeat (5) begin
//       `uvm_do_with(req, {
//         wr_rd==req.wr_rd;
//         burst_type==req.burst_type;
//         tx_id==req.tx_id;
//         dataQ.size==req.dataQ.size();
//       })

//   	  lower_addr=req.addr%(2**req.burst_size * (req.burst_len+1));
//       upper_addr=lower_addr+(2**req.burst_size * (req.burst_len+1))-1;

//       `uvm_do_with(req, {
//         burst_type == WRAP;
//         wr_rd == 1;
//         addr inside {[lower_addr : upper_addr]};
//       })

//       $display("********wr_rd******* %0b", req.wr_rd);
//       $display("********addr******** 0x%0h", req.addr);
//       $display("********dataQ******* %p", req.dataQ);
//       $display("**burst_len:%0d, burst_size:%0d", req.burst_len, req.burst_size);
//       txQ.push_back(req);
//     end

//     repeat (5) begin
//       tx = txQ.pop_front();

//       `uvm_do_with(req, {
//         wr_rd == 0;
//         addr == tx.addr;
//         burst_len == tx.burst_len;
//         burst_type == tx.burst_type;
//         burst_size == tx.burst_size;
//         tx_id == tx.tx_id;
//       })
//     end
//   endtask
// endclass
