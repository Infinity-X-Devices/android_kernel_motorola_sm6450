### AnyKernel3 Ramdisk Mod Script
## osm0sis @ xda-developers

### AnyKernel setup
# global properties
properties() { '
kernel.string=HelloMoto-17 GKI 6.6 (BakaSU + SUSFS + Droidspaces)
do.devicecheck=0
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuponabort=0
device.name1=mumba
device.name2=vespera
device.name3=sm6450
supported.versions=14-17
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties


### AnyKernel install
## boot shell variables
block=boot;
is_slot_device=1;
ramdisk_compression=auto;
patch_vbmeta_flag=auto;

# import functions/variables and setup patching - see for reference (DO NOT REMOVE)
. tools/ak3-core.sh;

# GKI boot image install: replace kernel Image only, preserving vendor_boot/dtbo/init_boot
split_boot;
flash_boot;
## end boot install
