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

    public class CategoryEntityFactory
    {
        public LogUtil logUtil;
        public static CategoryEntityFactory instance;

        static this()
        {
            CategoryEntityFactory.instance = new CategoryEntityFactory();
        }

        public void jfields_CategoryEntityFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static CategoryEntityFactory getInstance()
        {
        return CategoryEntityFactory.instance;
        }
    

        public this()
        {
            this.jfields_CategoryEntityFactory();
        }
    

        public virtual CategoryEntity getCategoryEntityInstance()
        {
        {
            return new CategoryEntity();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                this.logUtil.put(commonStrings.EXCEPTION, this, "getCategoryEntityInstance()", e);
            }
            return null;
        }
        }
    }
}

