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

    public class GameFeatureChoiceGroups
    {
        public ABHashtable hashtable;
        public static GameFeatureChoiceGroups gameFeatureChoiceGroupsExclusive;
        public static GameFeatureChoiceGroups gameFeatureChoiceGroupsMultiple;

        static this()
        {
            GameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive = new GameFeatureChoiceGroups();
            GameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple = new GameFeatureChoiceGroups();
        }

        public void jfields_GameFeatureChoiceGroups()
        {
            this.hashtable = StdUtil.getInstance().createHashtable();
        }
    

        public this()
        {
            this.jfields_GameFeatureChoiceGroups();
        }
    

        public static GameFeatureChoiceGroups getExclusiveInstance()
        {
        return GameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive;
        }
    

        public static GameFeatureChoiceGroups getMultipleInstance()
        {
        return GameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple;
        }
    

        public virtual ABHashtable get()
        {
        return this.hashtable;
        }
    

        public virtual void add(String name, BasicArrayList list)
        {
        this.hashtable.put(name, list);
        }
    }
}

