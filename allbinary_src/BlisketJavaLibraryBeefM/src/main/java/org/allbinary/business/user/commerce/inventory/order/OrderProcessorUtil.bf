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

    public class OrderProcessorUtil
    {
        public String ORDER_PROCESSED;
        public static OrderProcessorUtil instance;

        static this()
        {
            OrderProcessorUtil.instance = new OrderProcessorUtil();
        }

        public this()
        {
            this.jfields_OrderProcessorUtil();
        }

        public void jfields_OrderProcessorUtil()
        {
            this.ORDER_PROCESSED = "Order Processed";
        }
    

        public static OrderProcessorUtil getInstance()
        {
        return OrderProcessorUtil.instance;
        }
    

        public virtual String process(String userName, Order order)
        {
        OrderItemsEntity orderItems = new OrderItemsEntity();
        OrderHistoryEntity orderHistory = new OrderHistoryEntity();
        order.setId(new OrderIdGenerator().getNext());
        orderItems.insert(userName, order);
        orderHistory.insert(userName, order);
        return this.ORDER_PROCESSED;
        }
    }
}

