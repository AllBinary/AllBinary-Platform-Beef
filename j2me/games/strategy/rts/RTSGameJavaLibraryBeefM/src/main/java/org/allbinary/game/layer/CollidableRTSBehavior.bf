// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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

    public class CollidableRTSBehavior : CollidableDestroyableDamageableBehavior
    {
    

        public this(bool collidable) : base(collidable)
        {
        
        }
    

        public override bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
        {
        CollisionTypeFactory collisionTypeFactory = CollisionTypeFactory.getInstance();
        CollisionType collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer);
        if (JR.same(collisionType, collisionTypeFactory.PICKUP))
        {
        }
        else if (JR.same(collisionType, collisionTypeFactory.COLLISION))
        {
            return base.isCollision(ownerLayer, collidableInterfaceCompositeInterface);
        }
        else
        {
            if ((((collidableInterfaceCompositeInterface.getX2() <= ownerLayer.getXP()) || (collidableInterfaceCompositeInterface.getY2() <= ownerLayer.getYP())) || (collidableInterfaceCompositeInterface.getYP() >= ownerLayer.getY2())) || (collidableInterfaceCompositeInterface.getXP() >= ownerLayer.getX2()))
            {
                return false;
            }
            else
            {
                return true;
            }
        }
        return false;
        }
    

        public override void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
        {
        CollisionTypeFactory collisionTypeFactory = CollisionTypeFactory.getInstance();
        CollisionType collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer);
        if (JR.same(collisionType, collisionTypeFactory.PICKUP))
        {
        }
        else if (JR.same(collisionType, collisionTypeFactory.COLLISION))
        {
            base.collide(ownerLayer, collidableInterfaceCompositeInterface);
        }
        else
        {
            this.collideNone(ownerLayer, collidableInterfaceCompositeInterface);
        }
        }
    

        public virtual void collideNone(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterface)
        {
        }
    }
}

