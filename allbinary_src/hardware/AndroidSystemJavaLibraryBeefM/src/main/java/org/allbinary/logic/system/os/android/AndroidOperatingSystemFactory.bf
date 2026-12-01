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

    public class AndroidOperatingSystemFactory
    {
        public LogUtil logUtil;
        public TsUtil tsUtil;
        public static AndroidOperatingSystemFactory instance;

        static this()
        {
            AndroidOperatingSystemFactory.instance = new AndroidOperatingSystemFactory();
        }

        public void jfields_AndroidOperatingSystemFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.tsUtil = TsUtil.getInstance();
        }
    

        public static AndroidOperatingSystemFactory getInstance()
        {
        return AndroidOperatingSystemFactory.instance;
        }
    

        public this()
        {
            this.jfields_AndroidOperatingSystemFactory();
        }
    

        public virtual GenericOperatingSystem getOperatingSystemInstance()
        {
        {
            GenericOperatingSystem GenericOperatingSystem = null;
            SystemProperties systemProperties = SystemProperties.getInstance();
            String osName = systemProperties.getName();
            if (this.tsUtil.compareTo(osName, OperatingSystems.getInstance().ANDROID) == 0)
            {
                GenericOperatingSystem = new AndroidOS();
            }
            else
            {
                if (OperatingSystems.getInstance().isUnknownSpecificOSAllowed())
                {
                    GenericOperatingSystem = new AndroidOS();
                }
                else
                {
                    { JR.Throw(new JException(JR.cat("Specific Android OS Not Supported: ", JR.str(osName)))); return default; }
                }
            }
            return GenericOperatingSystem;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put("Failed to get OperatingSystem returning NoOperatingSystem", this, commonStrings.GET_INSTANCE, e);
            return NoOperatingSystem.NO_OPERATING_SYSTEM;
        }
        }
    }
}

