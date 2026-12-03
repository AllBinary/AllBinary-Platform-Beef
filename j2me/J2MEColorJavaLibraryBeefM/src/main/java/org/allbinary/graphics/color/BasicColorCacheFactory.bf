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

    public class BasicColorCacheFactory
    {
        public ABHashtable hashtable;
        public static BasicColorCacheFactory instance;

        static this()
        {
            BasicColorCacheFactory.instance = new BasicColorCacheFactory();
        }

        public void jfields_BasicColorCacheFactory()
        {
            this.hashtable = StdUtil.getInstance().createHashtable();
        }
    

        public static BasicColorCacheFactory getInstance()
        {
        return BasicColorCacheFactory.instance;
        }
    

        public this()
        {
            this.jfields_BasicColorCacheFactory();
        }
    

        public virtual void add(BasicColor basicDefaultColor)
        {
        this.hashtable.put(JR.boxInteger(basicDefaultColor.intValue()), basicDefaultColor);
        }
    

        public virtual BasicColor getAndOrCreate(Object integer)
        {
        BasicColor basicColor = ((BasicColor)(Object)(this.hashtable.get(integer)));
        if (basicColor == null)
        {
            basicColor = BasicColorFactory.getInstance().createInstance(JR.intValue(integer));
            this.hashtable.put(integer, basicColor);
        }
        return basicColor;
        }
    }
}

