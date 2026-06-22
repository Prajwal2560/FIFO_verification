SRC_DIR = ../src
TB_DIR  = ../tb

VERILOG_SRC = $(SRC_DIR)/fifo.v
SV_TB       = $(TB_DIR)/fifo_tb.sv

TOP = fifo_tb

.PHONY: all clean compile simulate wave

all: simulate

compile:
	iverilog -g2012 -o $(TOP).vvp $(VERILOG_SRC) $(SV_TB)

simulate: compile
	vvp $(TOP).vvp

wave:
	gtkwave $(TOP).vcd &

clean:
	rm -f *.vvp *.vcd
