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

    public class ImageArrayRotationAnimationPool : BasicArrayListResetablePool
    {
        public static PoolInterface IMAGE_ROTATION_ANIMATION_POOL;

        static this()
        {
            ImageArrayRotationAnimationPool.IMAGE_ROTATION_ANIMATION_POOL = new ImageArrayRotationAnimationPool(new ImageArrayRotationAnimationCacheableInterfaceFactory());
        }
    

        public this(CacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface) : base(cacheableInterfaceFactoryInterface)
        {
        
        }
    

        public static PoolInterface getInstance()
        {
        return ImageArrayRotationAnimationPool.IMAGE_ROTATION_ANIMATION_POOL;
        }
    

        public override CacheableInterface remove(Object key)
        {
        CacheableInterface cacheableInterface = base.remove(key);
        ImageArrayRotationAnimationInfo allBinaryImageRotationAnimationInfo = ((ImageArrayRotationAnimationInfo)(Object)(key));
        ImageArrayRotationAnimationCacheable imageArrayRotationAnimationCacheable = (((ImageArrayRotationAnimationCacheable)(Object)(cacheableInterface)));
        imageArrayRotationAnimationCacheable.setImageArray(allBinaryImageRotationAnimationInfo.getImageArray());
        return cacheableInterface;
        }
    }
}

