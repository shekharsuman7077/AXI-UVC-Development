`define ADDR_WIDTH 32
`define DATA_WIDTH 32
`define STRB_WIDTH `DATA_WIDTH/8 

`define NEW_COMP \
function new(string name="",uvm_component parent=null);\
	super.new(name,parent);\
endfunction \

`define NEW_OBJ \
function new(string name="");\
	super.new(name);\
endfunction \

typedef enum bit[1:0] {
FIXED=2'b00,
INCR,
WRAP,
RSVD 
}burst_type_t;


typedef enum bit[1:0]{
OKAY=2'b00,
DECODE_ERROR=2'b01,
SLAVE_ERROR=2'b10,
EXCLUSIVE_OK=2'b11
}RESP_t;
