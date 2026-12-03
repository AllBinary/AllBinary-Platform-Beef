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

    public class TitleAnimation : SpecialAnimation
    {
        public ABSystemWrapper systemWrapper;
        public float deltaX;
        public float deltaY;
        public float deltaZ;
        public BasicColor[] basicColorArray;
        public int32[] dxArray;
        public int32[] dyArray;
        public int32 widthP;
        public IndexedAnimation[] animationInterfaceArray;
        public int32 sizeP;
        public int32 y;
        public int64 lastFrameStartTime;
        public DisplayInfoSingleton displayInfoSingleton;
        public BasicColor CLEAR_COLOR;

        public void jfields_TitleAnimation()
        {
            this.systemWrapper = ABSystemWrapper.getInstance();
            this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
            this.CLEAR_COLOR = BasicColorFactory.getInstance().CLEAR_COLOR;
        }
    

        public static TitleAnimation createAnimation(IndexedAnimation[] animationInterfaceArray, BasicColor[] basicColorArray, int32[] dxArray, int32[] dyArray, int32 y, int32 width)
        {
        return new TitleAnimation(animationInterfaceArray, basicColorArray, dxArray, dyArray, y, width, new IndexedAnimationBehavior(1, 250));
        }
    

        public this(IndexedAnimation[] animationInterfaceArray, BasicColor[] basicColorArray, int32[] dxArray, int32[] dyArray, int32 y, int32 width, AnimationBehavior animationBehavior) : base(animationBehavior)
        {
            this.jfields_TitleAnimation();
        
        this.lastFrameStartTime = this.systemWrapper.currentTimeMillis();
        this.animationInterfaceArray = animationInterfaceArray;
        this.sizeP = ((int32)this.animationInterfaceArray.Count);
        this.basicColorArray = basicColorArray;
        this.dxArray = dxArray;
        this.dyArray = dyArray;
        this.y = y;
        this.widthP = width;
        this.reset();
        }
    

        public override void nextFrame()
        {
        int64 currentTime = this.systemWrapper.currentTimeMillis();
        int64 totalTimeElapsed = currentTime - this.lastFrameStartTime;
        IndexedAnimationBehavior indexedAnimationBehavior = ((IndexedAnimationBehavior)(Object)(this.getAnimationBehavior()));
        if (totalTimeElapsed > indexedAnimationBehavior.frameDelayTime)
        {
            this.previousFrame();
            this.lastFrameStartTime = currentTime;
        }
        if (this.animationInterfaceArray[0].getFrame() == 0)
        {
            indexedAnimationBehavior.loopIndex++;
        }
        }
    

        public override bool isComplete()
        {
        IndexedAnimationBehavior indexedAnimationBehavior = ((IndexedAnimationBehavior)(Object)(this.getAnimationBehavior()));
        if (((indexedAnimationBehavior.loopTotal == (-1)) || (indexedAnimationBehavior.loopIndex < indexedAnimationBehavior.loopTotal)) || (this.getFrame() != 0))
        {
            return false;
        }
        else
        {
            return true;
        }
        }
    

        public override void setSequence(int32[] sequence)
        {
        }
    

        public override int32[] getSequence()
        {
        return PrimitiveIntUtil.getArrayInstance();
        }
    

        public override int32 getSize()
        {
        return this.animationInterfaceArray[0].getSize();
        }
    

        public override int32 getFrame()
        {
        return this.animationInterfaceArray[0].getFrame();
        }
    

        public override void setFrame(int32 frame)
        {
        for (int32 index = 0; index < this.sizeP; index++)
        {
            this.animationInterfaceArray[index].setFrame(frame);
        }
        }
    

        public override void setLastFrame()
        {
        this.setFrame(this.getSize() - 1);
        }
    

        public override void reset()
        {
        this.setLastFrame();
        IndexedAnimationBehavior indexedAnimationBehavior = (((IndexedAnimationBehavior)(Object)(this.getAnimationBehavior())));
        indexedAnimationBehavior.reset();
        }
    

        public override void previousFrame()
        {
        for (int32 index = 0; index < this.sizeP; index++)
        {
            this.animationInterfaceArray[index].previousFrame();
        }
        }
    

        public virtual void paintFrameXY(Graphics graphics, int32 frame, int32 x, int32 y)
        {
        this.setFrame(frame);
        this.paintXY(graphics, x, y);
        }
    

        public override void paintXY(Graphics graphics, int32 ax, int32 ay)
        {
        int32 x = 0;
        if (this.widthP != JInteger.MIN_VALUE)
        {
            x = ((this.displayInfoSingleton.getLastWidth() - this.widthP) / 2);
        }
        int32 deltaX = 0;
        int32 deltaY = 0;
        for (int32 index = 0; index < this.sizeP; index++)
        {
            deltaX = this.dxArray[index] + x;
            deltaY = this.dyArray[index] + this.y;
            if (!JR.same(this.basicColorArray[index], this.CLEAR_COLOR))
            {
                this.basicSetColorUtil.setBasicColorP(graphics, this.basicColorArray[index]);
            }
            this.animationInterfaceArray[index].paintXY(graphics, deltaX, deltaY);
        }
        }
    }
}

