onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate {/hexmarker_testbench/SW[9]}
add wave -noupdate {/hexmarker_testbench/SW[8]}
add wave -noupdate {/hexmarker_testbench/SW[7]}
add wave -noupdate {/hexmarker_testbench/SW[0]}
add wave -noupdate -expand -group Hex0Group -expand /hexmarker_testbench/HEX0
add wave -noupdate -expand -group Hex1Group -expand /hexmarker_testbench/HEX1
add wave -noupdate -expand -group Hex2Group -expand /hexmarker_testbench/HEX2
add wave -noupdate -expand -group Hex3Group -expand /hexmarker_testbench/HEX3
add wave -noupdate -expand -group Hex4Group -expand /hexmarker_testbench/HEX4
add wave -noupdate -expand -group Hex5Group -expand /hexmarker_testbench/HEX5
add wave -noupdate -group LEDR -expand /hexmarker_testbench/LEDR
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 2} {0 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 265
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 30
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {865 ps}
