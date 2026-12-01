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

    public class CachePolicy
    {
        public String name;
        public int64 maxTime;
        public int64 maxSize;
    

        public this(String name, int64 maxTime, int64 maxSize)
        {
        this.name = name;
        this.setMaxTime(maxTime);
        this.setMaxSize(maxSize);
        }
    

        public virtual int64 getMaxTime()
        {
        return this.maxTime;
        }
    

        public virtual void setMaxTime(int64 maxTime)
        {
        this.maxTime = maxTime;
        }
    

        public virtual int64 getMaxSize()
        {
        return this.maxSize;
        }
    

        public virtual void setMaxSize(int64 maxSize)
        {
        this.maxSize = maxSize;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    }
}

