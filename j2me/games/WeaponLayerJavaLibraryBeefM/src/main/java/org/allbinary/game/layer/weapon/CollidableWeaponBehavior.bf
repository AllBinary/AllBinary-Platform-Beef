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

    public class CollidableWeaponBehavior : CollidableDestroyableDamageableBehavior
    {
        public bool collided;
        public CollisionHelper collisionHelper;
        public static Object NULL_COLLIDABLE_WEAPON_BEHAVIOR;

        static this()
        {
            CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR = NullUtil.getInstance().NULL_OBJECT;
        }
    

        public static CollidableWeaponBehavior getNullInstance()
        {
        if (JR.same(CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR, NullUtil.getInstance().NULL_OBJECT))
        {
            CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR = new CollidableWeaponBehavior(false);
        }
        return ((CollidableWeaponBehavior)(Object)(CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR));
        }
    

        public this(bool collidable) : base(collidable)
        {
        
        this.setCollided(false);
        this.setCollidable(true);
        this.collisionHelper = CollidableHelperFactory.getInstance();
        }
    

        public virtual void init(AllBinaryLayer sourceLayerInterface)
        {
        this.setCollided(false);
        this.collisionHelper.setOwnerLayerInterface(sourceLayerInterface);
        }
    

        public override bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
        {
        if (this.collisionHelper.isCollidable(collisionLayer))
        {
            if (ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0])
            {
                return base.isCollision(ownerLayer, collisionLayer);
            }
        }
        return false;
        }
    

        public override void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
        {
        base.collide(ownerLayer, collisionLayer);
        this.collided = true;
        }
    

        public override bool isCollisionInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
        {
        if (this.collisionHelper.isCollidable(((CollidableCompositeLayer)(Object)(collidableInterfaceCompositeInterface))))
        {
            AllBinaryLayer layerInterface = ((AllBinaryLayer)(Object)(collidableInterfaceCompositeInterface));
            if (ownerLayer.getGroupInterface()[0] != layerInterface.getGroupInterface()[0])
            {
                if (this.layerCollisionUtil.isCollision(ownerLayer, layerInterface))
                {
                    return true;
                }
            }
        }
        return false;
        }
    

        public override void collideInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
        {
        DamageableInterface ownerDamageableInterface = ((DamageableInterface)(Object)(ownerLayer));
        DamageableInterface damageableInterface = ((DamageableInterface)(Object)(collidableInterfaceCompositeInterface));
        this.damageUtil.process(ownerDamageableInterface, damageableInterface);
        this.collided = true;
        }
    

        public override CollisionType getCollisionTypeWith(AllBinaryLayer layerInterface)
        {
        return CollisionTypeFactory.getInstance().COLLISION;
        }
    

        public virtual bool isCollided()
        {
        return this.collided;
        }
    

        public void setCollided(bool collided)
        {
        this.collided = collided;
        }
    }
}

