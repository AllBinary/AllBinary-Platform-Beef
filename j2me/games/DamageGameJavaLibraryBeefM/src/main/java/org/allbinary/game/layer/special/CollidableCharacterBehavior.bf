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

    public class CollidableCharacterBehavior : CollidableDestroyableDamageableBehavior
    {
    

        public this(bool collidable) : base(collidable)
        {
        
        }
    

        public override void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
        {
        CollisionTypeFactory collisionTypeFactory = CollisionTypeFactory.getInstance();
        CollisionType collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer);
        if (JR.same(collisionType, collisionTypeFactory.PICKUP))
        {
            CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(Object)(ownerLayer));
            collidableDestroyableDamageableLayer.getPickupBehavior().doPickupLayer(((PickedUpLayerInterface)(Object)(collidableInterfaceCompositeInterface)));
        }
        else
        {
            base.collide(ownerLayer, collidableInterfaceCompositeInterface);
        }
        }
    

        public override void collideInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
        {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
        }
    }
}

