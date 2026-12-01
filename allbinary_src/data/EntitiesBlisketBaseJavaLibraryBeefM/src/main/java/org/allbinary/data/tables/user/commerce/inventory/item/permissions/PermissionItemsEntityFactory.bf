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

    public class PermissionItemsEntityFactory
    {
        public LogUtil logUtil;
        public static PermissionItemsEntityFactory instance;

        static this()
        {
            PermissionItemsEntityFactory.instance = new PermissionItemsEntityFactory();
        }

        public void jfields_PermissionItemsEntityFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static PermissionItemsEntityFactory getInstance()
        {
        return PermissionItemsEntityFactory.instance;
        }
    

        public this()
        {
            this.jfields_PermissionItemsEntityFactory();
        }
    

        public static PermissionItemsEntity getPermissionItemsEntityInstance()
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            return new PermissionItemsEntity();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                logUtil.put(commonStrings.EXCEPTION, "PermissionItemsEntityFactory", commonStrings.GET_INSTANCE, e);
            }
            return null;
        }
        }
    }
}

