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

    public class BasicQueue
    {
        public BasicArrayList queueVector;

        public void jfields_BasicQueue()
        {
            this.queueVector = new BasicArrayListD();
        }
    

        public this()
        {
            this.jfields_BasicQueue();
        }
    

        public virtual bool offer(Object anyType)
        {
        this.queueVector.add(anyType);
        return true;
        }
    

        public virtual void remove(Object anyType)
        {
        this.queueVector.remove(anyType);
        }
    

        public virtual Object removeLast()
        {
        Object anyType = this.queueVector.get(this.queueVector.size() - 1);
        this.queueVector.remove(anyType);
        return anyType;
        }
    }
}

