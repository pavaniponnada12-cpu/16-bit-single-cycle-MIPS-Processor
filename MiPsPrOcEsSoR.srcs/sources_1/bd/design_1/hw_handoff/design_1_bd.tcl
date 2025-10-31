
################################################################
# This is a generated script based on design: design_1
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2016.2
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_msg_id "BD_TCL-109" "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source design_1_script.tcl


# The design that will be created by this Tcl script contains the following 
# module references:
# MIPS_top

# Please add the sources of those modules before sourcing this Tcl script.

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xc7z010clg400-1
}


# CHANGE DESIGN NAME HERE
set design_name design_1

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_msg_id "BD_TCL-001" "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_msg_id "BD_TCL-002" "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_msg_id "BD_TCL-003" "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_msg_id "BD_TCL-004" "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_msg_id "BD_TCL-005" "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_msg_id "BD_TCL-114" "ERROR" $errMsg}
   return $nRet
}

##################################################################
# DESIGN PROCs
##################################################################



# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports

  # Create ports
  set clk [ create_bd_port -dir I -type clk clk ]

  # Create instance: MIPS_top_0, and set properties
  set block_name MIPS_top
  set block_cell_name MIPS_top_0
  if { [catch {set MIPS_top_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $MIPS_top_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: ila_0, and set properties
  set ila_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:ila:6.1 ila_0 ]
  set_property -dict [ list \
CONFIG.C_ENABLE_ILA_AXI_MON {false} \
CONFIG.C_MONITOR_TYPE {Native} \
CONFIG.C_NUM_OF_PROBES {7} \
CONFIG.C_PROBE0_WIDTH {16} \
CONFIG.C_PROBE1_WIDTH {16} \
CONFIG.C_PROBE2_WIDTH {16} \
CONFIG.C_PROBE3_WIDTH {16} \
CONFIG.C_PROBE4_WIDTH {16} \
CONFIG.C_PROBE5_WIDTH {16} \
CONFIG.C_PROBE6_WIDTH {16} \
 ] $ila_0

  # Create instance: vio_0, and set properties
  set vio_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:vio:3.0 vio_0 ]
  set_property -dict [ list \
CONFIG.C_NUM_PROBE_IN {7} \
CONFIG.C_PROBE_OUT0_WIDTH {16} \
 ] $vio_0

  # Create port connections
  connect_bd_net -net Net [get_bd_pins MIPS_top_0/pc_current] [get_bd_pins ila_0/probe0] [get_bd_pins vio_0/probe_in0]
  connect_bd_net -net Net1 [get_bd_pins MIPS_top_0/pc_next] [get_bd_pins ila_0/probe1] [get_bd_pins vio_0/probe_in1]
  connect_bd_net -net Net2 [get_bd_pins MIPS_top_0/instruction] [get_bd_pins ila_0/probe2] [get_bd_pins vio_0/probe_in2]
  connect_bd_net -net Net3 [get_bd_pins MIPS_top_0/read_data1] [get_bd_pins ila_0/probe3] [get_bd_pins vio_0/probe_in3]
  connect_bd_net -net Net4 [get_bd_pins MIPS_top_0/read_data2] [get_bd_pins ila_0/probe4] [get_bd_pins vio_0/probe_in4]
  connect_bd_net -net Net5 [get_bd_pins MIPS_top_0/alu_input2] [get_bd_pins ila_0/probe5] [get_bd_pins vio_0/probe_in5]
  connect_bd_net -net Net6 [get_bd_pins MIPS_top_0/alu_out] [get_bd_pins ila_0/probe6] [get_bd_pins vio_0/probe_in6]
  connect_bd_net -net clk_1 [get_bd_ports clk] [get_bd_pins MIPS_top_0/clk] [get_bd_pins ila_0/clk] [get_bd_pins vio_0/clk]
  connect_bd_net -net vio_0_probe_out0 [get_bd_pins MIPS_top_0/reset] [get_bd_pins vio_0/probe_out0]

  # Create address segments

  # Perform GUI Layout
  regenerate_bd_layout -layout_string {
   guistr: "# # String gsaved with Nlview 6.5.12  2016-01-29 bk=1.3547 VDI=39 GEI=35 GUI=JA:1.6
#  -string -flagsOSRD
preplace port clk -pg 1 -y 30 -defaultsOSRD
preplace inst vio_0 -pg 1 -lvl 1 -y 100 -defaultsOSRD
preplace inst MIPS_top_0 -pg 1 -lvl 3 -y 60 -defaultsOSRD
preplace inst ila_0 -pg 1 -lvl 2 -y -130 -defaultsOSRD
preplace netloc Net4 1 0 4 -180 -30 NJ -10 NJ -60 680
preplace netloc Net5 1 0 4 -170 -20 NJ 0 NJ -50 670
preplace netloc Net6 1 0 4 -130 250 NJ 190 NJ 190 640
preplace netloc vio_0_probe_out0 1 1 2 NJ 70 NJ
preplace netloc clk_1 1 0 3 -200 260 NJ 50 NJ
preplace netloc Net1 1 0 4 -150 230 NJ 200 NJ 200 700
preplace netloc Net 1 0 4 -160 220 NJ 170 NJ 170 660
preplace netloc Net2 1 0 4 -140 240 NJ 180 NJ 180 650
preplace netloc Net3 1 0 4 -190 -120 NJ -250 NJ -250 690
levelinfo -pg 1 -220 0 300 530 720 -top -260 -bot 270
",
}

  # Restore current instance
  current_bd_instance $oldCurInst

  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


