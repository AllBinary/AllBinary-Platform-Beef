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

    public class ContextConfiguration : ContextConfigurationInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public EmailServerConfigurationInterface emailServerConfigurationInterface;

        public void jfields_ContextConfiguration()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_ContextConfiguration();
        this.logUtil.putF(this.commonStrings.START, this, "ContextConfiguration");
        this.setEmailServerConfigurationInterface(((EmailServerConfigurationInterface)(Object)(new EmailServerConfiguration())));
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_ContextConfiguration();
        this.logUtil.putF(this.commonStrings.START, this, "ContextConfiguration(HashMap)");
        this.setEmailServerConfigurationInterface(((EmailServerConfigurationInterface)(Object)(new EmailServerConfiguration(hashMap))));
        }
    

        public virtual EmailServerConfigurationInterface getEmailServerConfigurationInterface()
        {
        return this.emailServerConfigurationInterface;
        }
    

        public virtual void setEmailServerConfigurationInterface(EmailServerConfigurationInterface emailServerConfigurationInterface)
        {
        this.emailServerConfigurationInterface = emailServerConfigurationInterface;
        }
    }
}

