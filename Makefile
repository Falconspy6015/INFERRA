all:
	iverilog -o inferra tb/top_tb.v rtl/*.v
	vvp inferra

wave:
	gtkwave waveforms/top.vcd

clean:
	rm -f inferra
	rm -f waveforms/*.vcd
