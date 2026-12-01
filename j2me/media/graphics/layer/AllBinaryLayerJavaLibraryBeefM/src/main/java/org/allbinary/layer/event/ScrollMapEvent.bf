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

    public class ScrollMapEvent : AllBinaryEventObject
    {
        public int32 dx;
        public int32 dy;
    

        public this(Object anyType) : base(anyType)
        {
        
        }
    

        public virtual void setDx(int32 dx)
        {
        this.dx = dx;
        }
    

        public virtual int32 getDx()
        {
        return this.dx;
        }
    

        public virtual void setDy(int32 dy)
        {
        this.dy = dy;
        }
    

        public virtual int32 getDy()
        {
        return this.dy;
        }
    

        public virtual void setDxDy(int32 dx, int32 dy)
        {
        this.dx = dx;
        this.dy = dy;
        }
    }
}

