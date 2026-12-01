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

    public class WindowsOperatingSystemFactory
    {
        public LogUtil logUtil;
        public static WindowsOperatingSystemFactory instance;

        static this()
        {
            WindowsOperatingSystemFactory.instance = new WindowsOperatingSystemFactory();
        }

        public void jfields_WindowsOperatingSystemFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static WindowsOperatingSystemFactory getInstance()
        {
        return WindowsOperatingSystemFactory.instance;
        }
    

        public this()
        {
            this.jfields_WindowsOperatingSystemFactory();
        }
    

        public virtual GenericOperatingSystem getOperatingSystemInstance()
        {
        {
            OperatingSystems operatingSystems = OperatingSystems.getInstance();
            String osName = SystemProperties.getInstance().getName();
            GenericOperatingSystem operatingSystemInterface = null;
            if (JString.compareTo(osName, operatingSystems.WINDOWS_NT) == 0)
            {
                operatingSystemInterface = new WindowsOS();
            }
            else if (JString.compareTo(osName, operatingSystems.WINDOWS_10) == 0)
            {
                operatingSystemInterface = new WindowsOS();
            }
            else if (JString.compareTo(osName, operatingSystems.WINDOWS_11) == 0)
            {
                operatingSystemInterface = new WindowsOS();
            }
            else if (JString.compareTo(osName, operatingSystems.WINDOWS2000) == 0)
            {
                operatingSystemInterface = new WindowsOS();
            }
            else if (JString.compareTo(osName, operatingSystems.WINDOWS_XP) == 0)
            {
                operatingSystemInterface = new WindowsOS();
            }
            else if (JString.compareTo(osName, operatingSystems.WINDOWS_VISTA) == 0)
            {
                operatingSystemInterface = new WindowsOS();
            }
            else
            {
                if (operatingSystems.isUnknownSpecificOSAllowed())
                {
                    operatingSystemInterface = new WindowsOS();
                }
                else
                {
                    { JR.Throw(new JException(JR.cat("Specific Windows OS Not Supported: ", JR.str(osName)))); return default; }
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

