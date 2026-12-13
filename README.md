# windows-g510 — EDK2 UEFI & Windows 10 ARM64 for General Mobile GM 21 Plus (G510)

EDK2 UEFI firmware and Windows 10 ARM64 bring-up for **General Mobile GM 21 Plus (G510, k65v1_64_bsp, MediaTek MT6765G Helio G37)**.

## Verified Live on Physical G510
- **Live EDK2 UEFI Shell (Shell>):** Verified booting on hardware via BootShim + MT6765PKG_UEFI.fd.
- **Display (SimpleFbDxe):** 720x1600 (736 px stride / 2944 bytes, BGRA8888) at G510's LK mtkfb physical address x7E250000.
- **Interrupts & Timer:** ARM GIC-500 GICv3 (GICD=0x0c000000, GICR=0x0c100000) + ARMv8 Generic Timer (29/30/27/26 @ 13 MHz).
- **Storage (MsdcDxe + EmmcDxe):** MediaTek MSDC0 (x11230000) eMMC BlockIo driver ported from Project-Silicium/Mu-Silicium.
- **Memory Map:** Clean G510 4 GiB LPDDR4X layout avoiding ATF/TEE/ramoops reserved regions.
- **Persistent RAM Log:** FrameBufferSerialPortLib mirrors all UEFI boot output to x47C90000 (G510UEFI) for hands-off debugging from Linux.
- **2-OS Integration:** Chainloaded via kexec from [ubuntu-touch-g510](https://github.com/ervinnasiri-99/ubuntu-touch-g510) g510-bootmenu (Ubuntu Touch 24.04 + Windows 10 ARM64).

## Building
`ash
git clone https://github.com/tianocore/edk2 --recursive -b edk2-stable202302 edk2
git clone https://github.com/tianocore/edk2-platforms.git edk2-platforms
make -C edk2/BaseTools
. build_common.sh
./build_bootshim.sh
GCC5_AARCH64_PREFIX=aarch64-linux-gnu- build -j\ -a AARCH64 -t GCC5 -p MT6765Pkg/Devices/g510.dsc
cat BootShim/BootShim.bin workspace/Build/MT6765Pkg/DEBUG_GCC5/FV/MT6765PKG_UEFI.fd > g510-uefi.bin
`

## Credits & Attribution
- Base MT6765Pkg scaffolding: xiaomi-blossom-dev/edk2-mt6765 & ilapertsev-cmd/edk2-dandelion-port
- MsdcDxe MediaTek eMMC driver: Project-Silicium/Mu-Silicium (GPL-2.0)
- Ported & maintained for General Mobile GM 21 Plus (G510) by **Ervin** (ervinnasiri-99).
