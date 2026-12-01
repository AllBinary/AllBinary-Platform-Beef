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

    public class ColorCompositeSpriteIndexedAnimationFactory : BaseImageAnimationFactory, ProceduralAnimationInterfaceFactoryInterface
    {
        public AnimationFactorySpriteScaleUtil animationFactorySpriteScaleUtil;
        public BasicColor[] basicColorArray;

        public void jfields_ColorCompositeSpriteIndexedAnimationFactory()
        {
            this.animationFactorySpriteScaleUtil = AnimationFactorySpriteScaleUtil.getInstance();
        }
    

        public this(Image image, BasicColor[] basicColorArray, int32 width, int32 height, AnimationBehaviorFactory animationBehaviorFactory) : base(image, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory)
        {
            this.jfields_ColorCompositeSpriteIndexedAnimationFactory();
        
        this.basicColorArray = basicColorArray;
        }
    

        public override Animation getInstance(int32 instanceId)
        {
        Sprite sprite = this.animationFactorySpriteScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        return new SpriteIndexedAnimation(sprite, this.getImage(), this.basicColorArray, this.animationBehaviorFactory.getOrCreateInstance());
        }
    

        public virtual Animation getInstanceAnimation(Animation animationInterface)
        {
        return this.getInstance(0);
        }
    }
}

