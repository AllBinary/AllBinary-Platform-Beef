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

    public class AdminEmailInfo : BasicEmailInfo
    {
        public LogUtil logUtil;

        public void jfields_AdminEmailInfo()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(String subject, String textBody) : base(subject, textBody)
        {
            this.jfields_AdminEmailInfo();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.init();
        }
    

        public override void init()
        {
        AdminConfigurationInterface adminConfigurationInterface = ((AdminConfigurationInterface)(Object)(new AdminConfiguration()));
        ContextConfigurationInterface contextConfigurationInterface = adminConfigurationInterface.getContextConfigurationInterface();
        EmailServerConfigurationInterface emailServerConfigurationInterface = contextConfigurationInterface.getEmailServerConfigurationInterface();
        this.setEmailServerConfigurationInterface(emailServerConfigurationInterface);
        }
    }
}

