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

    public class PreGameLockablePaintable : LockablePaintable
    {
        public int32 halfWidth;
        public ScrollCurrentSelectionForm paintableForm;
    

        public this(ScrollCurrentSelectionForm paintableForm, int32 lockedIndex) : base(lockedIndex)
        {
        
        this.paintableForm = paintableForm;
        this.halfWidth = GameFeatureImageCacheFactory.getInstance().getWithKey(LockedResources.getInstance().LOCKED_DEMO_GAME_FEATURE_RESOURCE).getWidth() / 2;
        }
    

        public override void paint(Graphics graphics, int32 currentIndex, int32 x, int32 y)
        {
        if (LockedUtil.getInstance().isLocked() && (this.getPaintableForm().getSelectedIndex() >= this.getLockedIndex()))
        {
            this.getAnimation().paintXY(graphics, this.getPaintableForm().getDx() - this.halfWidth, this.getPaintableForm().getDy() + 34);
        }
        }
    

        public virtual ScrollCurrentSelectionForm getPaintableForm()
        {
        return this.paintableForm;
        }
    }
}

