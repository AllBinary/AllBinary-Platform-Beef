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

    public class DamageTechnology : RTSInterface
    {
        public int32 level;
        public int32 maxLevel;
    

        public this(int32 maxLevel)
        {
        this.maxLevel = maxLevel;
        }
    

        public virtual bool isCompleted()
        {
        return false;
        }
    

        public virtual int32 getPercentComplete()
        {
        return 0;
        }
    

        public virtual int32 getLevel()
        {
        return this.level;
        }
    

        public virtual int32 getMaxLevel()
        {
        return this.maxLevel;
        }
    

        public virtual int32 getCost()
        {
        return 0;
        }
    

        public virtual void downgrade()
        {
        }
    

        public virtual int32 getDowngradeCost()
        {
        return 0;
        }
    

        public virtual bool isDowngradeable()
        {
        return false;
        }
    

        public virtual int32 getUpgradeCost()
        {
        return (this.getLevel() * this.getLevel()) * 1000;
        }
    

        public virtual bool isUpgradeable()
        {
        if (this.getLevel() < this.getMaxLevel())
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual void upgrade()
        {
        this.level++;
        UnitTechnologySingletonFactory unitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance();
        unitTechnologySingletonFactory.setDamage(unitTechnologySingletonFactory.getDamage() + (this.getLevel() * 100));
        }
    

        public virtual bool isSelfUpgradeable()
        {
        return false;
        }
    }
}

