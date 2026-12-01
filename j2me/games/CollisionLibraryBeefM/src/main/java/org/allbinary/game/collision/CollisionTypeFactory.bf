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

    public class CollisionTypeFactory
    {
        public CollisionType NONE;
        public CollisionType DAMAGE;
        public CollisionType PICKUP;
        public CollisionType COLLISION;
        public static CollisionTypeFactory SINGLETON;

        static this()
        {
            CollisionTypeFactory.SINGLETON = new CollisionTypeFactory();
        }

        public this()
        {
            this.jfields_CollisionTypeFactory();
        }

        public void jfields_CollisionTypeFactory()
        {
            this.NONE = new CollisionType("None");
            this.DAMAGE = new CollisionType("Damage");
            this.PICKUP = new CollisionType("Pickup");
            this.COLLISION = new CollisionType("Collision");
        }
    

        public static CollisionTypeFactory getInstance()
        {
        return CollisionTypeFactory.SINGLETON;
        }
    }
}

