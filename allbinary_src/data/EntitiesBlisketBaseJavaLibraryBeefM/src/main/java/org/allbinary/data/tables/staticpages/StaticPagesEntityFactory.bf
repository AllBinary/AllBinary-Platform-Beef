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

    public class StaticPagesEntityFactory
    {
        public LogUtil logUtil;
        public static StaticPagesEntityFactory instance;

        static this()
        {
            StaticPagesEntityFactory.instance = new StaticPagesEntityFactory();
        }

        public void jfields_StaticPagesEntityFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static StaticPagesEntityFactory getInstance()
        {
        return StaticPagesEntityFactory.instance;
        }
    

        public this()
        {
            this.jfields_StaticPagesEntityFactory();
        }
    

        public virtual StaticPagesEntity getStaticPagesEntityInstance()
        {
        {
            return new StaticPagesEntity();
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

