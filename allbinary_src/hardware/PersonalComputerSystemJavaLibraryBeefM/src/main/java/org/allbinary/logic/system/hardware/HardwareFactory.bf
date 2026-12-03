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

    public class HardwareFactory
    {
        public static HardwareFactory instance;

        static this()
        {
            HardwareFactory.instance = new HardwareFactory();
        }
    

        public static HardwareFactory getInstance()
        {
        return HardwareFactory.instance;
        }
    

        public this()
        {
        }
    

        public static HardwareInterface getInstance(GenericOperatingSystem os)
        {
        {
            OperatingSystems operatingSystems = OperatingSystems.getInstance();
            if (JString.compareTo(os.getName(), operatingSystems.LINUX) == 0)
            {
                return ((HardwareInterface)(Object)(new LinuxHardware()));
            }
            else if (JString.indexOf(os.getName(), operatingSystems.WINDOWS) >= 0)
            {
                return ((HardwareInterface)(Object)(new WindowsHardware()));
            }
            { JR.Throw(new JException(JR.cat("No Hardware Imp for: ", JR.str(os.getName())))); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    }
}

