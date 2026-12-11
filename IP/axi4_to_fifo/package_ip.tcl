# Package xilinx.com:user:axi4_to_fifo:1.0 for part xc7z045ffg900-2,
# board part xilinx.com:zc706:part0:1.4.
# Adds ./srcs/axi4_to_fifo.sv, which is not in this repository, then
# maps a master fifo_write interface onto fifo_wr_data_o, fifo_wr_en_o,
# and fifo_full_i. The packaged component.xml in this directory lists
# further ports (clk, reset, start, idle, base_addr, buff_size,
# read_size, fifo_data_count_i, and an AXI master) that this script
# does not redeclare.

create_project axi4_to_fifo ./axi4_to_fifo -part xc7z045ffg900-2
set_property board_part xilinx.com:zc706:part0:1.4 [current_project]
add_files -norecurse {./srcs/axi4_to_fifo.sv}
update_compile_order -fileset sources_1
update_compile_order -fileset sources_1

ipx::package_project -root_dir ./ -vendor xilinx.com -library user -taxonomy /UserIP

ipx::add_bus_interface fifo_wr [ipx::current_core]
set_property abstraction_type_vlnv xilinx.com:interface:fifo_write_rtl:1.0 [ipx::get_bus_interfaces fifo_wr -of_objects [ipx::current_core]]
set_property bus_type_vlnv xilinx.com:interface:fifo_write:1.0 [ipx::get_bus_interfaces fifo_wr -of_objects [ipx::current_core]]
set_property interface_mode master [ipx::get_bus_interfaces fifo_wr -of_objects [ipx::current_core]]
ipx::add_port_map WR_DATA [ipx::get_bus_interfaces fifo_wr -of_objects [ipx::current_core]]
set_property physical_name fifo_wr_data_o [ipx::get_port_maps WR_DATA -of_objects [ipx::get_bus_interfaces fifo_wr -of_objects [ipx::current_core]]]
ipx::add_port_map WR_EN [ipx::get_bus_interfaces fifo_wr -of_objects [ipx::current_core]]
set_property physical_name fifo_wr_en_o [ipx::get_port_maps WR_EN -of_objects [ipx::get_bus_interfaces fifo_wr -of_objects [ipx::current_core]]]
ipx::add_port_map FULL [ipx::get_bus_interfaces fifo_wr -of_objects [ipx::current_core]]
set_property physical_name fifo_full_i [ipx::get_port_maps FULL -of_objects [ipx::get_bus_interfaces fifo_wr -of_objects [ipx::current_core]]]

set_property core_revision 2 [ipx::current_core]
ipx::create_xgui_files [ipx::current_core]
ipx::update_checksums [ipx::current_core]
ipx::save_core [ipx::current_core]
set_property  ip_repo_paths  ./ [current_project]
update_ip_catalog
close_project