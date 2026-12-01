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

    public class NullServiceReference
    {

        public this()
        {
        }
    

        public virtual Object getProperty(String key)
        {
        return NullUtil.getInstance().NULL_OBJECT;
        }
    

        public virtual String[] getPropertyKeys()
        {
        return StringUtil.getInstance().getArrayInstance();
        }
    

        public virtual int32 compareTo(Object o)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

