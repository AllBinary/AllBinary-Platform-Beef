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

    public class IntegerDimension
    {
        public int32 width;
        public int32 height;
    

        public this(int32 width, int32 height)
        {
        this.setWidth(width);
        this.setHeight(height);
        }
    

        public virtual int32 getWidth()
        {
        return this.width;
        }
    

        public virtual void setWidth(int32 width)
        {
        this.width = width;
        }
    

        public virtual int32 getHeight()
        {
        return this.height;
        }
    

        public virtual void setHeight(int32 height)
        {
        this.height = height;
        }
    }
}

