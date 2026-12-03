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

    public class CollidableDestroyableDamageableBehavior : CollidableBaseBehavior
    {
        public DamageUtil damageUtil;

        public void jfields_CollidableDestroyableDamageableBehavior()
        {
            this.damageUtil = DamageUtil.getInstance();
        }
    

        public this(bool collidable) : base(collidable)
        {
            this.jfields_CollidableDestroyableDamageableBehavior();
        
        }
    

        public override bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
        {
        if (ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0])
        {
            return base.isCollision(ownerLayer, collisionLayer);
        }
        return false;
        }
    

        public override void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
        {
        CollidableDestroyableDamageableLayer ownerCollidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(Object)(ownerLayer));
        CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(Object)(collidableInterfaceCompositeInterface));
        ownerCollidableDestroyableDamageableLayer.damage(collidableDestroyableDamageableLayer.getDamage(0), 0);
        }
    

        public override bool isCollisionInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
        {
        ForcedLogUtil.log("No Longer Used", this);
        return false;
        }
    

        public override void collideInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
        {
        ForcedLogUtil.log("No Longer Used", this);
        }
    }
}

