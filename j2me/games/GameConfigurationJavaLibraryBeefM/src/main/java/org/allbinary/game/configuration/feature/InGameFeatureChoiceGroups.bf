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

    public class InGameFeatureChoiceGroups
    {
        public ABHashtable hashtable;
        public static InGameFeatureChoiceGroups gameFeatureChoiceGroupsExclusive;
        public static InGameFeatureChoiceGroups gameFeatureChoiceGroupsMultiple;

        static this()
        {
            InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive = new InGameFeatureChoiceGroups();
            InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple = new InGameFeatureChoiceGroups();
        }

        public void jfields_InGameFeatureChoiceGroups()
        {
            this.hashtable = StdUtil.getInstance().createHashtable();
        }
    

        public this()
        {
            this.jfields_InGameFeatureChoiceGroups();
        }
    

        public static InGameFeatureChoiceGroups getExclusiveInstance()
        {
        return InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive;
        }
    

        public static InGameFeatureChoiceGroups getMultipleInstance()
        {
        return InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple;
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

