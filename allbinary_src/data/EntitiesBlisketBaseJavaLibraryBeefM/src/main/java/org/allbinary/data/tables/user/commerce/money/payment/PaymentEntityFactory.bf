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

    public class PaymentEntityFactory
    {
        public LogUtil logUtil;
        public static PaymentEntityFactory instance;

        static this()
        {
            PaymentEntityFactory.instance = new PaymentEntityFactory();
        }

        public void jfields_PaymentEntityFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static PaymentEntityFactory getInstance()
        {
        return PaymentEntityFactory.instance;
        }
    

        public this()
        {
            this.jfields_PaymentEntityFactory();
        }
    

        public virtual PaymentEntity getPaymentEntityInstance()
        {
        {
            return new PaymentEntity();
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

