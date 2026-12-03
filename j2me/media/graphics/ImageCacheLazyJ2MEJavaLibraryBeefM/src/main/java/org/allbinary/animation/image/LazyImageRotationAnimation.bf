// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class LazyImageRotationAnimation : RotationAnimation
    {
        public LogUtil logUtil;
        public int32 layoutIndex;
        public int32 instanceId;
        public BaseImageAnimationFactory animationInterfaceFactoryInterface;
        public IndexedAnimation NULL_INDEX_ANIMATION;
        public IndexedAnimation animation;
        public ScaleProperties scaleProperties;
        public const String SET_REAL_ANIMATION = "setRealAnimation";

        public void jfields_LazyImageRotationAnimation()
        {
            this.logUtil = LogUtil.getInstance();
            this.scaleProperties = ScaleProperties.instance;
        }
    

        public this(int32 layoutIndex, int32 instanceId, ScaleProperties scaleProperties, BaseImageAnimationFactory animationInterfaceFactoryInterface, AnimationBehavior animationBehavior) : base(AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), animationBehavior)
        {
            this.jfields_LazyImageRotationAnimation();
        
        this.layoutIndex = layoutIndex;
        this.instanceId = instanceId;
        this.animationInterfaceFactoryInterface = animationInterfaceFactoryInterface;
        ImageCache imageCache = ImageCacheFactory.getInstance();
        imageCache.add(this);
        this.scaleProperties = scaleProperties;
        this.NULL_INDEX_ANIMATION = ((IndexedAnimation)(Object)(NullRotationAnimationFactory.getFactoryInstance().getInstance(0)));
        // Java local class ActualRotationAnimation is not converted
        this.animation = new ActualRotationAnimation(this);
        }
    

        public virtual void setRealAnimation()
        {
        {
            IndexedAnimation animation = this.animation;
            this.animationInterfaceFactoryInterface.setInitialScale(this.scaleProperties);
            this.animation = ((IndexedAnimation)(Object)(this.animationInterfaceFactoryInterface.getInstance(this.instanceId)));
            this.animation.setState(animation);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, LazyImageRotationAnimation.SET_REAL_ANIMATION, e);
        }
        }
    

        public override void setScale(float scaleX, float scaleY)
        {
        this.animation.setScale(scaleX, scaleY);
        }
    

        public override AnimationBehavior getAnimationBehavior()
        {
        return this.animation.getAnimationBehavior();
        }
    

        public override void set(GL gl)
        {
        this.animation.set(gl);
        }
    

        public override void setAlpha(int32 alpha)
        {
        this.animation.setAlpha(alpha);
        }
    

        public override void setDx(int32 dx)
        {
        this.animation.setDx(dx);
        }
    

        public override void setDy(int32 dy)
        {
        this.animation.setDy(dy);
        }
    

        public override void setMaxScale(float maxScaleX, float maxScaleY)
        {
        this.animation.setMaxScale(maxScaleX, maxScaleY);
        }
    

        public override void nextRotation()
        {
        RotationAnimation rotationAnimation = (((RotationAnimation)(Object)(this.animation)));
        rotationAnimation.nextRotation();
        }
    

        public override void previousRotation()
        {
        RotationAnimation rotationAnimation = (((RotationAnimation)(Object)(this.animation)));
        rotationAnimation.previousRotation();
        }
    

        public override void nextRotationX()
        {
        RotationAnimation rotationAnimation = (((RotationAnimation)(Object)(this.animation)));
        rotationAnimation.nextRotationX();
        }
    

        public override void previousRotationX()
        {
        RotationAnimation rotationAnimation = (((RotationAnimation)(Object)(this.animation)));
        rotationAnimation.previousRotationX();
        }
    

        public override void nextRotationZ()
        {
        RotationAnimation rotationAnimation = (((RotationAnimation)(Object)(this.animation)));
        rotationAnimation.nextRotationZ();
        }
    

        public override void previousRotationZ()
        {
        RotationAnimation rotationAnimation = (((RotationAnimation)(Object)(this.animation)));
        rotationAnimation.previousRotationZ();
        }
    

        public override void changeBasicColor(BasicColor basicColor)
        {
        this.animation.changeBasicColor(basicColor);
        }
    

        public override BasicColor getBasicColorP()
        {
        return this.animation.getBasicColorP();
        }
    

        public override BasicColor getChangeBasicColor()
        {
        return this.animation.getChangeBasicColor();
        }
    

        public override int32 getChangeColor()
        {
        return this.animation.getChangeColor();
        }
    

        public override int32 getColor()
        {
        return this.animation.getColor();
        }
    

        public override int32 getDx()
        {
        return this.animation.getDx();
        }
    

        public override int32 getDy()
        {
        return this.animation.getDy();
        }
    

        public override bool isThreed()
        {
        return this.animation.isThreed();
        }
    

        public override void nextFrame()
        {
        this.animation.nextFrame();
        }
    

        public override void reset()
        {
        this.animation.reset();
        }
    

        public override void setFrame(int32 index)
        {
        this.animation.setFrame(index);
        }
    

        public override int32 getFrame()
        {
        return this.animation.getFrame();
        }
    

        public override int32 getAnimationSize()
        {
        return this.animation.getAnimationSize();
        }
    

        public override int32 getSize()
        {
        return this.animation.getSize();
        }
    

        public override void previousFrame()
        {
        this.animation.previousFrame();
        }
    

        public override bool isLastFrame()
        {
        return this.animation.isLastFrame();
        }
    

        public override void setSequence(int32[] sequence)
        {
        this.animation.setSequence(sequence);
        }
    

        public override int32[] getSequence()
        {
        return this.animation.getSequence();
        }
    

        public override int32 getWidth()
        {
        return this.animation.getWidth();
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        {
            this.animation.paintXY(graphics, x, y);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
        }
    

        public override void paintThreedXYZ(Graphics graphics, int32 x, int32 y, int32 z)
        {
        {
            this.animation.paintThreedXYZ(graphics, x, y, z);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
        }
    

        public override String toString()
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        Image image = this.animationInterfaceFactoryInterface.getImage();
        return JR.toString(new StringMaker().append_(base.toString()).append_(commonSeps.SPACE).append_(image.getName()).append_(commonSeps.SPACE).appendint(((int32)(image.getWidth()))).append_(commonSeps.SPACE).appendint(image.getHeight()));
        }
    }
}

