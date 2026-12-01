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

    public class CaptionIndexedAnimation : IndexedAnimation
    {
        public Animation animationInterface;
        public IndexedAnimation movieIndexedAnimationInterface;
        public int32 captionDx;
        public int32 captionDy;
        public int32 dx;
        public int32 dy;
        public int32 time;
        public AllBinaryEventObject END_EVENT;
        public TimeDelayHelper timeDelayHelper;
        public Player player;
    

        public this(Animation animationInterface, IndexedAnimation movieIndexedAnimationInterface, Player player, int32 captionDx, int32 captionDy, int32 dx, int32 dy, int32 time, AnimationBehavior animationBehavior) : base(animationBehavior)
        {
        
        this.animationInterface = animationInterface;
        this.movieIndexedAnimationInterface = movieIndexedAnimationInterface;
        this.captionDx = captionDx;
        this.captionDy = captionDy;
        this.dx = dx;
        this.dy = dy;
        this.time = time;
        this.END_EVENT = new AllBinaryEventObject(this);
        int32 timePerFrame = this.time / this.getSize();
        this.timeDelayHelper = new TimeDelayHelper(timePerFrame);
        this.player = player;
        this.player.start();
        }
    

        public override void nextFrame()
        {
        if (this.timeDelayHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime))
        {
            this.movieIndexedAnimationInterface.nextFrame();
        }
        if (this.isLastFrame())
        {
            AnimationEventHandler.getInstance().fireEvent(this.END_EVENT);
        }
        }
    

        public override bool isLastFrame()
        {
        if (this.movieIndexedAnimationInterface.getFrame() == (this.getSize() - 1))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public override void previousFrame()
        {
        this.movieIndexedAnimationInterface.previousFrame();
        }
    

        public override void setFrame(int32 index)
        {
        this.movieIndexedAnimationInterface.setFrame(index);
        }
    

        public override int32 getFrame()
        {
        return this.movieIndexedAnimationInterface.getFrame();
        }
    

        public override int32 getSize()
        {
        return this.movieIndexedAnimationInterface.getSize();
        }
    

        public override void setSequence(int32[] sequence)
        {
        }
    

        public override int32[] getSequence()
        {
        return PrimitiveIntUtil.getArrayInstance();
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        this.animationInterface.paintXY(graphics, x + this.captionDx, y + this.captionDy);
        this.movieIndexedAnimationInterface.paintXY(graphics, (x + this.captionDx) + this.dx, (y + this.captionDy) + this.dy);
        }
    

        public override void paintThreedXYZ(Graphics graphics, int32 x, int32 y, int32 z)
        {
        this.animationInterface.paintThreedXYZ(graphics, x + this.captionDx, y + this.captionDy, z);
        this.movieIndexedAnimationInterface.paintThreedXYZ(graphics, (x + this.captionDx) + this.dx, (y + this.captionDy) + this.dy, z);
        }
    }
}

