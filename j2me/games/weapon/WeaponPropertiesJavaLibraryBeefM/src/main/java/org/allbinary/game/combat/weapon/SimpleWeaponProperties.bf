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

    public class SimpleWeaponProperties
    {
        public int32 damage;
        public int16 dissipation;
        public int32 range;

        public this()
        {
        }
    

        public virtual void set(SimpleWeaponProperties simpleWeaponProperties)
        {
        this.setDamage(simpleWeaponProperties.getDamage());
        this.setDissipation(simpleWeaponProperties.getDissipation());
        this.setRange(simpleWeaponProperties.getRange());
        }
    

        public virtual void setDamage(int32 damage)
        {
        this.damage = damage;
        }
    

        public virtual int32 getDamage()
        {
        return this.damage;
        }
    

        public virtual void setDissipation(int16 dissipation)
        {
        this.dissipation = dissipation;
        }
    

        public virtual int16 getDissipation()
        {
        return this.dissipation;
        }
    

        public virtual int32 getRange()
        {
        return this.range;
        }
    

        public virtual void setRange(int32 range)
        {
        this.range = range;
        }
    }
}

