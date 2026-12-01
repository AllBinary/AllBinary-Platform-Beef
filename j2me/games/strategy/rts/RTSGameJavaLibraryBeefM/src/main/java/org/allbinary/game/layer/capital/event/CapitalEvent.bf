// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot  
namespace AllBinary
{

    public class CapitalEvent : AllBinaryEventObject
    {
        public int32 value;
    

        public this(Object anyType) : base(anyType)
        {
        
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("CapitalEvent: Value: \n");
        stringBuffer.appendint(this.getValue());
        return JR.toString(stringBuffer);
        }
    

        public virtual int32 getValue()
        {
        return this.value;
        }
    

        public virtual void setValue(int32 value)
        {
        this.value = value;
        }
    }
}

