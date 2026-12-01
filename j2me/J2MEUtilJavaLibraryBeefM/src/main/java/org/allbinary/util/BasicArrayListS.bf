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

    public class BasicArrayListS : BasicArrayList
    {
    

        public this(int32 size) : base(NullUtil.getInstance().NULL_OBJECT_ARRAY)
        {
        
        if (size < 0)
        {
            { JR.Throw(new JIllegalArgumentException(JR.toString(new StringMaker().append_("Init Size Exception: ").appendint(size)))); return; }
        }
        this.objectArray = new Object[size];
        }
    }
}

