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

    public class MotionRectangle : Cloneable
    {
        public Rectangle rectangle;
        public BasicArrayList pixelDeltaVector;
    

        public this(Rectangle rectangle)
        {
        this.setRectangle(rectangle);
        this.setPixelDeltaVector(new BasicArrayListD());
        }
    

        public virtual Rectangle getRectangle()
        {
        return this.rectangle;
        }
    

        public virtual void setRectangle(Rectangle rectangle)
        {
        this.rectangle = rectangle;
        }
    

        public virtual BasicArrayList getPixelDeltaVector()
        {
        return this.pixelDeltaVector;
        }
    

        public virtual void setPixelDeltaVector(BasicArrayList pixelDeltaVector)
        {
        this.pixelDeltaVector = pixelDeltaVector;
        }
    

        public virtual Object clone()
        {
        MotionRectangle motionRectangle = new MotionRectangle(((Rectangle)(Object)(this.getRectangle().clone())));
        motionRectangle.setPixelDeltaVector(((BasicArrayList)(Object)(this.getPixelDeltaVector().clone())));
        return motionRectangle;
        }
    }
}

