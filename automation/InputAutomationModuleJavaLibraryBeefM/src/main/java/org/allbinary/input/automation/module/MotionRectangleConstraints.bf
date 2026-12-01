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

    public class MotionRectangleConstraints : MotionRectangleConstraintsInterface
    {
        public Dimension minDimension;
        public Dimension maxDimension;
        public int32 maxMotionRectangles;
        public int32 minArea;
    

        public this()
        {
        }
    

        public virtual Dimension getMinDimension()
        {
        return this.minDimension;
        }
    

        public virtual Dimension getMaxDimension()
        {
        return this.maxDimension;
        }
    

        public virtual bool isTooSmall(Rectangle rectangle)
        {
        if ((rectangle.width < this.getMinDimension().width) || (rectangle.height < this.getMinDimension().height))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual bool isAreaTooSmall(Rectangle rectangle)
        {
        if ((rectangle.width * rectangle.height) < this.getMinArea())
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual bool isTooBig(Rectangle rectangle)
        {
        if ((rectangle.width > this.getMaxDimension().width) || (rectangle.height > this.getMaxDimension().height))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual bool isValid(Object frame, BufferedImage bufferedImage, Rectangle rectangle)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void setMinDimension(Dimension minDimension)
        {
        this.minDimension = minDimension;
        }
    

        public virtual void setMaxDimension(Dimension maxDimension)
        {
        this.maxDimension = maxDimension;
        }
    

        public virtual int32 getMaxMotionRectangles()
        {
        return this.maxMotionRectangles;
        }
    

        public virtual void setMaxMotionRectangles(int32 maxMotionRectangles)
        {
        this.maxMotionRectangles = maxMotionRectangles;
        }
    

        public virtual int32 getMinArea()
        {
        return this.minArea;
        }
    

        public virtual void setMinArea(int32 minArea)
        {
        this.minArea = minArea;
        }
    }
}

