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

    public class TopToBottomImageAnimation : ImageSegmentAnimation
    {
        public int32 currentHeight;
        public int32 anchor;

        public void jfields_TopToBottomImageAnimation()
        {
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public this(Image image, int32[] sequenceArray, AnimationBehavior animationBehavior) : base(image, sequenceArray, animationBehavior)
        {
            this.jfields_TopToBottomImageAnimation();
        
        this.currentHeight = 0;
        if (this.getSequence()[0] == (-1))
        {
            this.setFrame(this.getSize() - 1);
        }
        }
    

        public override void nextFrame()
        {
        if (this.getSequence()[0] == (-1))
        {
            base.previousFrame();
        }
        else
        {
            base.nextFrame();
        }
        this.update();
        }
    

        public override void previousFrame()
        {
        if (this.getSequence()[0] == (-1))
        {
            base.nextFrame();
        }
        else
        {
            base.previousFrame();
        }
        this.update();
        }
    

        public override void setFrame(int32 index)
        {
        base.setFrame(index);
        this.update();
        }
    

        public void update()
        {
        this.currentHeight = (this.getDrawHeight() * this.getFrame()) / this.getSize();
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        graphics.drawRegion(this.getImage(), this.getStartX(), this.getStartY(), this.getDrawWidth(), this.currentHeight, Sprite.TRANS_NONE, x, y, this.anchor);
        }
    }
}

