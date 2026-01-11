;==============================================================
; setFlashWindowEx — Flashes a window caption/taskbar button via FlashWindowEx
;
; GitHub: https://github.com/SevenKeyboard/set-flash-window-ex
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;==============================================================

/*
    FLASHW_ALL          0x00000003
    FLASHW_CAPTION      0x00000001
    FLASHW_STOP         0
    FLASHW_TIMER        0x00000004
    FLASHW_TIMERNOFG    0x0000000C
    FLASHW_TRAY         0x00000002
*/

class VersionManager_setFlashWindowEx
{
    static _ := VersionManager_setFlashWindowEx._init()
    _init()    {
        global
        SETFLASHWINDOWEX_VERSION := "1.0.0"
    }
}
setFlashWindowEx(hWnd, flags := 0x00000003, count := 6, timeout := 75)    {
    if (A_PtrSize == 8)    {
        varSetCapacity(FLASHWINFO, cbSize := 32, 0)
        ,numPut(cbSize  ,FLASHWINFO, 0, "UInt")
        ,numPut(hWnd    ,FLASHWINFO, 8, "Ptr")
        ,numPut(flags   ,FLASHWINFO, 16, "UInt")
        ,numPut(count   ,FLASHWINFO, 20, "UInt")
        ,numPut(timeout ,FLASHWINFO, 24, "UInt")
        return dllCall("User32.dll\FlashWindowEx", "Ptr",&FLASHWINFO)
    }  else  {
        varSetCapacity(FLASHWINFO, cbSize := 20, 0)
        ,numPut(cbSize  ,FLASHWINFO, 0, "UInt")
        ,numPut(hWnd    ,FLASHWINFO, 4, "Ptr")
        ,numPut(flags   ,FLASHWINFO, 8, "UInt")
        ,numPut(count   ,FLASHWINFO, 12, "UInt")
        ,numPut(timeout ,FLASHWINFO, 16, "UInt")
        return dllCall("User32.dll\FlashWindowEx", "Ptr",&FLASHWINFO)
    }
}