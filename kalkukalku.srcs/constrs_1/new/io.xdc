# ----------------------------------------------------------------------------
# Clock Source - Bank 13
# ---------------------------------------------------------------------------- 
set_property PACKAGE_PIN Y9 [get_ports {clk}];  # "GCLK"

# ----------------------------------------------------------------------------
# JA Pmod - Bank 13 
# ---------------------------------------------------------------------------- 
set_property PACKAGE_PIN Y11  [get_ports {col[3]}];  # "JA1"
set_property PACKAGE_PIN AA11 [get_ports {col[2]}];  # "JA2"
set_property PACKAGE_PIN Y10  [get_ports {col[1]}];  # "JA3"
set_property PACKAGE_PIN AA9  [get_ports {col[0]}];  # "JA4"
set_property PACKAGE_PIN AB11 [get_ports {row[3]}];  # "JA7"
set_property PACKAGE_PIN AB10 [get_ports {row[2]}];  # "JA8"
set_property PACKAGE_PIN AB9  [get_ports {row[1]}];  # "JA9"
set_property PACKAGE_PIN AA8  [get_ports {row[0]}];  # "JA10"

# ----------------------------------------------------------------------------
# User LEDs - Bank 33
# ---------------------------------------------------------------------------- 
set_property PACKAGE_PIN T22 [get_ports {prssd_key[3]}];  # "LD0"
set_property PACKAGE_PIN T21 [get_ports {prssd_key[2]}];  # "LD1"
set_property PACKAGE_PIN U22 [get_ports {prssd_key[1]}];  # "LD2"
set_property PACKAGE_PIN U21 [get_ports {prssd_key[0]}];  # "LD3"
#set_property PACKAGE_PIN V22 [get_ports {LD4}];  # "LD4"
#set_property PACKAGE_PIN W22 [get_ports {LD5}];  # "LD5"
#set_property PACKAGE_PIN U19 [get_ports {LD6}];  # "LD6"
#set_property PACKAGE_PIN U14 [get_ports {LD7}];  # "LD7"

# ----------------------------------------------------------------------------
# User Push Buttons - Bank 34
# ---------------------------------------------------------------------------- 
set_property PACKAGE_PIN P16 [get_ports {rst}];  # "BTNC"

set_property IOSTANDARD LVCMOS33 [get_ports -of_objects [get_iobanks 13]];
set_property IOSTANDARD LVCMOS33 [get_ports -of_objects [get_iobanks 33]];
set_property IOSTANDARD LVCMOS18 [get_ports -of_objects [get_iobanks 34]];
