#ifndef _MEMORY_MAP_HELPER_LIB_H_
#define _MEMORY_MAP_HELPER_LIB_H_
#include <Uefi.h>
#include <Library/BaseLib.h>
typedef struct {
  EFI_PHYSICAL_ADDRESS Address;
  UINT64 Length;
} EFI_MEMORY_REGION_DESCRIPTOR;

STATIC inline EFI_STATUS LocateMemoryRegionByName(IN CHAR8 *Name, OUT EFI_MEMORY_REGION_DESCRIPTOR *Region) {
  if (AsciiStrCmp(Name, "MSDC-0") == 0) {
    Region->Address = 0x11230000;
    Region->Length  = 0x00010000;
    return EFI_SUCCESS;
  }
  if (AsciiStrCmp(Name, "MSDC Top-0") == 0) {
    Region->Address = 0x11CD0000;
    Region->Length  = 0x00010000;
    return EFI_SUCCESS;
  }
  return EFI_NOT_FOUND;
}
#endif
