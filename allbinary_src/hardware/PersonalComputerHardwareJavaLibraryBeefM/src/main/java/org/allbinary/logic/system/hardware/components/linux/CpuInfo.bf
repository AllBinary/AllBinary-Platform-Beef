// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
namespace AllBinary
{

    public class CpuInfo
    {
        public String name;
        public static CpuInfo PROCESSOR;
        public static CpuInfo VENDORID;
        public static CpuInfo CPUFAMILY;
        public static CpuInfo MODEL;
        public static CpuInfo MODELNAME;
        public static CpuInfo STEPPING;
        public static CpuInfo CPUMHZ;
        public static CpuInfo CACHESIZE;
        public static CpuInfo FDIVBUG;
        public static CpuInfo HLTBUG;
        public static CpuInfo F00FBUG;
        public static CpuInfo COMABUG;
        public static CpuInfo FPU;
        public static CpuInfo FPUEXCEPTION;
        public static CpuInfo CPUIDLEVEL;
        public static CpuInfo WP;
        public static CpuInfo FLAGS;
        public static CpuInfo BOGOMIPS;

        static this()
        {
            CpuInfo.PROCESSOR = new CpuInfo("processor");
            CpuInfo.VENDORID = new CpuInfo("vendor_id");
            CpuInfo.CPUFAMILY = new CpuInfo("cpu family");
            CpuInfo.MODEL = new CpuInfo("model");
            CpuInfo.MODELNAME = new CpuInfo("model name");
            CpuInfo.STEPPING = new CpuInfo("stepping");
            CpuInfo.CPUMHZ = new CpuInfo("cpu MHz");
            CpuInfo.CACHESIZE = new CpuInfo("cache size");
            CpuInfo.FDIVBUG = new CpuInfo("fdiv_bug");
            CpuInfo.HLTBUG = new CpuInfo("hlt_bug");
            CpuInfo.F00FBUG = new CpuInfo("f00f_bug");
            CpuInfo.COMABUG = new CpuInfo("coma_bug");
            CpuInfo.FPU = new CpuInfo("fpu");
            CpuInfo.FPUEXCEPTION = new CpuInfo("fpu_exception");
            CpuInfo.CPUIDLEVEL = new CpuInfo("cache size");
            CpuInfo.WP = new CpuInfo("yes");
            CpuInfo.FLAGS = new CpuInfo("flags");
            CpuInfo.BOGOMIPS = new CpuInfo("bogomips");
        }
    

        public this(String name)
        {
        this.name = name;
        }
    

        public override String toString()
        {
        return this.name;
        }
    }
}

