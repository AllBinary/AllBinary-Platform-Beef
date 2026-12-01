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

    public class BaseImageAnimationFactory : AnimationInterfaceFactoryInterface
    {
        public AnimationFactoryImageScaleUtil animationFactoryImageScaleUtil;
        public Image image;
        public AnimationBehaviorFactory animationBehaviorFactory;
        public int32[] sequenceArray;
        public AnimationFactoryInitializationVisitor animationFactoryInitializationVisitor;
        public ScaleProperties scaleProperties;

        public void jfields_BaseImageAnimationFactory()
        {
            this.animationFactoryImageScaleUtil = AnimationFactoryImageScaleUtil.getInstance();
            this.scaleProperties = ScaleProperties.instance;
        }
    

        public static BaseImageAnimationFactory createFactoryBase(Image image, int32[] sequenceArray, int32 width, int32 height, AnimationBehaviorFactory animationBehaviorFactory)
        {
        return new BaseImageAnimationFactory(image, sequenceArray, width, height, 0, 0, animationBehaviorFactory);
        }
    

        public this(Image image, int32[] sequenceArray, int32 width, int32 height, int32 dx, int32 dy, AnimationBehaviorFactory animationBehaviorFactory)
        {
            this.jfields_BaseImageAnimationFactory();
        this.animationFactoryInitializationVisitor = new AnimationFactoryInitializationVisitor();
        this.image = image;
        this.animationFactoryInitializationVisitor.width = width;
        this.animationFactoryInitializationVisitor.height = height;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.sequenceArray = sequenceArray;
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
        }
    

        public virtual Animation getInstance(int32 instanceId)
        {
        return NullAnimationFactory.getFactoryInstance().getInstance(instanceId);
        }
    

        public virtual Image getImage()
        {
        return this.image;
        }
    

        public virtual int32[] getSequenceArray()
        {
        return this.sequenceArray;
        }
    

        public virtual void setInitialScale(ScaleProperties scaleProperties)
        {
        this.scaleProperties = scaleProperties;
        if (this.scaleProperties.shouldScale)
        {
            this.scaleProperties.scaleWidth = JR.d2i((this.animationFactoryInitializationVisitor.width * this.scaleProperties.scaleX));
            this.scaleProperties.scaleHeight = JR.d2i((this.animationFactoryInitializationVisitor.height * this.scaleProperties.scaleY));
        }
        else
        {
        }
        }
    

        public virtual AnimationFactoryInitializationVisitor getAnimationFactoryInitializationVisitorP()
        {
        return this.animationFactoryInitializationVisitor;
        }
    

        public virtual ScaleProperties getScalePropertiesP()
        {
        return this.scaleProperties;
        }
    

        public override String toString()
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        CommonLabels commonLabels = CommonLabels.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(JR.objectToString(this));
        stringBuffer.append_(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.image.getHeight());
        stringBuffer.append_(commonSeps.SPACE);
        stringBuffer.append_(JR.toString(this.animationFactoryInitializationVisitor));
        return JR.toString(stringBuffer);
        }
    }
}

