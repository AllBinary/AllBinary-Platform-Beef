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

    public class IndexedBasicArrayListCache : BaseBasicArrayListCache, CacheInterface
    {
        public CommonStrings commonStrings;
        public int32 size;
        public int32 index;

        public void jfields_IndexedBasicArrayListCache()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.size = 0;
            this.index = 0;
        }
    

        public static IndexedBasicArrayListCache createCache(int32 size)
        {
        IndexedBasicArrayListCache indexedBasicArrayListCache = new IndexedBasicArrayListCache();
        indexedBasicArrayListCache.init(size);
        return indexedBasicArrayListCache;
        }
    

        public this()
        {
            this.jfields_IndexedBasicArrayListCache();
        }
    

        public virtual void init(int32 size)
        {
        if (this.size < size)
        {
            this.list.ensureCapacity(size);
            for (int32 index = size - 1; index >= this.size; index--)
            {
                this.addDefault();
            }
            this.size = size;
        }
        }
    

        public virtual Object getAt(int32 index)
        {
        return this.list.objectArray[index];
        }
    

        public virtual void addDefault()
        {
        }
    

        public virtual void addObject(Object anyType)
        {
        this.list.add(anyType);
        }
    

        public virtual void add(CacheableInterface cacheableInterface)
        {
        this.list.add(cacheableInterface);
        }
    

        public virtual void addArray(CacheableInterface[] cacheableInterfaces)
        {
        { JR.Throw(new JException("No Imple")); return; }
        }
    

        public virtual void clear()
        {
        this.index = 0;
        }
    }
}

