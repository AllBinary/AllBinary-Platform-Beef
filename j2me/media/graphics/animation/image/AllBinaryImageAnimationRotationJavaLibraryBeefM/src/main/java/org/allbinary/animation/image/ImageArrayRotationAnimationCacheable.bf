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

    public class ImageArrayRotationAnimationCacheable : AdjustedImageArrayRotationAnimation, CacheableInterface
    {
    

        public this(Object anyType, AnimationBehavior animationBehavior) : base((((ImageArrayRotationAnimationInfo)(Object)(anyType))).getImageArray(), (((ImageArrayRotationAnimationInfo)(Object)(anyType))).getAngleInfoP(), (((ImageArrayRotationAnimationInfo)(Object)(anyType))).getTotalAngle(), (((ImageArrayRotationAnimationInfo)(Object)(anyType))).getDx(), (((ImageArrayRotationAnimationInfo)(Object)(anyType))).getDy(), animationBehavior)
        {
        
        }
    

        public virtual Object getKey()
        {
        return NullUtil.getInstance().NULL_OBJECT;
        }
    

        public override String toString()
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    }
}

