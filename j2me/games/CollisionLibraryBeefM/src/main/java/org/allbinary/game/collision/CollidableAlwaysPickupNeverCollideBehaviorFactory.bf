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

    public class CollidableAlwaysPickupNeverCollideBehaviorFactory : CollidableBaseBehaviorFactory
    {
        public CollidableAlwaysPickupNeverCollideBehavior instance;
        public static CollidableAlwaysPickupNeverCollideBehaviorFactory instanceC;

        static this()
        {
            CollidableAlwaysPickupNeverCollideBehaviorFactory.instanceC = new CollidableAlwaysPickupNeverCollideBehaviorFactory();
        }

        public this()
        {
            this.jfields_CollidableAlwaysPickupNeverCollideBehaviorFactory();
        }

        public void jfields_CollidableAlwaysPickupNeverCollideBehaviorFactory()
        {
            this.instance = new CollidableAlwaysPickupNeverCollideBehavior();
        }
    

        public static CollidableAlwaysPickupNeverCollideBehaviorFactory getInstance()
        {
        return CollidableAlwaysPickupNeverCollideBehaviorFactory.instanceC;
        }
    

        public override CollidableBaseBehavior createBehavior()
        {
        return this.instance;
        }
    }
}

