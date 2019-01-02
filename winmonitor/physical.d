//
//    Copyright (C) Microsoft.  All rights reserved.
//

module winmonitor.physical;
import core.sys.windows.windef;
import core.sys.windows.basetsd;
import core.sys.windows.basetyps;
extern (Windows):

// __cplusplus 

/******************************************************************************
    Physical Monitor Type Definitions
******************************************************************************/

alias BOOL = int;

/******************************************************************************
    Physical Monitor Constants
******************************************************************************/

// A physical monitor description is always an array of 128 characters.  Some
// of the characters may not be used.
enum PHYSICAL_MONITOR_DESCRIPTION_SIZE = 128;

/******************************************************************************
    Physical Monitor Structures
******************************************************************************/
struct _PHYSICAL_MONITOR
{
    HANDLE hPhysicalMonitor;
    WCHAR[PHYSICAL_MONITOR_DESCRIPTION_SIZE] szPhysicalMonitorDescription;
}

alias PHYSICAL_MONITOR = _PHYSICAL_MONITOR;
alias LPPHYSICAL_MONITOR = _PHYSICAL_MONITOR*;
alias IDirect3DDevice9 = void*;

/******************************************************************************
    Physical Monitor Enumeration Functions
******************************************************************************/
BOOL GetNumberOfPhysicalMonitorsFromHMONITOR (
    HMONITOR hMonitor,
    LPDWORD pdwNumberOfPhysicalMonitors);
HRESULT GetNumberOfPhysicalMonitorsFromIDirect3DDevice9 (
    IDirect3DDevice9* pDirect3DDevice9,
    LPDWORD pdwNumberOfPhysicalMonitors);

BOOL GetPhysicalMonitorsFromHMONITOR (
    HMONITOR hMonitor,
    DWORD dwPhysicalMonitorArraySize,
    LPPHYSICAL_MONITOR pPhysicalMonitorArray);
HRESULT GetPhysicalMonitorsFromIDirect3DDevice9 (
    IDirect3DDevice9* pDirect3DDevice9,
    DWORD dwPhysicalMonitorArraySize,
    LPPHYSICAL_MONITOR pPhysicalMonitorArray);

BOOL DestroyPhysicalMonitor (HANDLE hMonitor);
BOOL DestroyPhysicalMonitors (
    DWORD dwPhysicalMonitorArraySize,
    LPPHYSICAL_MONITOR pPhysicalMonitorArray);

// __cplusplus 

/* WINAPI_FAMILY_PARTITION(WINAPI_PARTITION_DESKTOP) */

// PhysicalMonitorEnumerationAPI_h
