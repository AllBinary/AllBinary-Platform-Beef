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

    public class VectorToImageArrayRotationAnimationFactory : BaseImageAnimationFactory
    {
        public Image[] imageArray;
        public int32 angleIncrement;

        public void jfields_VectorToImageArrayRotationAnimationFactory()
        {
            this.imageArray = NullImage.NULL_IMAGE_ARRAY;
        }
    

        public this(VectorInfo vectorInfo, BasicColor basicColor, AnimationBehaviorFactory animationBehaviorFactory) : base(AnimationFrameToImageUtil.getInstance().getInstanceTranslate(vectorInfo.getWidth(), vectorInfo.getHeight(), VectorAnimation.createVectorAnimation(vectorInfo.getPoints(), basicColor, animationBehaviorFactory.getOrCreateInstance())), PrimitiveIntUtil.getArrayInstance(), 0, 0, 0, 0, animationBehaviorFactory)
        {
            this.jfields_VectorToImageArrayRotationAnimationFactory();
        
        this.init();
        }
    

        public virtual void init()
        {
        AngleFactory angleFactory = AngleFactory.getInstance();
        this.angleIncrement = angleFactory.TOTAL_ANGLE / GameConfigurationCentral.getInstance().getGameControlFidelity();
        this.imageArray = ImageToRotationImageArrayUtil.getInstance().generate(this.getImage(), this.getAngleIncrement(), ((int32)(angleFactory.TOTAL_ANGLE)));
        }
    

        public override Animation getInstance(int32 instanceId)
        {
        if ((this.animationFactoryInitializationVisitor.dx != 0) || (this.animationFactoryInitializationVisitor.dy != 0))
        {
            return new AdjustedImageArrayRotationAnimation(this.imageArray, AngleInfo.getInstance(((int16)(this.getAngleIncrement()))), ((int32)(AngleFactory.getInstance().TOTAL_ANGLE)), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        }
        else
        {
            return AdjustedImageArrayRotationAnimation.createAnimation(this.imageArray, AngleInfo.getInstance(((int16)(this.angleIncrement))), ((int32)(AngleFactory.getInstance().TOTAL_ANGLE)), this.animationBehaviorFactory.getOrCreateInstance());
        }
        }
    

        public virtual int32 getAngleIncrement()
        {
        return this.angleIncrement;
        }
    

        public override void setInitialScale(ScaleProperties scaleProperties)
        {
        }
    }
}

