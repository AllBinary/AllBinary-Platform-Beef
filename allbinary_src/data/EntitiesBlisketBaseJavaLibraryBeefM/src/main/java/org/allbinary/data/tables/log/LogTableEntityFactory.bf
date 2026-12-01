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

    public class LogTableEntityFactory
    {
        public LogUtil logUtil;
        public static LogTableEntityFactory instance;

        static this()
        {
            LogTableEntityFactory.instance = new LogTableEntityFactory();
        }

        public void jfields_LogTableEntityFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static LogTableEntityFactory getInstance()
        {
        return LogTableEntityFactory.instance;
        }
    

        public this()
        {
            this.jfields_LogTableEntityFactory();
        }
    

        public virtual LogTableEntity getLogTableEntityInstance()
        {
        {
            return new LogTableEntity();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
        }
        }
    }
}

