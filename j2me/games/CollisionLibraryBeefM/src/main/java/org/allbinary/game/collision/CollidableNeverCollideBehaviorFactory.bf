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

    public class CollidableNeverCollideBehaviorFactory : CollidableBaseBehaviorFactory
    {
        public CollidableNeverCollideBehavior instance;
        public static CollidableNeverCollideBehaviorFactory instanceC;

        static this()
        {
            CollidableNeverCollideBehaviorFactory.instanceC = new CollidableNeverCollideBehaviorFactory();
        }

        public this()
        {
            this.jfields_CollidableNeverCollideBehaviorFactory();
        }

        public void jfields_CollidableNeverCollideBehaviorFactory()
        {
            this.instance = new CollidableNeverCollideBehavior(false);
        }
    

        public static CollidableNeverCollideBehaviorFactory getInstance()
        {
        return CollidableNeverCollideBehaviorFactory.instanceC;
        }
    

        public override CollidableBaseBehavior createBehavior()
        {
        return this.instance;
        }
    }
}

