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
        public static OperatingSystemFactory instance;

        static this()
        {
            OperatingSystemFactory.instance = new OperatingSystemFactory();
        }

        public void jfields_OperatingSystemFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.genericOperatingSystem = NoOperatingSystem.NO_OPERATING_SYSTEM;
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
            String osString = JR.toString(new StringMaker().append_("OperatingSystem Info: ").append_(JR.toString(this.genericOperatingSystem)));
            JSystem.out_.println(osString);
            this.logUtil.putF(osString, this, commonStrings.GET_INSTANCE);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
        }
        return this.genericOperatingSystem;
        }
    }
}

