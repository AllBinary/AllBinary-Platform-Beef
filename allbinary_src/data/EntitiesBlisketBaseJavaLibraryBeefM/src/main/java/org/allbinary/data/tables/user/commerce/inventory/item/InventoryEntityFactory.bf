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

    public class InventoryEntityFactory
    {
        public LogUtil logUtil;
        public static InventoryEntityFactory instance;

        static this()
        {
            InventoryEntityFactory.instance = new InventoryEntityFactory();
        }

        public void jfields_InventoryEntityFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static InventoryEntityFactory getInstance()
        {
        return InventoryEntityFactory.instance;
        }
    

        public this()
        {
            this.jfields_InventoryEntityFactory();
        }
    

        public virtual InventoryEntity getInventoryEntityInstance()
        {
        {
            return new InventoryEntity();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                this.logUtil.put(commonStrings.EXCEPTION, this, "getInventoryEntityInstance()", e);
            }
            return null;
        }
        }
    }
}

