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

    public class SolarisOperatingSystemFactory
    {
        public LogUtil logUtil;
        public static SolarisOperatingSystemFactory instance;

        static this()
        {
            SolarisOperatingSystemFactory.instance = new SolarisOperatingSystemFactory();
        }

        public void jfields_SolarisOperatingSystemFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static SolarisOperatingSystemFactory getInstance()
        {
        return SolarisOperatingSystemFactory.instance;
        }
    

        public this()
        {
            this.jfields_SolarisOperatingSystemFactory();
        }
    

        public virtual GenericOperatingSystem getOperatingSystemInstance()
        {
        {
            OperatingSystems operatingSystems = OperatingSystems.getInstance();
            String osName = SystemProperties.getInstance().getName();
            GenericOperatingSystem operatingSystemInterface = null;
            if (JString.compareTo(osName, operatingSystems.SOLARIS) == 0)
            {
                operatingSystemInterface = new SolarisOS();
            }
            else
            {
                if (operatingSystems.isUnknownSpecificOSAllowed())
                {
                    operatingSystemInterface = new SolarisOS();
                }
                else
                {
                    { JR.Throw(new JException(JR.cat("Specific Solaris OS Not Supported: ", JR.str(osName)))); return default; }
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

