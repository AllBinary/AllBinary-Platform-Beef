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

    public class MotionRectanglesResultsFrameCacheable : CacheableInterface
    {
        public MotionRectangles motionRectangles;
        public Object frame;
    

        public this(MotionRectangles motionRectangles, Object frame)
        {
        this.frame = frame;
        this.setMotionRectangles(motionRectangles);
        }
    

        public virtual Object getKey()
        {
        return this.frame;
        }
    

        public virtual MotionRectangles getMotionRectangles()
        {
        return this.motionRectangles;
        }
    

        public virtual void setMotionRectangles(MotionRectangles motionRectangles)
        {
        this.motionRectangles = motionRectangles;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(JR.getClass(this));
        stringBuffer.append_(" Frame: ");
        stringBuffer.append_(JR.toString(this.getKey()));
        return JR.toString(stringBuffer);
        }
    }
}

