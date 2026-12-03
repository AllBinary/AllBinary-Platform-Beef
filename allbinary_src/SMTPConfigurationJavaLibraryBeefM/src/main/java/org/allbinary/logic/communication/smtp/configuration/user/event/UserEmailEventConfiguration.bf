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

    public class UserEmailEventConfiguration : UserEmailEventConfigurationInterface
    {
        public LogUtil logUtil;
        public String name;
        public String eventListenerClassPath;

        public void jfields_UserEmailEventConfiguration()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_UserEmailEventConfiguration();
        this.setName(StringUtil.getInstance().EMPTY_STRING);
        this.setEventListenerClassPath(StringUtil.getInstance().EMPTY_STRING);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            this.logUtil.putF("New", this, " Constructor");
        }
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_UserEmailEventConfiguration();
        this.setName(((String)(Object)(hashMap.get(UserEmailEventConfigurationData.NAME))));
        this.setEventListenerClassPath(((String)(Object)(hashMap.get(UserEmailEventConfigurationData.LISTENER_CLASSPATH))));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            this.logUtil.putF(JR.cat("Log: ", JR.str(this.log())), this, " Constructor");
        }
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        }
    

        public virtual String getEventListenerClassPath()
        {
        return this.eventListenerClassPath;
        }
    

        public virtual void setEventListenerClassPath(String eventListenerClassPath)
        {
        this.eventListenerClassPath = eventListenerClassPath;
        }
    

        public virtual String log()
        {
        return JR.cat(JR.cat(JR.cat(JR.cat("\nUser Email Event Log Info:", "\nName: "), JR.str(this.getName())), "\nEventListenerClassPath: "), JR.str(this.getEventListenerClassPath()));
        }
    }
}

