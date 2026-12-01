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

    public class Health : HealthInterface
    {
        public int32 health;
        public int32 maxHealth;
        public HealthListenerInterface healthListenerInterface;
        public static Health NULL_HEALTH;
        public const String NAME = "Health Resource";
        public const String HEALTH_LABEL = "Health: ";
        public const String MAX_HEALTH_LABEL = " Max: ";

        static this()
        {
            Health.NULL_HEALTH = new Health(0);
        }

        public void jfields_Health()
        {
            this.healthListenerInterface = NullHealthListener.NULL_HEALTH_LISTENER;
        }
    

        public this(int32 maxHealth)
        {
            this.jfields_Health();
        this.setMaxHealth(maxHealth);
        this.setHealth(maxHealth);
        }
    

        public virtual void heal(int32 ahealth)
        {
        int32 newHealth = this.getHealth() + ahealth;
        if (newHealth > this.getMaxHealth())
        {
            this.setHealth(this.getMaxHealth());
        }
        else
        {
            this.setHealth(newHealth);
        }
        }
    

        public virtual void healMax()
        {
        this.setHealth(this.getMaxHealth());
        }
    

        public virtual bool isDamaged()
        {
        if (this.getHealth() != this.getMaxHealth())
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual void damage(int32 ahealth)
        {
        if (ahealth < 0)
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("******* Trying to heal when damaging. Damage: ");
            stringBuffer.appendint(ahealth);
            stringBuffer.append_(CommonSeps.getInstance().SPACE);
            stringBuffer.append_(JR.toString(this));
            ForcedLogUtil.log(JR.toString(stringBuffer), this);
            return;
        }
        int32 health = this.getHealth() - ahealth;
        this.setHealth(health);
        }
    

        public virtual bool isAlive()
        {
        if (this.getHealth() <= 0)
        {
            return false;
        }
        else
        {
            return true;
        }
        }
    

        public virtual int32 getMaxHealth()
        {
        return this.maxHealth;
        }
    

        public virtual void setMaxHealth(int32 maxHealth)
        {
        this.maxHealth = maxHealth;
        }
    

        public virtual void setHealth(int32 health)
        {
        if (health > this.getMaxHealth())
        {
            this.health = this.getMaxHealth();
        }
        else if (health < 0)
        {
            this.health = 0;
        }
        else
        {
            this.health = health;
        }
        if (this.healthListenerInterface != null)
        {
            this.healthListenerInterface.onHealthChange();
        }
        }
    

        public virtual int32 getHealth()
        {
        return this.health;
        }
    

        public virtual void addListener(HealthListenerInterface healthGraphic)
        {
        this.healthListenerInterface = healthGraphic;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(Health.HEALTH_LABEL);
        stringBuffer.appendint(this.health);
        stringBuffer.append_(Health.MAX_HEALTH_LABEL);
        stringBuffer.appendint(this.maxHealth);
        return JR.toString(stringBuffer);
        }
    }
}

