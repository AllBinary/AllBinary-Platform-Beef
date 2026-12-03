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

    public class ResourceRelativeRelationshipFactory : ResourceRelativeRelationshipFactoryInterface
    {
        public BasicArrayListUtil basicArrayListUtil;
        public ABHashtable hashtable;
        public bool initialized;

        public this()
        {
            this.jfields_ResourceRelativeRelationshipFactory();
        }

        public void jfields_ResourceRelativeRelationshipFactory()
        {
            this.basicArrayListUtil = BasicArrayListUtil.getInstance();
            this.hashtable = StdUtil.getInstance().createHashtable();
        }
    

        public virtual void init(int32 level)
        {
        this.setInitialized(true);
        }
    

        public virtual BasicArrayList getResourceRelativeRelationshipList(String resource)
        {
        Object listCanBeNull = this.hashtable.get(resource);
        if (listCanBeNull == null)
        {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        return ((BasicArrayList)(Object)(listCanBeNull));
        }
    

        public virtual void addResourceRelativeRelationship(String resource, RelativeRelationship hardPoint)
        {
        BasicArrayList list = this.getResourceRelativeRelationshipList(resource);
        if (JR.same(list, this.basicArrayListUtil.getImmutableInstance()))
        {
            list = new BasicArrayListD();
        }
        list.add(hardPoint);
        this.hashtable.put(resource, list);
        }
    

        public virtual bool isLoadingLevel(int32 level)
        {
        return false;
        }
    

        public virtual bool isFeature()
        {
        return false;
        }
    

        public virtual void setInitialized(bool initialized)
        {
        this.initialized = initialized;
        }
    

        public virtual bool isInitialized()
        {
        return this.initialized;
        }
    }
}

