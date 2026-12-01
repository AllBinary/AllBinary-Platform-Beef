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

    public class J2SEUtil
    {
        public static J2SEUtil instance;

        static this()
        {
            J2SEUtil.instance = new J2SEUtil();
        }

        public this()
        {
        }
    

        public static J2SEUtil getInstance()
        {
        return J2SEUtil.instance;
        }
    

        public virtual Object[] getHashMapAsArray(HashMap hashMap)
        {
        Object[] objectArray = hashMap.keySet().toArray();
        return objectArray;
        }
    

        public virtual Object[] getMapAsArray(Map map)
        {
        Object[] objectArray = map.keySet().toArray();
        return objectArray;
        }
    

        public virtual Object[] getSetAsArray(Set set)
        {
        Object[] objectArray = set.toArray();
        return objectArray;
        }
    }
}

