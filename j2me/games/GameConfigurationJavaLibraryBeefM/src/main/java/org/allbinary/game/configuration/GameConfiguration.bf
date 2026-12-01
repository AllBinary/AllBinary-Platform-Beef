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

    public class GameConfiguration
    {
        public String name;
        public Object defaultValue;
        public Object value;
        public Object minValue;
        public Object maxValue;
        public Object modifiable;
        public static Object MIN_VALUE;

        static this()
        {
            GameConfiguration.MIN_VALUE = JR.boxInteger(JInteger.MIN_VALUE);
        }

        public void jfields_GameConfiguration()
        {
            this.name = StringUtil.getInstance().EMPTY_STRING;
            this.defaultValue = SmallIntegerSingletonFactory.getInstance().getAt(0);
            this.value = GameConfiguration.MIN_VALUE;
            this.minValue = this.defaultValue;
            this.maxValue = this.defaultValue;
            this.modifiable = BooleanFactory.getInstance().TRUE;
        }
    

        public this(String name, Object defaultValue, Object minValue, Object maxValue)
        {
            this.jfields_GameConfiguration();
        this.setName(name);
        this.setDefaultValue(defaultValue);
        this.value = this.getDefaultValue();
        this.setMinValue(minValue);
        this.setMaxValue(maxValue);
        GameConfigurationSingleton.getInstance().getHashtable().put(this.getName(), this);
        }
    

        public virtual void setValue(Object value)
        {
        if (!JR.same(this.value, value))
        {
            Object oldValue = this.value;
            this.value = value;
            GameFeatureEventHandler.getInstance().fireEvent(new GameFeatureEvent(this, JR.toString(new StringMaker().append_(this.name).append_(" value: from: ").appendint(JR.intValue(oldValue)).append_(" to ").appendint(JR.intValue(this.value)))));
        }
        }
    

        public virtual Object getValue()
        {
        return this.value;
        }
    

        public virtual void setMaxValue(Object maxValue)
        {
        this.maxValue = maxValue;
        }
    

        public virtual Object getMaxValue()
        {
        return this.maxValue;
        }
    

        public virtual void setMinValue(Object minValue)
        {
        this.minValue = minValue;
        }
    

        public virtual Object getMinValue()
        {
        return this.minValue;
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void setDefaultValue(Object defaultValue)
        {
        this.defaultValue = defaultValue;
        }
    

        public virtual Object getDefaultValue()
        {
        return this.defaultValue;
        }
    

        public virtual void setDefault()
        {
        this.setValue(this.getDefaultValue());
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Name: ");
        stringBuffer.append_(this.name);
        stringBuffer.append_(" Min: ");
        stringBuffer.appendint(JR.intValue(this.getMinValue()));
        stringBuffer.append_(" Max: ");
        stringBuffer.appendint(JR.intValue(this.getMaxValue()));
        stringBuffer.append_(" Value: ");
        stringBuffer.appendint(JR.intValue(this.getValue()));
        stringBuffer.append_(" Default: ");
        stringBuffer.appendint(JR.intValue(this.getDefaultValue()));
        stringBuffer.append_(" Modifiable: ");
        stringBuffer.appendboolean(JR.booleanValue(this.isModifiable()));
        return JR.toString(stringBuffer);
        }
    

        public virtual void setModifiable(Object modifiable)
        {
        this.modifiable = modifiable;
        }
    

        public virtual Object isModifiable()
        {
        return this.modifiable;
        }
    }
}

