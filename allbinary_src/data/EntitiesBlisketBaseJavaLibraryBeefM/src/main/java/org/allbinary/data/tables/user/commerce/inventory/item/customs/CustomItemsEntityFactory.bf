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

    public class CustomItemsEntityFactory
    {
        public LogUtil logUtil;
        public static CustomItemsEntityFactory instance;

        static this()
        {
            CustomItemsEntityFactory.instance = new CustomItemsEntityFactory();
        }

        public void jfields_CustomItemsEntityFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static CustomItemsEntityFactory getInstance()
        {
        return CustomItemsEntityFactory.instance;
        }
    

        public this()
        {
            this.jfields_CustomItemsEntityFactory();
        }
    

        public virtual CustomItemsEntity getCustomItemsEntityInstance()
        {
        {
            return new CustomItemsEntity();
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

