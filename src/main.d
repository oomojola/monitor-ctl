#!rdmd


import std.stdio;
import core.sys.windows.winuser: EnumDisplayMonitors,HDC,HMONITOR;
import core.sys.windows.win

extern (Windows) int displayEnumCallback(HMONITOR data,
                                         HDC dc,
                                         LPRECT rect,
                                         LPARAM param){
    return 1;
}



void main(){
    EnumDisplayMonitors(null,null,displayEnumCallback,null);
    writeln("Testing",EnumDisplayMonitors);
}
