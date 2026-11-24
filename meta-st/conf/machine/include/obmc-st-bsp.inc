# OpenBMC overrides of the STM32MP2 BSP (meta-st); `require` it from the board machine .conf

# ST variant of the phosphor image types (adds mmc-ext4-tar)
IMAGE_CLASSES:remove:stm32mp2common = " image_types_phosphor"
IMAGE_CLASSES:append:stm32mp2common = " image_types_phosphor_st phosphor-rootfs-postcommands"

# meta-phosphor drops udev from USERADD_PACKAGES, but systemd's sysusers.d still expects 'render'
EXTRA_USERS_PARAMS:append:pn-obmc-phosphor-image = " groupadd -r render;"

# Adds mctp/mctpd to the image and the MCTP kernel fragment of linux-stm32mp
include conf/distro/include/mctp.inc

# Deploys example TSV files to flash boards with CubeProgrammer
EXTRA_IMAGEDEPENDS += "flashlayouts:do_deploy"
