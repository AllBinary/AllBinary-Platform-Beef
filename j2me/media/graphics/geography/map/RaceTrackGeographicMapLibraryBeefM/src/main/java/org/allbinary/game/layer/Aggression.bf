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

    public class Aggression
    {
        public Object ram;
        public Object projectile;
        public Object drops;

        public void jfields_Aggression()
        {
            this.ram = SmallIntegerSingletonFactory.getInstance().getAt(0);
            this.projectile = SmallIntegerSingletonFactory.getInstance().getAt(0);
            this.drops = SmallIntegerSingletonFactory.getInstance().getAt(0);
        }
    

        public this(Object ram, Object projectile, Object drops)
        {
            this.jfields_Aggression();
        this.setRam(ram);
        this.setProjectile(projectile);
        this.setDrops(drops);
        }
    

        public virtual Object getRam()
        {
        return this.ram;
        }
    

        public virtual void setRam(Object ram)
        {
        this.ram = ram;
        }
    

        public virtual Object getProjectile()
        {
        return this.projectile;
        }
    

        public virtual void setProjectile(Object projectile)
        {
        this.projectile = projectile;
        }
    

        public virtual Object getDrops()
        {
        return this.drops;
        }
    

        public virtual void setDrops(Object drops)
        {
        this.drops = drops;
        }
    }
}

