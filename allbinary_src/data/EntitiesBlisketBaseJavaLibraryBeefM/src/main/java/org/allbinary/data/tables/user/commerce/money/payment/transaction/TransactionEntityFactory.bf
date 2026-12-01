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

    public class TransactionEntityFactory
    {
        public LogUtil logUtil;
        public static TransactionEntityFactory instance;

        static this()
        {
            TransactionEntityFactory.instance = new TransactionEntityFactory();
        }

        public void jfields_TransactionEntityFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static TransactionEntityFactory getInstance()
        {
        return TransactionEntityFactory.instance;
        }
    

        public this()
        {
            this.jfields_TransactionEntityFactory();
        }
    

        public virtual TransactionEntity getTransactionEntityInstance()
        {
        {
            return new TransactionEntity();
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

