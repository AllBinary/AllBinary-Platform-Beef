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

    public class UnitTechnologySingletonFactory
    {
        public int32 damage;
        public int32 health;
        public int32 reload;
        public int32 repair;
        public int32 speed;
        public static UnitTechnologySingletonFactory instance;

        static this()
        {
            UnitTechnologySingletonFactory.instance = new UnitTechnologySingletonFactory();
        }
    

        public static UnitTechnologySingletonFactory getInstance()
        {
        return UnitTechnologySingletonFactory.instance;
        }
    

        public this()
        {
        }
    

        public virtual void init()
        {
        this.setDamage(0);
        this.setHealth(0);
        this.setReload(0);
        this.setRepair(0);
        this.setSpeed(0);
        }
    

        public virtual int32 getDamage()
        {
        return this.damage;
        }
    

        public virtual void setDamage(int32 damage)
        {
        this.damage = damage;
        }
    

        public virtual int32 getHealth()
        {
        return this.health;
        }
    

        public virtual void setHealth(int32 health)
        {
        this.health = health;
        }
    

        public virtual int32 getReload()
        {
        return this.reload;
        }
    

        public virtual void setReload(int32 reload)
        {
        this.reload = reload;
        }
    

        public virtual int32 getRepair()
        {
        return this.repair;
        }
    

        public virtual void setRepair(int32 repair)
        {
        this.repair = repair;
        }
    

        public virtual int32 getSpeed()
        {
        return this.speed;
        }
    

        public virtual void setSpeed(int32 speed)
        {
        this.speed = speed;
        }
    }
}

