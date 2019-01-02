//
//    Copyright (C) Microsoft.  All rights reserved.
//
module winmonitor.low;
import core.sys.windows.windef;
import core.sys.windows.basetsd;
import core.sys.windows.basetyps;
extern (Windows):

// __cplusplus 

struct _MC_TIMING_REPORT
{
    DWORD dwHorizontalFrequencyInHZ;
    DWORD dwVerticalFrequencyInHZ;
    BYTE bTimingStatusByte;
}

alias MC_TIMING_REPORT = _MC_TIMING_REPORT;
alias LPMC_TIMING_REPORT = _MC_TIMING_REPORT*;

enum _MC_VCP_CODE_TYPE
{
    MC_MOMENTARY = 0,
    MC_SET_PARAMETER = 1
}

alias MC_VCP_CODE_TYPE = _MC_VCP_CODE_TYPE;
alias LPMC_VCP_CODE_TYPE = _MC_VCP_CODE_TYPE*;

BOOL GetVCPFeatureAndVCPFeatureReply (
    HANDLE hMonitor,
    BYTE bVCPCode,
    LPMC_VCP_CODE_TYPE pvct,
    LPDWORD pdwCurrentValue,
    LPDWORD pdwMaximumValue);

BOOL SetVCPFeature (HANDLE hMonitor, BYTE bVCPCode, DWORD dwNewValue);

BOOL SaveCurrentSettings (HANDLE hMonitor);

BOOL GetCapabilitiesStringLength (HANDLE hMonitor, LPDWORD pdwCapabilitiesStringLengthInCharacters);

BOOL CapabilitiesRequestAndCapabilitiesReply (
    HANDLE hMonitor,
    LPSTR pszASCIICapabilitiesString,
    DWORD dwCapabilitiesStringLengthInCharacters);

BOOL GetTimingReport (HANDLE hMonitor, LPMC_TIMING_REPORT pmtrMonitorTimingReport);

// __cplusplus 

/* WINAPI_FAMILY_PARTITION(WINAPI_PARTITION_DESKTOP) */

// LowLevelMonitorConfigurationAPI_h
