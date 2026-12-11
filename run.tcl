# Rebuild entry point. Source this from the Vivado Tcl console with the
# repository root as the working directory. Vivado 2018.2 is required:
# SIMD_top/create_bd.tcl returns unless [version -short] contains 2018.2.
#
# Each package_ip.tcl creates a project, adds the sources it names, and
# runs ipx::package_project. Several of those sources are not in this
# tree (see README.md). create_project.tcl then builds SIMD_top using
# absolute paths under C:/Users/Acer/Desktop/ADS/ADSL_Project_v_1/.

cd ./IP/video_generator
source package_ip.tcl
cd ../../

cd ./IP/memory_slave
source package_ip.tcl
cd ../../

cd ./IP/fifo_to_axi4
source package_ip.tcl
cd ../../

cd ./IP/axi4_to_fifo
source package_ip.tcl
cd ../../

cd ./IP/video_monitor
source package_ip.tcl
cd ../../

cd ./SIMD_top
source create_project.tcl