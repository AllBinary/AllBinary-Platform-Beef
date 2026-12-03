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

    public class Feature
    {
        public String name;
        public static ABHashtable hashtable;

        static this()
        {
            Feature.hashtable = StdUtil.getInstance().createHashtable();
        }
    

        public this(String name)
        {
        this.name = name;
        Feature.add(name, this);
        ChangedGameFeatureListener.getInstance().add(this);
        }
    

        public static Feature getInstance(String name)
        {
        return ((Feature)(Object)(Feature.hashtable.get(name)));
        }
    

        public static void add(String name, Feature gameFeature)
        {
        Feature.hashtable.put(name, gameFeature);
        }
    

        public override String toString()
        {
        return this.getName();
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    }
}

