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

    public class AndroidSystemProperties
    {
        public CommonStrings commonStrings;
        public static AndroidSystemProperties SINGLETON;

        static this()
        {
            AndroidSystemProperties.SINGLETON = new AndroidSystemProperties(ResourceUtil.getInstance().getContext());
        }

        public void jfields_AndroidSystemProperties()
        {
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public static AndroidSystemProperties getInstance()
        {
        return AndroidSystemProperties.SINGLETON;
        }
    

        public this(Context context)
        {
            this.jfields_AndroidSystemProperties();
        }
    

        public virtual String getDeviceId()
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public virtual String getDeviceSoftwareVersion()
        {
        return this.commonStrings.DISABLE;
        }
    

        public virtual String getLine1Number()
        {
        return this.commonStrings.DISABLE;
        }
    

        public virtual String getNetworkCountryIso()
        {
        return this.commonStrings.DISABLE;
        }
    

        public virtual String getNetworkOperator()
        {
        return this.commonStrings.DISABLE;
        }
    

        public virtual String getNetworkOperatorName()
        {
        return this.commonStrings.DISABLE;
        }
    

        public virtual String getSimCountryIso()
        {
        return this.commonStrings.DISABLE;
        }
    

        public virtual String getSimOperator()
        {
        return this.commonStrings.DISABLE;
        }
    

        public virtual String getSimOperatorName()
        {
        return this.commonStrings.DISABLE;
        }
    

        public virtual String getSimSerialNumber()
        {
        return this.commonStrings.DISABLE;
        }
    

        public virtual String getSubscriberId()
        {
        return this.commonStrings.DISABLE;
        }
    

        public virtual String getVoiceMailAlphaTag()
        {
        return this.commonStrings.DISABLE;
        }
    

        public virtual String getVoiceMailNumber()
        {
        return this.commonStrings.DISABLE;
        }
    

        public virtual int32 getNetworkType()
        {
        return -1;
        }
    

        public virtual int32 getPhoneType()
        {
        return -1;
        }
    

        public virtual String getBoard()
        {
        return Build.BOARD;
        }
    

        public virtual String getBrand()
        {
        return Build.BRAND;
        }
    

        public virtual String getDevice()
        {
        return Build.DEVICE;
        }
    

        public virtual String getFingerprint()
        {
        return Build.FINGERPRINT;
        }
    

        public virtual String getHost()
        {
        return Build.HOST;
        }
    

        public virtual String getId()
        {
        return Build.ID;
        }
    

        public virtual String getModel()
        {
        return Build.MODEL;
        }
    

        public virtual String getProduct()
        {
        return Build.PRODUCT;
        }
    

        public virtual String getTags()
        {
        return Build.TAGS;
        }
    

        public virtual int64 getTime()
        {
        return Build.TIME;
        }
    

        public virtual String getType()
        {
        return Build.TYPE;
        }
    

        public virtual String getUser()
        {
        return Build.USER;
        }
    }
}

