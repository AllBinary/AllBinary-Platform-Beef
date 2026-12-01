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

    public class ImageAnimation : IndexedAnimation
    {
        public Image image;
        public int32 anchor;

        public void jfields_ImageAnimation()
        {
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public this(Image image, AnimationBehavior animationBehavior) : base(animationBehavior)
        {
            this.jfields_ImageAnimation();
        
        this.image = image;
        }
    

        public override int32 getAnimationSize()
        {
        return this.getSize();
        }
    

        public override void nextFrame()
        {
        }
    

        public override void previousFrame()
        {
        }
    

        public override void setFrame(int32 index)
        {
        }
    

        public override int32 getFrame()
        {
        return 0;
        }
    

        public override int32 getSize()
        {
        return 1;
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
        graphics.drawImage(this.image, x, y, this.anchor);
        }
    

        public virtual Image getImage()
        {
        return this.image;
        }
    

        public virtual void close()
        {
        DisposalUtil.getInstance().disposeImage(this.image);
        }
    

        public virtual void finalize()
        {
        DisposalUtil.getInstance().disposeImage(this.image);
        }
    }
}

