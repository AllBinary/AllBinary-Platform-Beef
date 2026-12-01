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

    public class MotionRectanglesResultsEvent : AllBinaryEventObject
    {
        public Object frame;
        public MotionRectangles motionRectangles;
    

        public this(Object anyType, Object frame, MotionRectangles motionRectangles) : base(anyType)
        {
        
        this.frame = frame;
        this.setMotionRectangles(motionRectangles);
        }
    

        public virtual MotionRectangles getMotionRectangles()
        {
        return this.motionRectangles;
        }
    

        public virtual void setMotionRectangles(MotionRectangles motionRectangles)
        {
        this.motionRectangles = motionRectangles;
        }
    

        public virtual Object getFrame()
        {
        return this.frame;
        }
    }
}

