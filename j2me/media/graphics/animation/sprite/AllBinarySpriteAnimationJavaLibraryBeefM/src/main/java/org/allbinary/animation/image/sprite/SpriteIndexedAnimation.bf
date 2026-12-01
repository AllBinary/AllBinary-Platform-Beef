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

    public class SpriteIndexedAnimation : IndexedAnimation, ColorCompositeInterface
    {
        public Sprite sprite;
        public Image image;
        public BasicColor[] basicColorArray;
    

        public this(Sprite sprite, Image image, BasicColor[] basicColorArray, AnimationBehavior animationBehavior) : base(animationBehavior)
        {
        
        this.sprite = sprite;
        this.image = image;
        this.basicColorArray = basicColorArray;
        if ((((int32)this.basicColorArray.Count) != 0) && (this.getSize() != ((int32)this.basicColorArray.Count)))
        {
            { JR.Throw(new JException(JR.toString(new StringMaker().append_(CommonLabels.getInstance().TOTAL_LABEL).appendint(this.getSize()).append_("!=").appendint(((int32)this.basicColorArray.Count))))); return; }
        }
        }
    

        public override int32 getAnimationSize()
        {
        return this.getSize();
        }
    

        public override void setBasicColorP(BasicColor basicColor)
        {
        for (int32 index = 0; index < ((int32)this.basicColorArray.Count); index++)
        {
            if (JR.same(basicColor, this.basicColorArray[index]))
            {
                this.setFrame(index);
                break;
            }
        }
        }
    

        public override BasicColor getBasicColorP()
        {
        if (((int32)this.basicColorArray.Count) < this.getFrame())
        {
            return this.basicColorArray[this.getFrame()];
        }
        else
        {
            return BasicColorFactory.getInstance().WHITE;
        }
        }
    

        public virtual void paintFrame(Graphics graphics, int32 frame, int32 x, int32 y)
        {
        this.setFrame(frame);
        this.sprite.setPosition(x, y);
        this.sprite.paint(graphics);
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        this.sprite.setPosition(x, y);
        this.sprite.paint(graphics);
        }
    

        public virtual void paint(Graphics graphics)
        {
        this.sprite.paint(graphics);
        }
    

        public override void nextFrame()
        {
        this.sprite.nextFrame();
        }
    

        public override void previousFrame()
        {
        this.sprite.prevFrame();
        }
    

        public override int32 getSize()
        {
        return this.sprite.getRawFrameCount();
        }
    

        public override void setFrame(int32 frame)
        {
        this.sprite.setFrame(frame);
        }
    

        public override int32 getFrame()
        {
        return this.sprite.getFrame();
        }
    

        public override bool isLastFrame()
        {
        if (this.sprite.getFrame() == (this.getSize() - 1))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual int32 getLastFrame()
        {
        return this.getSize();
        }
    

        public override void setSequence(int32[] sequence)
        {
        }
    

        public override int32[] getSequence()
        {
        return PrimitiveIntUtil.getArrayInstance();
        }
    

        public virtual void close()
        {
        }
    

        public virtual void finalize()
        {
        }
    }
}

