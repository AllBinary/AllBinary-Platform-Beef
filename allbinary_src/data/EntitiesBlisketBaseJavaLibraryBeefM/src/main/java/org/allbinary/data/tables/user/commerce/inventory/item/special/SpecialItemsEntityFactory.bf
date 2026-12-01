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

    public class SpecialItemsEntityFactory
    {
        public LogUtil logUtil;
        public static SpecialItemsEntityFactory instance;

        static this()
        {
            SpecialItemsEntityFactory.instance = new SpecialItemsEntityFactory();
        }

        public void jfields_SpecialItemsEntityFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static SpecialItemsEntityFactory getInstance()
        {
        return SpecialItemsEntityFactory.instance;
        }
    

        public this()
        {
            this.jfields_SpecialItemsEntityFactory();
        }
    

        public virtual SpecialItemsEntity getSpecialItemsEntityInstance()
        {
        {
            return new SpecialItemsEntity();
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

