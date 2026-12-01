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

    public class DamageableBaseBehavior : DamageableInterface
    {
        public static DamageableBaseBehavior instance;

        static this()
        {
            DamageableBaseBehavior.instance = new DamageableBaseBehavior();
        }

        public this()
        {
        }
    

        public static DamageableBaseBehavior getInstance()
        {
        return DamageableBaseBehavior.instance;
        }
    

        public virtual String getName()
        {
        return JR.getClass(this);
        }
    

        public virtual void damage(int32 damage, int32 damageType)
        {
        }
    

        public virtual int32 getDamage(int32 damageType)
        {
        return 6000;
        }
    }
}

