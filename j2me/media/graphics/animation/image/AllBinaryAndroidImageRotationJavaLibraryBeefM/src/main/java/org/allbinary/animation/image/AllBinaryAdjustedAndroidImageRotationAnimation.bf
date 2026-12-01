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

    public class AllBinaryAdjustedAndroidImageRotationAnimation : AllBinaryFlickerAndroidImageRotationAnimation
    {
        public int32 dx;
        public int32 dy;
    

        public this(Image originalImage, Image image, AngleInfo angleInfo, int16 totalAngle, int32 dx, int32 dy, AnimationBehavior animationBehavior) : base(originalImage, image, angleInfo, totalAngle, animationBehavior)
        {
        
        this.init(dx, dy);
        }
    

        public virtual void init(int32 dx, int32 dy)
        {
        this.dx = dx;
        this.dy = dy;
        }
    

        public override void setDx(int32 dx)
        {
        this.dx = dx;
        }
    

        public override int32 getDx()
        {
        return this.dx;
        }
    

        public override void setDy(int32 dy)
        {
        this.dy = dy;
        }
    

        public override int32 getDy()
        {
        return this.dy;
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        base.paintXY(graphics, x + this.dx, y + this.dy);
        }
    }
}

