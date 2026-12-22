module axi_bridge #(parameter XLEN=32, parameter BLOCK_SIZE, parameter AXI_DATA_WIDTH) (
	input logic	clk,
	input logic	reset,	// assuming there's a buffer, otherwise delete

	// outputs from the cache
	input logic [XLEN-1:0]	missed_block_address,
	input logic [XLEN-1:0]	evicted_address,
	input logic		write_evicted_data,

	// inputs to cache from lower memory for fetches
	output logic				fetch_valid,
	output logic [XLEN-1:0]			fetched_block_address,
	output logic [BLOCK_SIZE-1:0][7:0]	fetched_block_data,

	// AXI Address Read channel signals
	output logic [1:0]	ar_burst,	// type of burst
	output logic [XLEN-1:0]	ar_addr,	// start address of the burst
	output logic [7:0]	ar_len,		// number of bursts in each transfer - 1
	output logic [2:0]	ar_size,	// number of bytes in each transfer
						// burst_size = 2 ** ar_size[2:0]
	output logic		ar_ready,
	input logic		ar_valid,

	// AXI Read channel signals
	input logic [AXI_DATA_WIDTH-1:0]	r_data,
	input logic /* ?? */			r_resp,
	input logic				r_last,	// bool - is this the last field in the burst
	input logic				r_ready,
	output logic				r_valid

	// TODO write channels
);
endmodule
