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

    public class LockablePaintable : ItemPaintable
    {
        public Animation animation;
        public int32 lockedIndex;

        public void jfields_LockablePaintable()
        {
            this.animation = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(LockedResources.getInstance().LOCKED_DEMO_GAME_FEATURE_RESOURCE).getInstance(0);
        }
    

        public this(int32 lockedIndex)
        {
            this.jfields_LockablePaintable();
        this.lockedIndex = lockedIndex;
        }
    

        public override void paint(Graphics graphics, int32 currentIndex, int32 x, int32 y)
        {
        if (LockedUtil.getInstance().isLocked() && (currentIndex >= this.getLockedIndex()))
        {
            this.getAnimation().paintXY(graphics, x, y);
        }
        }
    

        public virtual int32 getLockedIndex()
        {
        return this.lockedIndex;
        }
    

        public virtual Animation getAnimation()
        {
        return this.animation;
        }
    }
}

