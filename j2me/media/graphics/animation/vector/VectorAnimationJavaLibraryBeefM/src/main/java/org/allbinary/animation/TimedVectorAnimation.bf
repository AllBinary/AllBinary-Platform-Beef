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

    public class TimedVectorAnimation : VectorAnimation
    {
        public TimeDelayHelper timeElapsedHelper;

        public void jfields_TimedVectorAnimation()
        {
            this.timeElapsedHelper = new TimeDelayHelper(200);
        }
    

        public this(int32[][][] currentPoints, BasicColor basicColor, AnimationBehavior animationBehavior) : base(currentPoints, basicColor, animationBehavior)
        {
            this.jfields_TimedVectorAnimation();
        
        }
    

        public override void nextFrame()
        {
        if (this.timeElapsedHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime))
        {
            base.nextFrame();
        }
        }
    }
}

