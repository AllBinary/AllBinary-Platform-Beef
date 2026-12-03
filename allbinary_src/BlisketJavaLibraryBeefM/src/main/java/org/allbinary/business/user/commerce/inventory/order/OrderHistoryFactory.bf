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

    public class OrderHistoryFactory
    {
        public LogUtil logUtil;

        public void jfields_OrderHistoryFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_OrderHistoryFactory();
        }
    

        public static OrderHistory getInstance(String id)
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            OrderHistoryEntity orderHistoryEntityInterface = new OrderHistoryEntity();
            return ((OrderHistory)(Object)(orderHistoryEntityInterface.getOrder(id)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR))
            {
                logUtil.put(commonStrings.EXCEPTION, "OrderHistoryFactory", commonStrings.GET_INSTANCE, e);
            }
            return null;
        }
        }
    }
}

