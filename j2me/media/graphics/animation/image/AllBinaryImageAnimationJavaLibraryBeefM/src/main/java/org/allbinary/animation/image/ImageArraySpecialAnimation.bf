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

    public class ImageArraySpecialAnimation : ImageArrayAnimation, SpecialAnimationInterface
    {
        public TimeDelayHelper timeDelayHelper;
        public int32 loopCount;
        public int32 loopCountTotal;

        public void jfields_ImageArraySpecialAnimation()
        {
            this.timeDelayHelper = new TimeDelayHelper(270);
            this.loopCount = 0;
            this.loopCountTotal = 1;
        }
    

        public this(Image[] imageArray, AnimationBehavior animationBehavior) : base(imageArray, animationBehavior)
        {
            this.jfields_ImageArraySpecialAnimation();
        
        this.reset();
        }
    

        public virtual int32 getLoopCount()
        {
        return this.loopCount;
        }
    

        public virtual void setLastFrame()
        {
        this.circularIndexUtil.setIndex(this.circularIndexUtil.getSize() - 1);
        }
    

        public override void reset()
        {
        this.setFrame(this.getSize() - 1);
        this.loopCount = 0;
        }
    

        public override void nextFrame()
        {
        if (this.getFrame() > 0)
        {
            if (this.timeDelayHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime))
            {
                this.previousFrame();
                if (this.getFrame() == 0)
                {
                    this.loopCount++;
                }
            }
        }
        }
    

        public virtual bool isComplete()
        {
        if ((this.loopCount < this.loopCountTotal) || (this.getFrame() != 0))
        {
            return false;
        }
        else
        {
            return true;
        }
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
            var x = x;
            var y = y;
        x = DisplayInfoSingleton.getInstance().getLastHalfWidth() - (this.getImage(this.circularIndexUtil.getIndex()).getWidth() >> 1);
        y = 5;
        base.paintXY(graphics, x, y);
        }
    }
}

