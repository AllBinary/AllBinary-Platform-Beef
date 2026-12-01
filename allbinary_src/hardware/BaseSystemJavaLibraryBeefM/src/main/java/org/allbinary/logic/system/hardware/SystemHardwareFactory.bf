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

    public class SystemHardwareFactory
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public HardwareInterface hardwareInterface;
        public static SystemHardwareFactory instance;

        static this()
        {
            SystemHardwareFactory.instance = new SystemHardwareFactory();
        }

        public void jfields_SystemHardwareFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.hardwareInterface = NoHardware.getInstance();
        }
    

        public static SystemHardwareFactory getInstance()
        {
        return SystemHardwareFactory.instance;
        }
    

        public this()
        {
            this.jfields_SystemHardwareFactory();
        }
    

        public virtual HardwareInterface getInstance(GenericOperatingSystem operatingSystemInterface)
        {
        {
            if (JR.same(this.hardwareInterface, NoHardware.getInstance()))
            {
                this.hardwareInterface = HardwareFactory.getInstance().getInstance(operatingSystemInterface);
            }
            this.logUtil.putF("Found Hardware", this, this.commonStrings.CONSTRUCTOR);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        return this.hardwareInterface;
        }
    

        public static String static_toString()
        {
        SystemHardwareFactory systemHardwareFactory = SystemHardwareFactory.getInstance();
        StringMaker osBuffer = new StringMaker();
        osBuffer.append_("Hardware Info: \n");
        if (systemHardwareFactory.hardwareInterface != null)
        {
            osBuffer.append_(JR.toString(systemHardwareFactory.hardwareInterface));
        }
        else
        {
            osBuffer.append_(StringUtil.getInstance().NULL_STRING);
        }
        return JR.toString(osBuffer);
        }
    }
}

