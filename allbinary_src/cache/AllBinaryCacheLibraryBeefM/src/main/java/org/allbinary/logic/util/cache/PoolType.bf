// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2007 AllBinary 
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

    public class PoolType
    {
        public CacheType cacheType;
    

        public this(CacheType cacheType)
        {
        this.cacheType = cacheType;
        }
    

        public virtual CacheType getCacheType()
        {
        return this.cacheType;
        }
    

        public override String toString()
        {
        String POOL_TYPE = "PoolType: ";
        return JR.cat(JR.str(POOL_TYPE), JR.str(JR.toString(this.getCacheType())));
        }
    }
}

