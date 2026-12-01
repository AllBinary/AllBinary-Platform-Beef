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

    public class LinuxOperatingSystemFactory
    {
        public LogUtil logUtil;
        public static LinuxOperatingSystemFactory instance;

        static this()
        {
            LinuxOperatingSystemFactory.instance = new LinuxOperatingSystemFactory();
        }

        public void jfields_LinuxOperatingSystemFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static LinuxOperatingSystemFactory getInstance()
        {
        return LinuxOperatingSystemFactory.instance;
        }
    

        public this()
        {
            this.jfields_LinuxOperatingSystemFactory();
        }
    

        public virtual GenericOperatingSystem getOperatingSystemInstance()
        {
        {
            OperatingSystems operatingSystems = OperatingSystems.getInstance();
            String osName = SystemProperties.getInstance().getName();
            GenericOperatingSystem operatingSystemInterface = null;
            if (JString.compareTo(osName, operatingSystems.LINUX) == 0)
            {
                operatingSystemInterface = new LinuxOS();
            }
            else
            {
                if (operatingSystems.isUnknownSpecificOSAllowed())
                {
                    operatingSystemInterface = new LinuxOS();
                }
                else
                {
                    { JR.Throw(new JException(JR.cat("Specific Linux OS Not Supported: ", JR.str(osName)))); return default; }
                }
            }
            return operatingSystemInterface;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return NoOperatingSystem.NO_OPERATING_SYSTEM;
        }
        }
    }
}

