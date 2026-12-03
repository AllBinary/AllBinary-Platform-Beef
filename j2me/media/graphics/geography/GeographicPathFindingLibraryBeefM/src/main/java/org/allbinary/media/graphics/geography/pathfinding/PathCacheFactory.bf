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

    public class PathCacheFactory
    {
        public BasicArrayListUtil basicArrayListUtil;
        public ABHashtable hashtable;
        public static PathCacheFactory pathFactory;

        static this()
        {
            PathCacheFactory.pathFactory = new PathCacheFactory();
        }

        public void jfields_PathCacheFactory()
        {
            this.basicArrayListUtil = BasicArrayListUtil.getInstance();
            this.hashtable = StdUtil.getInstance().createHashtable();
        }
    

        public this()
        {
            this.jfields_PathCacheFactory();
        }
    

        public static PathCacheFactory getInstance()
        {
        return PathCacheFactory.pathFactory;
        }
    

        public virtual int32 getSize()
        {
        return this.hashtable.size();
        }
    

        public virtual void add(Object pathId, BasicArrayList list)
        {
        this.hashtable.put(pathId, list);
        }
    

        public virtual void remove(Object pathId)
        {
        this.hashtable.remove(pathId);
        }
    

        public virtual void removeAll()
        {
        this.hashtable.clear();
        if (this.hashtable.size() > 0)
        {
            { JR.Throw(new JException("Did not clear")); return; }
        }
        }
    

        public virtual BasicArrayList getOrCreate(Object pathIdInteger)
        {
        Object listCanBeNull = this.hashtable.get(pathIdInteger);
        if (listCanBeNull == null)
        {
            listCanBeNull = this.basicArrayListUtil.getImmutableInstance();
        }
        return ((BasicArrayList)(Object)(listCanBeNull));
        }
    }
}

