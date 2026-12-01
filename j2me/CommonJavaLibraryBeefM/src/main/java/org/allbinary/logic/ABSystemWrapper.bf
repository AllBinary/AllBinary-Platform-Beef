// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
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

    public class ABSystemWrapper
    {
        public static ABSystemWrapper instance;

        static this()
        {
            ABSystemWrapper.instance = new ABSystemWrapper();
        }

        public this()
        {
        }
    

        public static ABSystemWrapper getInstance()
        {
        return ABSystemWrapper.instance;
        }
    

        public virtual void arraycopy(Object src, int32 srcPos, Object dest, int32 destPos, int32 length)
        {
        JSystem.arraycopy(src, srcPos, dest, destPos, length);
        }
    

        public virtual int64 currentTimeMillis()
        {
        return JSystem.currentTimeMillis();
        }
    }
}

