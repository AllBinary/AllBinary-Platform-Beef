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

    public class AllBinaryScreenRelationalImageAnimationInterfaceFactory : BaseImageAnimationFactory
    {
        public Image lastImage;

        public void jfields_AllBinaryScreenRelationalImageAnimationInterfaceFactory()
        {
            this.lastImage = NullImage.NULL_IMAGE;
        }
    

        public this(Image image, AnimationBehaviorFactory animationBehaviorFactory) : base(image, PrimitiveIntUtil.getArrayInstance(), 0, 0, 0, 0, animationBehaviorFactory)
        {
            this.jfields_AllBinaryScreenRelationalImageAnimationInterfaceFactory();
        
        if (!JR.same(this.lastImage, NullImage.NULL_IMAGE))
        {
            AndroidImageInterface androidImageInterface = ((AndroidImageInterface)(Object)(this.lastImage));
            androidImageInterface.getBitmap().recycle();
        }
        float scale = ScreenRelationalUtil.getInstance().getScaleImage(image);
        this.lastImage = ImageScaleUtil.getInstance().createImage(GameFeatureImageCacheFactory.getInstance(), this.getImage(), scale, scale, false);
        }
    

        public override Animation getInstance(int32 instanceId)
        {
        return new ImageAnimation(this.lastImage, this.animationBehaviorFactory.getOrCreateInstance());
        }
    }
}

