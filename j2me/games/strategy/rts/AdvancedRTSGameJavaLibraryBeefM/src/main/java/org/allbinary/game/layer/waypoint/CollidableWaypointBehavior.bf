// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class CollidableWaypointBehavior : CollidableRTSBehavior
    {
    

        public this(bool collidable) : base(collidable)
        {
        
        }
    

        public override bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
        {
        return false;
        }
    

        public override void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
        {
        }
    

        public override bool isCollisionInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterface)
        {
        return false;
        }
    

        public override void collideInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterface)
        {
        }
    }
}

