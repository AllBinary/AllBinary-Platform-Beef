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

    public class LevelLayersFinder
    {
        public EnumerationUtil enumerationUtil;
        public static LevelLayersFinder instance;

        static this()
        {
            LevelLayersFinder.instance = new LevelLayersFinder();
        }

        public this()
        {
            this.jfields_LevelLayersFinder();
        }

        public void jfields_LevelLayersFinder()
        {
            this.enumerationUtil = EnumerationUtil.getInstance();
        }
    

        public static LevelLayersFinder getInstance()
        {
        return LevelLayersFinder.instance;
        }
    

        public virtual BasicArrayList get(ABHashtable hashtable)
        {
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        BasicArrayList list = new BasicArrayListD();
        Enumeration enumeration = hashtable.keys();
        ABHashtable layerHashtableCanBeNull = null;
        Object integerCanBeNull = null;
        Object cachedIntegerCanBeNull = null;
        while (this.enumerationUtil.hasMoreElements(enumeration))
        {
            layerHashtableCanBeNull = ((ABHashtable)(Object)(hashtable.get(((Object)(this.enumerationUtil.nextElement(enumeration))))));
            integerCanBeNull = ((Object)(layerHashtableCanBeNull.get(((Object)(Layer.ID)))));
            cachedIntegerCanBeNull = smallIntegerSingletonFactory.getAt(JR.intValue(integerCanBeNull));
            if (!(list.contains(cachedIntegerCanBeNull)))
            {
                list.add(cachedIntegerCanBeNull);
            }
        }
        return list;
        }
    }
}

