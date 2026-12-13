#include <Uefi.h>
#include <Library/MsdcImplLib.h>

/*
 * G510 (MT6765G): MSDC0 (0x11230000) is kept powered & clocked at 400 MHz
 * (MSDCPLL + TOP_MSDC50_0 + INFRA_MSDC0) by both LK direct boot and
 * Linux kernel msdc_drv_shutdown() on kexec.
 */
MSDC_PLATFORM_INFO gPlatformInfo = {
  .NumberOfHosts  = 1,
  .UseTop         = FALSE,
  .MsdcPadTuneReg = 0xf0,
  .TuningStep     = {32, 64},
  .AsyncFifo      = TRUE,
  .BusyCheck      = TRUE,
  .StopClkFix     = TRUE,
  .EnhanceRx      = TRUE
};

VOID GetSourceClockRate (UINT32 Index, UINTN *Hz) { *Hz = 400000000; }
VOID SourceClockControl (UINT32 Index, BOOLEAN Enable) { }
VOID ClockControl (UINT32 Index, BOOLEAN Enable) { }
VOID PowerControl (UINT32 Index, BOOLEAN Enable) { }
VOID InitGpio (UINT32 Index) { }
