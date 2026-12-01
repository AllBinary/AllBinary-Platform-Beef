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

    public class BasicGroupItemsEntityFactory
    {
        public LogUtil logUtil;
        public static BasicGroupItemsEntityFactory instance;

        static this()
        {
            BasicGroupItemsEntityFactory.instance = new BasicGroupItemsEntityFactory();
        }

        public void jfields_BasicGroupItemsEntityFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static BasicGroupItemsEntityFactory getInstance()
        {
        return BasicGroupItemsEntityFactory.instance;
        }
    

        public this()
        {
            this.jfields_BasicGroupItemsEntityFactory();
        }
    

        public virtual BasicGroupItemsEntity getBasicGroupItemsEntityInstance()
        {
        {
            return new BasicGroupItemsEntity();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
        }
        }
    }
}

