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

    public class ImageArrayRotationAnimation : ImageArrayBaseRotationAnimation
    {
        public int32 expectedTotalFrames;
    

        public static ImageArrayRotationAnimation createAnimation(Object anyType, AnimationBehavior animationBehavior)
        {
        ImageArrayRotationAnimationInfo imageRotationAnimationInfo = ((ImageArrayRotationAnimationInfo)(Object)(anyType));
        return new ImageArrayRotationAnimation(imageRotationAnimationInfo.getImageArray(), imageRotationAnimationInfo.getAngleInfoP(), imageRotationAnimationInfo.getTotalAngle(), animationBehavior);
        }
    

        public this(Image[] imageArray, AngleInfo angleInfo, int32 totalAngle, AnimationBehavior animationBehavior) : base(imageArray, angleInfo, animationBehavior)
        {
        
        this.initImageArray(imageArray, angleInfo, totalAngle);
        }
    

        public void initImageArray(Image[] imageArray, AngleInfo angleInfo, int32 totalAngle)
        {
        this.expectedTotalFrames = totalAngle / this.angleInfo.getAngleIncrementInfo().getAngleIncrement();
        this.angleInfo.adjustAngle(0);
        if (this.expectedTotalFrames != this.getSize())
        {
            { JR.Throw(new JException("Wrong Number of Frames")); return; }
        }
        }
    

        public override void setImageArray(Image[] imageArray)
        {
        base.setImageArray(imageArray);
        this.angleInfo.adjustAngle(0);
        }
    }
}

