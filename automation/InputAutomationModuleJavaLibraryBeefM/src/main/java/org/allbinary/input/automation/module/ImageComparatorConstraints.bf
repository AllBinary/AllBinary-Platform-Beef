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

    public class ImageComparatorConstraints : ImageComparatorConstraintsInterface
    {
        public LogUtil logUtil;
        public BasicArrayList avoidVector;
        public int32 maxNonMatchingPixelDeltas;
        public int32 doImageComparisonEveryNthFrame;

        public void jfields_ImageComparatorConstraints()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(int32 doImageComparisonEveryNthFrame)
        {
            this.jfields_ImageComparatorConstraints();
        this.doImageComparisonEveryNthFrame = doImageComparisonEveryNthFrame;
        this.setAvoidVector(new BasicArrayListD());
        }
    

        public virtual BasicArrayList getAvoidVector()
        {
        return this.avoidVector;
        }
    

        public virtual bool isColorAllowed(int32 frame, GPoint point, Color color)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool isCollisionWithAvoidRectangles(Rectangle rectangle)
        {
        bool isCollsionWithAvoidRectangles = false;
        BasicArrayList avoidVector = this.getAvoidVector();
        int32 size = avoidVector.size();
        for (int32 index = 0; index < size; index++)
        {
            Rectangle avoidRectangle = ((Rectangle)(Object)(avoidVector.get(index)));
            if (RectangleCollisionUtil.isCollision(avoidRectangle, rectangle))
            {
                isCollsionWithAvoidRectangles = true;
            }
        }
        return isCollsionWithAvoidRectangles;
        }
    

        public virtual bool isCollisionWithAvoidRectangles(GPoint point)
        {
        bool isCollsionWithAvoidRectangles = false;
        BasicArrayList avoidVector = this.getAvoidVector();
        int32 size = avoidVector.size();
        for (int32 index = 0; index < size; index++)
        {
            Rectangle avoidRectangle = ((Rectangle)(Object)(avoidVector.get(index)));
            if (RectangleCollisionUtil.isCollision(avoidRectangle, point))
            {
                isCollsionWithAvoidRectangles = true;
                break;
            }
        }
        return isCollsionWithAvoidRectangles;
        }
    

        public virtual void setAvoidVector(BasicArrayList avoidVector)
        {
        this.avoidVector = avoidVector;
        }
    

        public virtual int32 getMaxNonMatchingPixelDeltas()
        {
        return this.maxNonMatchingPixelDeltas;
        }
    

        public virtual void setMaxNonMatchingPixelDeltas(int32 maxNonMatchingPixelDeltas)
        {
        this.maxNonMatchingPixelDeltas = maxNonMatchingPixelDeltas;
        }
    

        public virtual bool isFrameAllowed(int32 frame)
        {
        int32 remainder = ((frame + 1) % this.doImageComparisonEveryNthFrame);
        this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(" Frame: ", JR.str(frame)), " remainder: "), JR.str(remainder)), " this.doImageComparisonEveryNthFrame: "), JR.str(this.doImageComparisonEveryNthFrame)), this, "isCollisionWithAvoidRectangles");
        if (remainder == 0)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual bool isImageValid(BufferedImage bufferedImage)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void log()
        {
        BasicArrayList avoidVector = this.getAvoidVector();
        int32 size = avoidVector.size();
        for (int32 index = 0; index < size; index++)
        {
            Rectangle avoidRectangle = ((Rectangle)(Object)(avoidVector.get(index)));
            this.logUtil.putF(JR.cat("Avoid Rectangle: ", JR.str(avoidRectangle)), this, "log");
        }
        }
    }
}

