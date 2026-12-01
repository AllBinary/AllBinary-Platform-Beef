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

    public class AllBinaryEventObject
    {
        public Object source;
        public static AllBinaryEventObject NULL_EVENT;

        static this()
        {
            AllBinaryEventObject.NULL_EVENT = new AllBinaryEventObject(NullUtil.getInstance().NULL_OBJECT);
        }
    

        public this(Object anyType)
        {
        this.source = anyType;
        }
    

        public virtual Object getSource()
        {
        return this.source;
        }
    

        public virtual void setSource(Object source)
        {
        this.source = source;
        }
    }
}

