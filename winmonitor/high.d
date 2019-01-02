//
//    Copyright (C) Microsoft.  All rights reserved.
//

extern (C):

// __cplusplus 

/******************************************************************************
    Flags
******************************************************************************/
enum MC_CAPS_NONE = 0x00000000;
enum MC_CAPS_MONITOR_TECHNOLOGY_TYPE = 0x00000001;
enum MC_CAPS_BRIGHTNESS = 0x00000002;
enum MC_CAPS_CONTRAST = 0x00000004;
enum MC_CAPS_COLOR_TEMPERATURE = 0x00000008;
enum MC_CAPS_RED_GREEN_BLUE_GAIN = 0x00000010;
enum MC_CAPS_RED_GREEN_BLUE_DRIVE = 0x00000020;
enum MC_CAPS_DEGAUSS = 0x00000040;
enum MC_CAPS_DISPLAY_AREA_POSITION = 0x00000080;
enum MC_CAPS_DISPLAY_AREA_SIZE = 0x00000100;
enum MC_CAPS_RESTORE_FACTORY_DEFAULTS = 0x00000400;
enum MC_CAPS_RESTORE_FACTORY_COLOR_DEFAULTS = 0x00000800;
enum MC_RESTORE_FACTORY_DEFAULTS_ENABLES_MONITOR_SETTINGS = 0x00001000;

enum MC_SUPPORTED_COLOR_TEMPERATURE_NONE = 0x00000000;
enum MC_SUPPORTED_COLOR_TEMPERATURE_4000K = 0x00000001;
enum MC_SUPPORTED_COLOR_TEMPERATURE_5000K = 0x00000002;
enum MC_SUPPORTED_COLOR_TEMPERATURE_6500K = 0x00000004;
enum MC_SUPPORTED_COLOR_TEMPERATURE_7500K = 0x00000008;
enum MC_SUPPORTED_COLOR_TEMPERATURE_8200K = 0x00000010;
enum MC_SUPPORTED_COLOR_TEMPERATURE_9300K = 0x00000020;
enum MC_SUPPORTED_COLOR_TEMPERATURE_10000K = 0x00000040;
enum MC_SUPPORTED_COLOR_TEMPERATURE_11500K = 0x00000080;

/******************************************************************************
    Enumerations
******************************************************************************/
enum _MC_DISPLAY_TECHNOLOGY_TYPE
{
    MC_SHADOW_MASK_CATHODE_RAY_TUBE = 0,
    MC_APERTURE_GRILL_CATHODE_RAY_TUBE = 1,
    MC_THIN_FILM_TRANSISTOR = 2,
    MC_LIQUID_CRYSTAL_ON_SILICON = 3,
    MC_PLASMA = 4,
    MC_ORGANIC_LIGHT_EMITTING_DIODE = 5,
    MC_ELECTROLUMINESCENT = 6,
    MC_MICROELECTROMECHANICAL = 7,
    MC_FIELD_EMISSION_DEVICE = 8
}

alias MC_DISPLAY_TECHNOLOGY_TYPE = _MC_DISPLAY_TECHNOLOGY_TYPE;
alias LPMC_DISPLAY_TECHNOLOGY_TYPE = _MC_DISPLAY_TECHNOLOGY_TYPE*;

enum _MC_DRIVE_TYPE
{
    MC_RED_DRIVE = 0,
    MC_GREEN_DRIVE = 1,
    MC_BLUE_DRIVE = 2
}

alias MC_DRIVE_TYPE = _MC_DRIVE_TYPE;

enum _MC_GAIN_TYPE
{
    MC_RED_GAIN = 0,
    MC_GREEN_GAIN = 1,
    MC_BLUE_GAIN = 2
}

alias MC_GAIN_TYPE = _MC_GAIN_TYPE;

enum _MC_POSITION_TYPE
{
    MC_HORIZONTAL_POSITION = 0,
    MC_VERTICAL_POSITION = 1
}

alias MC_POSITION_TYPE = _MC_POSITION_TYPE;

enum _MC_SIZE_TYPE
{
    MC_WIDTH = 0,
    MC_HEIGHT = 1
}

alias MC_SIZE_TYPE = _MC_SIZE_TYPE;

enum _MC_COLOR_TEMPERATURE
{
    MC_COLOR_TEMPERATURE_UNKNOWN = 0,
    MC_COLOR_TEMPERATURE_4000K = 1,
    MC_COLOR_TEMPERATURE_5000K = 2,
    MC_COLOR_TEMPERATURE_6500K = 3,
    MC_COLOR_TEMPERATURE_7500K = 4,
    MC_COLOR_TEMPERATURE_8200K = 5,
    MC_COLOR_TEMPERATURE_9300K = 6,
    MC_COLOR_TEMPERATURE_10000K = 7,
    MC_COLOR_TEMPERATURE_11500K = 8
}

alias MC_COLOR_TEMPERATURE = _MC_COLOR_TEMPERATURE;
alias LPMC_COLOR_TEMPERATURE = _MC_COLOR_TEMPERATURE*;

/******************************************************************************
    Monitor capability functions
******************************************************************************/
_BOOL GetMonitorCapabilities (
    HANDLE hMonitor,
    LPDWORD pdwMonitorCapabilities,
    LPDWORD pdwSupportedColorTemperatures);

/******************************************************************************
    Monitor setting persistence functions
******************************************************************************/
_BOOL SaveCurrentMonitorSettings (HANDLE hMonitor);

/******************************************************************************
    Monitor meta-data functions
******************************************************************************/
_BOOL GetMonitorTechnologyType (HANDLE hMonitor, LPMC_DISPLAY_TECHNOLOGY_TYPE pdtyDisplayTechnologyType);

/******************************************************************************
    Monitor image calibration functions
******************************************************************************/
_BOOL GetMonitorBrightness (
    HANDLE hMonitor,
    LPDWORD pdwMinimumBrightness,
    LPDWORD pdwCurrentBrightness,
    LPDWORD pdwMaximumBrightness);
_BOOL GetMonitorContrast (
    HANDLE hMonitor,
    LPDWORD pdwMinimumContrast,
    LPDWORD pdwCurrentContrast,
    LPDWORD pdwMaximumContrast);
_BOOL GetMonitorColorTemperature (HANDLE hMonitor, LPMC_COLOR_TEMPERATURE pctCurrentColorTemperature);
_BOOL GetMonitorRedGreenOrBlueDrive (
    HANDLE hMonitor,
    MC_DRIVE_TYPE dtDriveType,
    LPDWORD pdwMinimumDrive,
    LPDWORD pdwCurrentDrive,
    LPDWORD pdwMaximumDrive);
_BOOL GetMonitorRedGreenOrBlueGain (
    HANDLE hMonitor,
    MC_GAIN_TYPE gtGainType,
    LPDWORD pdwMinimumGain,
    LPDWORD pdwCurrentGain,
    LPDWORD pdwMaximumGain);

_BOOL SetMonitorBrightness (HANDLE hMonitor, DWORD dwNewBrightness);
_BOOL SetMonitorContrast (HANDLE hMonitor, DWORD dwNewContrast);
_BOOL SetMonitorColorTemperature (HANDLE hMonitor, MC_COLOR_TEMPERATURE ctCurrentColorTemperature);
_BOOL SetMonitorRedGreenOrBlueDrive (HANDLE hMonitor, MC_DRIVE_TYPE dtDriveType, DWORD dwNewDrive);
_BOOL SetMonitorRedGreenOrBlueGain (HANDLE hMonitor, MC_GAIN_TYPE gtGainType, DWORD dwNewGain);
_BOOL DegaussMonitor (HANDLE hMonitor);

/******************************************************************************
    Monitor image size and position calibration functions
******************************************************************************/
_BOOL GetMonitorDisplayAreaSize (
    HANDLE hMonitor,
    MC_SIZE_TYPE stSizeType,
    LPDWORD pdwMinimumWidthOrHeight,
    LPDWORD pdwCurrentWidthOrHeight,
    LPDWORD pdwMaximumWidthOrHeight);
_BOOL GetMonitorDisplayAreaPosition (
    HANDLE hMonitor,
    MC_POSITION_TYPE ptPositionType,
    LPDWORD pdwMinimumPosition,
    LPDWORD pdwCurrentPosition,
    LPDWORD pdwMaximumPosition);
_BOOL SetMonitorDisplayAreaSize (
    HANDLE hMonitor,
    MC_SIZE_TYPE stSizeType,
    DWORD dwNewDisplayAreaWidthOrHeight);
_BOOL SetMonitorDisplayAreaPosition (
    HANDLE hMonitor,
    MC_POSITION_TYPE ptPositionType,
    DWORD dwNewPosition);

/******************************************************************************
    Restore to defaults functions
******************************************************************************/
_BOOL RestoreMonitorFactoryColorDefaults (HANDLE hMonitor);
_BOOL RestoreMonitorFactoryDefaults (HANDLE hMonitor);

// __cplusplus 

/* WINAPI_FAMILY_PARTITION(WINAPI_PARTITION_DESKTOP) */

// HighLevelMonitorConfigurationAPI_h
