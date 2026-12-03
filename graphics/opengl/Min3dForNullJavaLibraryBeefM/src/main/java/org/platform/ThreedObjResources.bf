// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class ThreedObjResources
    {
        public ABHashtable hashtable;
        public static ThreedObjResources instance;

        static this()
        {
            ThreedObjResources.instance = new ThreedObjResources();
        }

        public this()
        {
            this.jfields_ThreedObjResources();
        }

        public void jfields_ThreedObjResources()
        {
            this.hashtable = StdUtil.getInstance().createHashtable();
        }
    

        public static ThreedObjResources getInstance()
        {
        return ThreedObjResources.instance;
        }
    

        public virtual String get(String resourceName)
        {
        String resourceName2 = ((String)(Object)(this.hashtable.get(resourceName)));
        if (resourceName2 != null)
        {
            return resourceName2;
        }
        return resourceName;
        }
    }
}

