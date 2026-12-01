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
        CommonStrings commonStrings = CommonStrings.getInstance();
        {
            SystemProperties systemProperties = SystemProperties.getInstance();
            String osName = systemProperties.getName();
            if (!(this.hasDetected))
            {
                this.hasDetected = true;
                if (JString.indexOf(osName, OperatingSystems.getInstance().ANDROID) >= 0)
                {
                    this.logUtil.putF("Found a Android OS", this, commonStrings.GET_INSTANCE);
                    this.genericOperatingSystem = AndroidOperatingSystemFactory.getInstance().getOperatingSystemInstance();
                    this.logUtil.putF(JR.toString(new StringMaker().append_("Operating System Info: ").append_(JR.toString(this.genericOperatingSystem))), this, commonStrings.GET_INSTANCE);
                }
                else if (JString.indexOf(osName, OperatingSystems.getInstance().HARMONY) >= 0)
                {
                    this.logUtil.putF("Found a Harmony OS", this, commonStrings.GET_INSTANCE);
                    this.genericOperatingSystem = AndroidOperatingSystemFactory.getInstance().getOperatingSystemInstance();
                    this.logUtil.putF(JR.toString(new StringMaker().append_("Operating System Info: ").append_(JR.toString(this.genericOperatingSystem))), this, commonStrings.GET_INSTANCE);
                }
                else
                {
                    { JR.Throw(new JException(JR.toString(new StringMaker().append_("OS Not Supported: ").append_(osName)))); return default; }
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.genericOperatingSystem = NoOperatingSystem.NO_OPERATING_SYSTEM;
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
        }
        return this.genericOperatingSystem;
        }
    }
}

