

import std.stdio;
import std.string;
import core.sys.windows.winuser: EnumDisplayMonitors,
       GetMonitorInfo,
       MONITORINFOEX;
import core.sys.windows.winbase:GetLastError;
import core.sys.windows.windef: HDC,HMONITOR,LPRECT,LPARAM,DWORD,RECT,HANDLE,BYTE;
import core.sys.windows.dlgs;
import winmonitor.low;
import winmonitor.physical;
import std.conv;
import std.algorithm.iteration: filter,map;
////

////




enum NULL = cast(void*)0;


struct monitorSpec {
    string name,description;
    string caps;
    RECT position;
    HANDLE handle=void;
};


struct options {
    int verbose = 0;
    string command="";
    string monitor="";
    monitorSpec * activeMonitor=null;
    
};

monitorSpec*[] monitors;
monitorSpec*[string] monitorMap;


extern (Windows) int displayEnumCallback(HMONITOR hmon,
                                         HDC dc,
                                         LPRECT rect,
                                         LPARAM param) nothrow {
    Exception * tgt = cast(Exception*)param;
    try {
        MONITORINFOEX monInfo;
        monInfo.cbSize = monInfo.sizeof;
        hmon.GetMonitorInfo(&monInfo);
        DWORD cnt=0,capLen=0;
        PHYSICAL_MONITOR pm = void;
        auto phys = hmon.GetNumberOfPhysicalMonitorsFromHMONITOR(&cnt);
        string name  = monInfo.szDevice.ptr.fromStringz.text;
        hmon.GetPhysicalMonitorsFromHMONITOR(1,&pm);
        pm.hPhysicalMonitor.GetCapabilitiesStringLength(&capLen);
        string caps="???";
        if(capLen > 0){
            auto  inCaps = new char[capLen+1];
            if(pm.hPhysicalMonitor.CapabilitiesRequestAndCapabilitiesReply(inCaps.ptr,capLen+1)){
                caps = inCaps.ptr.fromStringz.dup;
            }
        }
        monitorSpec* ms = new monitorSpec();
        ms.name = name;
        ms.position = monInfo.rcWork;
        ms.caps=caps;
        ms.description = pm.szPhysicalMonitorDescription.ptr.fromStringz.text;
        ms.handle = pm.hPhysicalMonitor;
        monitors ~= ms; 
        //Link under name and number
        monitorMap[name[4..$].text]=ms;
        monitorMap[name[$-1].text]=ms;
        //writefln("Spec -> %s",*ms);
        /*writefln("Monitor - \n\tName:%s\n\tPosition:%s ",name,monInfo.rcWork); 
        writefln("\tPhysical Monitors:%d",cnt);
        writefln("\tFirst Monitor:%s",pm.szPhysicalMonitorDescription.ptr.fromStringz);
        writefln("\tCapabilities:\n%s",caps);
          */  
    }catch(Exception e) {
        try{
        writefln("Exception!!");
        if(tgt) *tgt=e;
        }catch(Exception e2){
        }
        return 0;
    }
    return 1;
}

__gshared options globalOptions;

void readCliOptions(ref options target, ref string[] args){
    import std.getopt;
    getopt(args,"verbose",&target.verbose,
           std.getopt.config.bundling,
           "query|q",(){target.command="query";},
           "get|g",(){ target.command = "get";},
           "set|s",(){ target.command = "set";},
           "monitor|m" , &target.monitor
          );
}

bool ensureMonitor(ref options target){
    scope(exit){
        if(target.activeMonitor){
            writefln("Selected Monitor: %s/%s",target.activeMonitor.name,target.activeMonitor.description);

        }
    }
    if(target.monitor == ""){
        writefln("ERR: No monitor selected!");
        return false;
    }
    if(target.monitor in monitorMap){
        target.activeMonitor = monitorMap[target.monitor];
        return true;
    }
    foreach(m;monitors){
        if(m.name == target.monitor) {
            target.activeMonitor = m;
            return true;
        }
    }
    writefln("ERR: monitor code '%s' does not map to a monitor!",target.monitor);
    return false;
}


//Ge tthe current feature value
int[] getFeatureState(monitorSpec * monitor,ubyte vcpCode){
    import std.windows.syserror;
    DWORD current,max;
    if(!GetVCPFeatureAndVCPFeatureReply(monitor.handle,cast(BYTE)vcpCode,null,&current,&max)){
        auto err =GetLastError();
        writefln("Error!: %d:%s",err,sysErrorString(err));
        return [];
    }
    return [current,max];
}

//Set A VCP feature
bool setFeatureState(monitorSpec * monitor,ubyte vcpCode,DWORD newValue){
    import std.windows.syserror;
    return SetVCPFeature(monitor.handle,vcpCode,newValue) != 0;
}

int main(string[] args){

    alias opts = globalOptions;
    globalOptions.readCliOptions(args);
    Exception * e =null;
    EnumDisplayMonitors(NULL,cast(const LPRECT)NULL,&displayEnumCallback,cast(LPARAM)&e);
    if(e != null){
        writefln("Error!:%s",e.info);
        return 1;
    }

    switch(opts.command){
        case "query":
            foreach(m;monitors){
                writefln("Monitors:%s",*m);
            }
            foreach(m;monitorMap.byKey()){
                writefln("Mappings for '%s'",m);
            }
            break;
        case "set":
            if(!opts.ensureMonitor) return 2;
            foreach(p;args[1..$]){
                auto parts =p.split("=").map!(a => to!byte(a,16));
                if(parts.length != 2){
                    writefln("ERR: Bad Parameter expected XX=YY| GOT %s",parts);
                    return 4;
                }
                writefln("Will set %x -> %x",parts[0],parts[1]);
                opts.activeMonitor.setFeatureState(parts[0],cast(DWORD)parts[1]);
            }
            break;
        case "get":
            if(!opts.ensureMonitor) return 2;
            foreach(p;args[1..$]){
                ubyte vcpCode = to!byte(p,16);
                writefln("Will get 0x%2x from %s",vcpCode,p);
                auto state=opts.activeMonitor.getFeatureState(vcpCode);
                writefln("Feature Code -> %s",state);
            }
            break;
        default:
            writefln("No command option passed???");
    }
    return 1;
}

void test(){

}


