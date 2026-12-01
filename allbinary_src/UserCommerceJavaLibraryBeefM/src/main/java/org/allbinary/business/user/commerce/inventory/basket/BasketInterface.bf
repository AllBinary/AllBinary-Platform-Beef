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

    public interface BasketInterface
    {
        void addItem(String id, String num);
        void removeItem(String id);
        void adjustItem(String id, String num);
        String getTotalWeight();
        Object getNumberOfItems();
        Set getIds();
        HashMap getItems();
        Object getNumberOf(String product);
        Money getSubTotal();
    }
}

