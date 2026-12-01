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

    public class UserEmailConfiguration : UserEmailConfigurationInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public UserEmailEventsConfigurationInterface userEmailEventsConfigurationInterface;

        public void jfields_UserEmailConfiguration()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_UserEmailConfiguration();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        }
        this.setUserEmailEventsConfigurationInterface(new UserEmailEventsConfiguration());
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_UserEmailConfiguration();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        }
        this.setUserEmailEventsConfigurationInterface(new UserEmailEventsConfiguration(hashMap));
        }
    

        public virtual UserEmailEventsConfigurationInterface getUserEmailEventsConfigurationInterface()
        {
        return this.userEmailEventsConfigurationInterface;
        }
    

        public virtual void setUserEmailEventsConfigurationInterface(UserEmailEventsConfigurationInterface userEmailEventsConfigurationInterface)
        {
        this.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface;
        }
    }
}

