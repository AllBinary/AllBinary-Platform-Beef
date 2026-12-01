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

    public class TransactionType
    {
        public String name;
    

        public this(String name)
        {
        this.name = name;
        }
    

        public virtual bool isEqual(TransactionType transactionType)
        {
        if (JString.compareTo(JR.toString(this), JR.toString(transactionType)) == 0)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public override String toString()
        {
        return this.name;
        }
    }
}

