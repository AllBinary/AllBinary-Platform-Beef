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

    public class ConstrainedMotionRectangles : MotionRectangles
    {
        public LogUtil logUtil;
        public MotionRectangleConstraintsInterface motionRectangleConstraintsInterface;
        public const String NAME = "constrainedMotionRectangles_";

        public void jfields_ConstrainedMotionRectangles()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(MotionRectangleConstraintsInterface motionRectangleConstraintsInterface, MotionRectangles motionRectangles) : base(ConstrainedMotionRectangles.NAME, motionRectangles.getImageComparisonResult())
        {
            this.jfields_ConstrainedMotionRectangles();
        
        this.setMotionRectangleConstraintsInterface(motionRectangleConstraintsInterface);
        }
    

        public virtual void applyMotionRectangleConstraints(MotionRectangles motionRectangles)
        {
        this.logUtil.putF(JR.cat("Start - Size Before: ", JR.str(motionRectangles.getVector().size())), this, "applyMotionRectangleConstraints");
        BufferedImage[] bufferedImageArray = motionRectangles.getImageComparisonResult().getBufferedImages();
        BufferedImage bufferedImage = bufferedImageArray[1];
        BasicArrayList vector = new BasicArrayListD();
        BasicArrayList vector2 = motionRectangles.getVector();
        int32 size = vector2.size();
        for (int32 index = 0; index < size; index++)
        {
            MotionRectangle motionRectangle = ((MotionRectangle)(Object)(vector2.get(index)));
            Rectangle rectangle = motionRectangle.getRectangle();
            bool isTooSmall = this.getMotionRectangleConstraintsInterface().isTooSmall(rectangle);
            if (isTooSmall)
            {
                continue;
            }
            bool isAreaTooSmall = this.getMotionRectangleConstraintsInterface().isAreaTooSmall(rectangle);
            if (isAreaTooSmall)
            {
                continue;
            }
            bool isTooBig = this.getMotionRectangleConstraintsInterface().isTooBig(rectangle);
            if (isTooBig)
            {
                continue;
            }
            bool isValid = this.getMotionRectangleConstraintsInterface().isValid(this.getImageComparisonResult().getFrameTwo(), bufferedImage, motionRectangle.getRectangle());
            if (!(isValid))
            {
                continue;
            }
            if ((((!(isTooSmall)) && (!(isAreaTooSmall))) && (!(isTooBig))) && isValid)
            {
                vector.add(motionRectangle);
            }
        }
        this.setVector(vector);
        }
    

        public virtual MotionRectangleConstraintsInterface getMotionRectangleConstraintsInterface()
        {
        return this.motionRectangleConstraintsInterface;
        }
    

        public virtual void setMotionRectangleConstraintsInterface(MotionRectangleConstraintsInterface motionRectangleConstraintsInterface)
        {
        this.motionRectangleConstraintsInterface = motionRectangleConstraintsInterface;
        }
    }
}

