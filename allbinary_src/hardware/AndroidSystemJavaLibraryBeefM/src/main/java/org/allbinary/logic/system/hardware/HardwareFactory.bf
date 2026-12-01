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
        public LogUtil logUtil;
        public TsUtil tsUtil;
        public static HardwareFactory instance;

        static this()
        {
            HardwareFactory.instance = new HardwareFactory();
        }

        public void jfields_HardwareFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.tsUtil = TsUtil.getInstance();
        }
    

        public static HardwareFactory getInstance()
        {
        return HardwareFactory.instance;
        }
    

        public this()
        {
            this.jfields_HardwareFactory();
        }
    

        public virtual HardwareInterface getInstance(GenericOperatingSystem os)
        {
        {
            OperatingSystems operatingSystems = OperatingSystems.getInstance();
            if (this.tsUtil.compareTo(os.getName(), operatingSystems.ANDROID) == 0)
            {
                return new AndroidHardware();
            }
            else if (this.tsUtil.compareTo(os.getName(), operatingSystems.HARMONY) == 0)
            {
                return new AndroidHardware();
            }
            { JR.Throw(new JException(JR.cat("No Hardware Imp for: ", JR.str(os.getName())))); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put("Ignoring Exception Returning NoHardware", this, commonStrings.GET_INSTANCE, e);
            return new NoHardware();
        }
        }
    }
}

