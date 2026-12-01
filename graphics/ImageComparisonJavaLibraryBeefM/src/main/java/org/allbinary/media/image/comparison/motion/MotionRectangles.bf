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

    public class MotionRectangles
    {
        public String name;
        public BasicArrayList rectangleVector;
        public ImageComparisonResult imageComparisonResult;
        public int32 MAX_PIXEL_DISTANCE_THRESHOLD;

        public void jfields_MotionRectangles()
        {
            this.MAX_PIXEL_DISTANCE_THRESHOLD = 2;
        }
    

        public this(String name, ImageComparisonResult imageComparisonResult)
        {
            this.jfields_MotionRectangles();
        this.name = name;
        this.setImageComparisonResult(imageComparisonResult);
        this.setVector(new BasicArrayListD());
        }
    

        public virtual BasicArrayList getVector()
        {
        return this.rectangleVector;
        }
    

        public virtual void setVector(BasicArrayList rectangleVector)
        {
        this.rectangleVector = rectangleVector;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual ImageComparisonResult getImageComparisonResult()
        {
        return this.imageComparisonResult;
        }
    

        public virtual void setImageComparisonResult(ImageComparisonResult imageComparisonResult)
        {
        this.imageComparisonResult = imageComparisonResult;
        }
    }
}

