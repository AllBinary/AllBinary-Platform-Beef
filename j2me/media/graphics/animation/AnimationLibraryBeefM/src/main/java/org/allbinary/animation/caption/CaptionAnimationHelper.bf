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

    public class CaptionAnimationHelper : CaptionAnimationHelperBase
    {
        public TimeDelayHelper timeHelper;
        public TextAnimation textAnimation;
        public Animation captionAnimation;
        public Animation animation;

        public void jfields_CaptionAnimationHelper()
        {
            this.timeHelper = new TimeDelayHelper(620);
            this.textAnimation = new TextAnimation(StringUtil.getInstance().EMPTY_STRING, AnimationBehavior.getInstance());
            this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0);
        }
    

        public this(Animation captionAnimation, int32 captionDx, int32 captionDy, int32 dx, int32 dy)
        {
            this.jfields_CaptionAnimationHelper();
        this.captionAnimation = new CaptionAnimation(captionAnimation, this.textAnimation, captionDx, captionDy, dx, dy);
        }
    

        public override bool isShowing()
        {
        if (JR.same(this.animation, this.captionAnimation))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public override void tick()
        {
        if (this.timeHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime))
        {
            this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0);
        }
        }
    

        public override void update(String message, BasicColor basicColor)
        {
        this.textAnimation.setBasicColorP(basicColor);
        this.textAnimation.setText(message);
        this.animation = this.captionAnimation;
        this.timeHelper.setStartTimeTNT();
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        this.animation.paintXY(graphics, x, y);
        }
    }
}

