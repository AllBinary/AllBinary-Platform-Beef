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

    public class DamageUtil
    {
        public LogUtil logUtil;
        public String COLLIDE;
        public static DamageUtil instance;

        static this()
        {
            DamageUtil.instance = new DamageUtil();
        }

        public void jfields_DamageUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.COLLIDE = "collide";
        }
    

        public static DamageUtil getInstance()
        {
        return DamageUtil.instance;
        }
    

        public this()
        {
            this.jfields_DamageUtil();
        }
    

        public virtual void process(DamageableInterface damageableInterface, DamageableInterface damageableInterface2)
        {
        damageableInterface.damage(damageableInterface2.getDamage(0), 0);
        }
    

        public virtual void debugDamage(CollidableCompositeLayer collidableInterfaceCompositeInterface1, CollidableCompositeLayer collidableInterfaceCompositeInterface)
        {
        CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(Object)(collidableInterfaceCompositeInterface));
        int32 damage = collidableDestroyableDamageableLayer.getDamage(0);
        if (damage > 20000)
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Collision ");
            stringBuffer.append_(JR.toString(collidableInterfaceCompositeInterface1));
            stringBuffer.append_(" with: ");
            stringBuffer.append_(JR.toString(collidableInterfaceCompositeInterface));
            stringBuffer.append_(" damage: ");
            stringBuffer.appendint(damage);
            this.logUtil.putF(JR.toString(stringBuffer), collidableInterfaceCompositeInterface1, this.COLLIDE);
        }
        }
    }
}

