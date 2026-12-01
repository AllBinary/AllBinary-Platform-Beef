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

    public class WeaponProperties : SimpleWeaponProperties
    {
        public int64 reloadTime;
        public int64 targetingTime;
        public BasicDecimal speed;
        public int64 MAX;
        public int16 ZERO;
        public static WeaponProperties NULL_WEAPON_PROPERTIES;
        public static bool messageSent;
        public const String DAMAGE = "Damage: ";
        public const String RANGE = "Range: ";
        public const String RELOAD = "Reload: ";

        static this()
        {
            WeaponProperties.NULL_WEAPON_PROPERTIES = new WeaponProperties(0L, 0L, 0L, 0, ((int16)(0)));
            WeaponProperties.messageSent = false;
        }

        public void jfields_WeaponProperties()
        {
            this.speed = BasicDecimal.ZERO_BIGDECIMAL;
            this.MAX = 10240L;
            this.ZERO = 0;
        }
    

        public this(int64 reloadTime, int64 targetingTime, int64 speed, int32 damage, int16 dissipation)
        {
            this.jfields_WeaponProperties();
        if (((speed < this.MAX) && (speed != 0L)) && (!(WeaponProperties.messageSent)))
        {
            String MESSAGE = "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: ";
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.put(JR.toString(new StringMaker().append_(MESSAGE).appendlong(speed)), this, commonStrings.CONSTRUCTOR);
            WeaponProperties.messageSent = true;
        }
        this.setReloadTime(reloadTime);
        this.setTargetingTime(targetingTime);
        this.setDamage(damage);
        this.setDissipation(dissipation);
        this.setSpeed(new BasicDecimal(speed));
        if (dissipation != this.ZERO)
        {
            int64 unscaledDamage = this.speed.getUnscaled() * damage;
            int32 scaledDissipation = dissipation * this.speed.getScaledFactorValue();
            int64 value = (unscaledDamage / scaledDissipation);
            this.setRange((((int32)((value * 9)))) / 10);
        }
        }
    

        public void setReloadTime(int64 reloadTime)
        {
        this.reloadTime = reloadTime;
        }
    

        public virtual int64 getReloadTime()
        {
        return this.reloadTime;
        }
    

        public void setTargetingTime(int64 targetingTime)
        {
        this.targetingTime = targetingTime;
        }
    

        public virtual int64 getTargetingTime()
        {
        return this.targetingTime;
        }
    

        public virtual BasicDecimal getSpeed()
        {
        return this.speed;
        }
    

        public virtual void setSpeed(BasicDecimal speed)
        {
        this.speed = speed;
        }
    

        public virtual int32 getDamageI(int32 range)
        {
        return this.getDamage() - ((this.getDissipation() * range) / this.speed.getScaled());
        }
    

        public virtual String[] toStringArray()
        {
        int32 index = 0;
        String[] stringArray = new String[3];
        StringMaker stringBuffer = new StringMaker();
        stringArray[index++] = JR.toString(stringBuffer.append_(WeaponProperties.DAMAGE).appendint(this.getDamage()));
        stringBuffer.delete_(0, stringBuffer.length());
        stringArray[index++] = JR.toString(stringBuffer.append_(WeaponProperties.RANGE).appendint(this.getRange()));
        stringBuffer.delete_(0, stringBuffer.length());
        stringArray[index++] = JR.toString(stringBuffer.append_(WeaponProperties.RELOAD).appendlong(this.getReloadTime()));
        return stringArray;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(WeaponProperties.DAMAGE).appendint(this.getDamage());
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_(WeaponProperties.RANGE).appendint(this.getRange());
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_(WeaponProperties.RELOAD).appendlong(this.getReloadTime());
        return JR.toString(stringBuffer);
        }
    }
}

