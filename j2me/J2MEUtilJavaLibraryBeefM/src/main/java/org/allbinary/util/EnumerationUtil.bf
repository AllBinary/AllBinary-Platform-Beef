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

    public class EnumerationUtil
    {
        public static EnumerationUtil instance;

        static this()
        {
            EnumerationUtil.instance = new EnumerationUtil();
        }

        public this()
        {
        }
    

        public static EnumerationUtil getInstance()
        {
        return EnumerationUtil.instance;
        }
    

        public virtual bool hasMoreElements(Enumeration enumeration)
        {
        return enumeration.hasMoreElements();
        }
    

        public virtual Object nextElement(Enumeration enumeration)
        {
        return enumeration.nextElement();
        }
    

        public virtual Object[] getAsArray(Enumeration enumeration)
        {
        BasicArrayList basicArrayList = new BasicArrayListD();
        while (this.hasMoreElements(enumeration))
        {
            basicArrayList.add(this.nextElement(enumeration));
        }
        return basicArrayList.toArray();
        }
    }
}

