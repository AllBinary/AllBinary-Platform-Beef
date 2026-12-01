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

    public class DestroyableSimpleBehavior : DestroyableBaseBehavior
    {
        public CollidableCompositeLayer ownerLayer;
        public bool destroyed;

        public void jfields_DestroyableSimpleBehavior()
        {
            this.destroyed = false;
        }
    

        public this(CollidableCompositeLayer ownerLayer)
        {
            this.jfields_DestroyableSimpleBehavior();
        this.ownerLayer = ownerLayer;
        }
    

        public override bool isDestroyed()
        {
        return this.destroyed;
        }
    

        public override void setDestroyed(bool destroyed)
        {
        this.destroyed = destroyed;
        if (this.isDestroyed())
        {
            DestroyedLayerProcessor.getInstance().add(this.ownerLayer);
        }
        }
    }
}

