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

    public class BottomToTopImageAnimation : ImageSegmentAnimation
    {
        public int32 startHeight;
        public int32 currentHeight;
        public int32 anchor;

        public void jfields_BottomToTopImageAnimation()
        {
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public this(Image image, AnimationBehavior animationBehavior) : base(image, PrimitiveIntUtil.getArrayInstance(), animationBehavior)
        {
            this.jfields_BottomToTopImageAnimation();
        
        this.setFrame(this.getSize() - 1);
        }
    

        public override void nextFrame()
        {
        base.previousFrame();
        this.update();
        }
    

        public override void previousFrame()
        {
        base.nextFrame();
        this.update();
        }
    

        public override void setFrame(int32 index)
        {
        base.setFrame(index);
        this.update();
        }
    

        public void update()
        {
        this.startHeight = (this.getDrawHeight() * this.getFrame()) / this.getSize();
        this.currentHeight = this.getDrawHeight() - this.startHeight;
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        graphics.drawRegion(this.getImage(), this.getStartX(), this.startHeight, this.getDrawWidth(), this.currentHeight, Sprite.TRANS_NONE, x, y + this.startHeight, this.anchor);
        }
    }
}

