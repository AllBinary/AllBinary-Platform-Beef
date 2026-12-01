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

    public class ImageArrayAnimationFactory : AnimationInterfaceFactoryInterface
    {
        public int32 dx;
        public int32 dy;
        public Image[] imageArray;
        public AnimationBehaviorFactory animationBehaviorFactory;

        public void jfields_ImageArrayAnimationFactory()
        {
            this.dx = 0;
            this.dy = 0;
        }
    

        public this(Image[] imageArray, int32 dx, int32 dy, AnimationBehaviorFactory animationBehaviorFactory)
        {
            this.jfields_ImageArrayAnimationFactory();
        this.imageArray = imageArray;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.dx = dx;
        this.dy = dy;
        }
    

        public virtual Animation getInstance(int32 instanceId)
        {
        if ((this.dx != 0) || (this.dy != 0))
        {
            return new AdjustedImageArrayAnimation(this.imageArray, this.dx, this.dy, this.animationBehaviorFactory.getOrCreateInstance());
        }
        else
        {
            return new ImageArrayAnimation(this.imageArray, AnimationBehavior.getInstance());
        }
        }
    

        public virtual void setInitialScale(ScaleProperties scaleProperties)
        {
        }
    }
}

