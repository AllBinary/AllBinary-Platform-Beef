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

    public class StoreEmailInfo : BasicEmailInfo
    {
        public LogUtil logUtil;
        public StoreFrontInterface storeFrontInterface;

        public void jfields_StoreEmailInfo()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(StoreFrontInterface storeFrontInterface, String subject, String textBody) : base(subject, textBody)
        {
            this.jfields_StoreEmailInfo();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.storeFrontInterface = storeFrontInterface;
        this.init();
        }
    

        public override void init()
        {
        ContextConfigurationInterface contextConfigurationInterface = this.storeFrontInterface.getContextConfigurationInterface();
        EmailServerConfigurationInterface emailServerConfigurationInterface = contextConfigurationInterface.getEmailServerConfigurationInterface();
        this.setEmailServerConfigurationInterface(emailServerConfigurationInterface);
        }
    }
}

