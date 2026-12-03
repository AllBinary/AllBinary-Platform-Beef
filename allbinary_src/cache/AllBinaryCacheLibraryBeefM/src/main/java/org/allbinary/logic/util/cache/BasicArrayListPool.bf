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

    public class BasicArrayListPool : AbstractArrayListPool
    {
    

        public this(CacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface) : base(cacheableInterfaceFactoryInterface)
        {
        
        }
    

        public override void clear()
        {
        this.buffers.clear();
        }
    

        public override CacheableInterface remove(Object key)
        {
        int32 size = this.buffers.size();
        if (size > 0)
        {
            return ((CacheableInterface)(Object)(this.buffers.removeAt(size - 1)));
        }
        else
        {
            return this.cacheableInterfaceFactoryInterface.getInstance(key);
        }
        }
    

        public virtual void addAll(BasicArrayList usedList)
        {
        for (int32 index = usedList.size(); (--index) >= 0; )
        {
            CacheableInterface anyType = ((CacheableInterface)(Object)(usedList.objectArray[index]));
            this.add(anyType);
        }
        usedList.clear();
        }
    

        public virtual void releaseUsedBackToPool(BasicArrayList usedList)
        {
        for (int32 index = usedList.size(); (--index) >= 0; )
        {
            BasicArrayListCacheable list = ((BasicArrayListCacheable)(Object)(usedList.objectArray[index]));
            if (list.size() == 0)
            {
                usedList.removeAt(index);
                this.add(list);
            }
        }
        }
    }
}

