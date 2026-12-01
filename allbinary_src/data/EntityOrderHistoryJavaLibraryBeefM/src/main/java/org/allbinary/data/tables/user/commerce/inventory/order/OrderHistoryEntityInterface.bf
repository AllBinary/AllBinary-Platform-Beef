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

    public interface OrderHistoryEntityInterface : BasicDataTableInterface
    {
        void insert(String userName, Order order);
        void setStatus(String orderId, String status);
        void setPaymentMethod(String orderId, String status);
        BasicArrayList getStoreOrders(StoreFrontInterface storeFrontInterface);
        BasicArrayList getOrders(String userName);
        BasicArrayList getOrders(String status, String fromDate, String toDate);
        OrderHistory getOrder(String id);
        void update(HashMap whereHashMap, HashMap orderHashMap);
    }
}

