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

    public class AbstractArrayListPool : PoolInterface
    {
        public CommonStrings commonStrings;
        public BasicArrayList buffers;
        public CacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface;

        public void jfields_AbstractArrayListPool()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.buffers = new BasicArrayListD();
        }
    

        public this(CacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface)
        {
            this.jfields_AbstractArrayListPool();
        this.cacheableInterfaceFactoryInterface = cacheableInterfaceFactoryInterface;
        }
    

        public virtual void clear()
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual CacheableInterface remove(Object key)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    

        public virtual void add(CacheableInterface cacheableInterface)
        {
        this.buffers.add(cacheableInterface);
        }
    

        public virtual void addArray(CacheableInterface[] cacheableInterfaces)
        {
        for (int32 index = 0; index < ((int32)cacheableInterfaces.Count); index++)
        {
            this.buffers.add(cacheableInterfaces[index]);
        }
        }
    }
}

