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

    public class AndroidOS : GenericOperatingSystem
    {
        public StringMaker stringBuffer;
        public String DEVICE_ID;
        public String DEVICE_SOFTWARE_VERSION;
        public String LINE_1_NUMBER;
        public String OUYA;

        public void jfields_AndroidOS()
        {
            this.stringBuffer = new StringMaker();
            this.DEVICE_ID = "DeviceId";
            this.DEVICE_SOFTWARE_VERSION = "DeviceSoftwareVersion";
            this.LINE_1_NUMBER = "Line1Number";
            this.OUYA = "ouya";
        }
    

        public this()
        {
            this.jfields_AndroidOS();
        int32 SDK_VERSION = AndroidInfoFactory.getInstance().getVersion();
        if (SDK_VERSION > 10)
        {
            this.scalable = true;
        }
        AndroidSystemProperties properties = AndroidSystemProperties.getInstance();
        CommonSeps commonStrings = CommonSeps.getInstance();
        this.stringBuffer.append_(this.DEVICE_ID);
        this.stringBuffer.append_(commonStrings.EQUALS);
        this.stringBuffer.append_(properties.getDeviceId());
        this.stringBuffer.append_(commonStrings.SPACE);
        this.stringBuffer.append_(this.DEVICE_SOFTWARE_VERSION);
        this.stringBuffer.append_(commonStrings.EQUALS);
        this.stringBuffer.append_(properties.getDeviceSoftwareVersion());
        this.stringBuffer.append_(commonStrings.SPACE);
        this.stringBuffer.append_(this.LINE_1_NUMBER);
        this.stringBuffer.append_(commonStrings.EQUALS);
        this.stringBuffer.append_(properties.getLine1Number());
        this.stringBuffer.append_(commonStrings.SPACE);
        this.stringBuffer.append_("NetworkCountryIso");
        this.stringBuffer.append_(commonStrings.EQUALS);
        this.stringBuffer.append_(properties.getNetworkCountryIso());
        this.stringBuffer.append_(commonStrings.SPACE);
        this.stringBuffer.append_("NetworkOperator");
        this.stringBuffer.append_(commonStrings.EQUALS);
        this.stringBuffer.append_(properties.getNetworkOperator());
        this.stringBuffer.append_(commonStrings.SPACE);
        this.stringBuffer.append_("NetworkOperatorName");
        this.stringBuffer.append_(commonStrings.EQUALS);
        this.stringBuffer.append_(properties.getNetworkOperatorName());
        this.stringBuffer.append_(commonStrings.SPACE);
        this.stringBuffer.append_("NetworkType");
        this.stringBuffer.append_(commonStrings.EQUALS);
        this.stringBuffer.appendint(properties.getNetworkType());
        this.stringBuffer.append_(commonStrings.SPACE);
        this.stringBuffer.append_("PhoneType");
        this.stringBuffer.append_(commonStrings.EQUALS);
        this.stringBuffer.appendint(properties.getPhoneType());
        this.stringBuffer.append_(commonStrings.SPACE);
        this.stringBuffer.append_("SimCountryIso");
        this.stringBuffer.append_(commonStrings.EQUALS);
        this.stringBuffer.append_(properties.getSimCountryIso());
        this.stringBuffer.append_(commonStrings.SPACE);
        this.stringBuffer.append_("SimOperator");
        this.stringBuffer.append_(commonStrings.EQUALS);
        this.stringBuffer.append_(properties.getSimOperator());
        this.stringBuffer.append_(commonStrings.SPACE);
        this.stringBuffer.append_("SimOperatorName");
        this.stringBuffer.append_(commonStrings.EQUALS);
        this.stringBuffer.append_(properties.getSimOperatorName());
        this.stringBuffer.append_(commonStrings.SPACE);
        this.stringBuffer.append_("SimSerialNumber");
        this.stringBuffer.append_(commonStrings.EQUALS);
        this.stringBuffer.append_(properties.getSimSerialNumber());
        this.stringBuffer.append_(commonStrings.SPACE);
        this.stringBuffer.append_("SubscriberId");
        this.stringBuffer.append_(commonStrings.EQUALS);
        this.stringBuffer.append_(properties.getSubscriberId());
        this.stringBuffer.append_(commonStrings.SPACE);
        this.stringBuffer.append_("VoiceMailAlphaTag");
        this.stringBuffer.append_(commonStrings.EQUALS);
        this.stringBuffer.append_(properties.getVoiceMailAlphaTag());
        this.stringBuffer.append_(commonStrings.SPACE);
        this.stringBuffer.append_("VoiceMailNumber");
        this.stringBuffer.append_(commonStrings.EQUALS);
        this.stringBuffer.append_(properties.getVoiceMailNumber());
        this.stringBuffer.append_(commonStrings.SPACE);
        }
    

        public override bool isOverScan()
        {
        AndroidSystemProperties properties = AndroidSystemProperties.getInstance();
        if (JString.indexOf(JString.toLowerCase(properties.getDevice()), this.OUYA) >= 0)
        {
            return true;
        }
        return false;
        }
    

        public override int32 getOverScanXPercent()
        {
        return 90;
        }
    

        public override int32 getOverScanYPercent()
        {
        return 90;
        }
    

        public override String toString()
        {
        StringMaker osBuffer = new StringMaker();
        osBuffer.append_(base.toString());
        osBuffer.append_(CommonSeps.getInstance().SPACE);
        osBuffer.append_("Other System Info: \n");
        osBuffer.append_(JR.toString(this.stringBuffer));
        return JR.toString(osBuffer);
        }
    }
}

