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

    public class BasicOptionItemsEntityFactory
    {
        public LogUtil logUtil;
        public static BasicOptionItemsEntityFactory instance;

        static this()
        {
            BasicOptionItemsEntityFactory.instance = new BasicOptionItemsEntityFactory();
        }

        public void jfields_BasicOptionItemsEntityFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static BasicOptionItemsEntityFactory getInstance()
        {
        return BasicOptionItemsEntityFactory.instance;
        }
    

        public this()
        {
            this.jfields_BasicOptionItemsEntityFactory();
        }
    

        public virtual BasicOptionItemsEntity getBasicOptionItemsEntityInstance()
        {
        {
            return new BasicOptionItemsEntity();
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

