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

    public class WorkFlowEntityFactory
    {
        public LogUtil logUtil;
        public static WorkFlowEntityFactory instance;

        static this()
        {
            WorkFlowEntityFactory.instance = new WorkFlowEntityFactory();
        }

        public void jfields_WorkFlowEntityFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static WorkFlowEntityFactory getInstance()
        {
        return WorkFlowEntityFactory.instance;
        }
    

        public this()
        {
            this.jfields_WorkFlowEntityFactory();
        }
    

        public virtual WorkFlowEntity create2()
        {
        {
            return new WorkFlowEntity();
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

