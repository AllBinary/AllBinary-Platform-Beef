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

    public class OperatingSystemFactory
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public GenericOperatingSystem genericOperatingSystem;
        public bool hasDetected;
        public static OperatingSystemFactory instance;

        static this()
        {
            OperatingSystemFactory.instance = new OperatingSystemFactory();
        }

        public void jfields_OperatingSystemFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.genericOperatingSystem = NoOperatingSystem.NO_OPERATING_SYSTEM;
            this.hasDetected = false;
        }
    

        public static OperatingSystemFactory getInstance()
        {
        return OperatingSystemFactory.instance;
        }
    

        public this()
        {
            this.jfields_OperatingSystemFactory();
        }
    

        public virtual GenericOperatingSystem getOperatingSystemInstance()
        {
        {
            OperatingSystems operatingSystems = OperatingSystems.getInstance();
            SystemProperties systemProperties = SystemProperties.getInstance();
            String osName = systemProperties.getName();
            String osArch = systemProperties.getArch();
            String osVersion = systemProperties.getVersion();
            if (!(this.hasDetected))
            {
                this.logUtil.putF(JR.cat("osName: ", JR.str(osName)), this, this.commonStrings.GET_INSTANCE);
                this.hasDetected = true;
                if (JString.indexOf(osName, operatingSystems.LINUX) >= 0)
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR))
                    {
                        this.logUtil.putF("Found a Linux OS", this, this.commonStrings.GET_INSTANCE);
                    }
                    this.genericOperatingSystem = LinuxOperatingSystemFactory.getInstance().getOperatingSystemInstance();
                }
                else if (JString.indexOf(osName, operatingSystems.WINDOWS) >= 0)
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR))
                    {
                        this.logUtil.putF("Found a Windows OS", this, this.commonStrings.GET_INSTANCE);
                    }
                    this.genericOperatingSystem = WindowsOperatingSystemFactory.getInstance().getOperatingSystemInstance();
                }
                else if (JString.indexOf(osName, operatingSystems.SOLARIS) >= 0)
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR))
                    {
                        this.logUtil.putF("Found a Solaris OS", this, this.commonStrings.GET_INSTANCE);
                    }
                    this.genericOperatingSystem = SolarisOperatingSystemFactory.getInstance().getOperatingSystemInstance();
                }
                else
                {
                    { JR.Throw(new JException(JR.toString(new StringMaker().append_("OS Not Supported: ").append_(osName)))); return default; }
                }
                Log log = LogFactory.getInstanceF(JR.toString(new StringMaker().append_("OperatingSystem Info: ").append_(StringUtil.getInstance().toString(this.genericOperatingSystem))), this, this.commonStrings.GET_INSTANCE);
                JSystem.out_.println(JR.toString(log));
                this.logUtil.putL(log);
            }
            return this.genericOperatingSystem;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            }
            return NoOperatingSystem.NO_OPERATING_SYSTEM;
        }
        }
    }
}

