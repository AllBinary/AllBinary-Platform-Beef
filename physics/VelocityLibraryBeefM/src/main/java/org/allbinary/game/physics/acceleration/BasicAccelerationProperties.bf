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

    public class BasicAccelerationProperties
    {
        public int32 forward;
        public int32 reverse;
    

        public this(int32 forward, int32 reverse)
        {
        this.setForward(forward);
        this.setReverse(reverse);
        }
    

        public virtual void setReverse(int32 reverse)
        {
        this.reverse = reverse;
        }
    

        public virtual int32 getReverse()
        {
        return this.reverse;
        }
    

        public virtual void setForward(int32 forward)
        {
        this.forward = forward;
        }
    

        public virtual int32 getForward()
        {
        return this.forward;
        }
    }
}

