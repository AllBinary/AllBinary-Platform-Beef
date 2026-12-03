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

    public class ConsolidateMotionRectangles : MotionRectangles
    {
        public LogUtil logUtil;
        public const String NAME = "consolidatedMotionRectangles_";

        public void jfields_ConsolidateMotionRectangles()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(MotionRectangles motionRectangles) : base(ConsolidateMotionRectangles.NAME, motionRectangles.getImageComparisonResult())
        {
            this.jfields_ConsolidateMotionRectangles();
        
        BasicArrayList vector = motionRectangles.getVector();
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            MotionRectangle motionRectangle = ((MotionRectangle)(Object)(vector.get(index)));
            vector.add(motionRectangle.clone());
        }
        this.consolidateMotionRectangles();
        }
    

        public void consolidateMotionRectangles()
        {
        BasicArrayList vector = this.getVector();
        this.logUtil.putF(JR.cat("Start - Size Before: ", JR.str(vector.size())), this, "consolidateMotionRectangleConstraints");
        BasicArrayList removeVector = new BasicArrayListD();
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            MotionRectangle motionRectangle = ((MotionRectangle)(Object)(vector.get(index)));
            for (int32 i = index + 1; i < vector.size(); i++)
            {
                MotionRectangle motionRectangle2 = ((MotionRectangle)(Object)(vector.get(i)));
                Rectangle rectangle = motionRectangle.getRectangle();
                Rectangle rectangle2 = motionRectangle2.getRectangle();
                int32 x2 = rectangle.x + rectangle.width;
                int32 y2 = rectangle.y + rectangle.height;
                int32 rightX = rectangle2.x + rectangle2.width;
                int32 bottomY = rectangle2.y + rectangle2.height;
                if ((((rectangle.x <= rectangle2.x) && (rectangle.y <= rectangle2.y)) && (x2 >= rightX)) && (y2 >= bottomY))
                {
                    removeVector.add(motionRectangle2);
                }
            }
        }
        this.remove(removeVector);
        }
    

        public void remove(BasicArrayList removeVector)
        {
        BasicArrayList vector = this.getVector();
        int32 size = removeVector.size();
        for (int32 index = 0; index < size; index++)
        {
            vector.remove(removeVector.get(index));
        }
        }
    }
}

