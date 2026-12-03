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

    public class GameConfigurationUtil
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String GAUGE_UPDATE;
        public String FROM;
        public String TO;
        public int32 COMPETITION_VALUE;
        public static GameConfigurationUtil instance;

        static this()
        {
            GameConfigurationUtil.instance = new GameConfigurationUtil();
        }

        public this()
        {
            this.jfields_GameConfigurationUtil();
        }

        public void jfields_GameConfigurationUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.GAUGE_UPDATE = "Gauge Update: ";
            this.FROM = " from: ";
            this.TO = " to: ";
            this.COMPETITION_VALUE = 1;
        }
    

        public static GameConfigurationUtil getInstance()
        {
        return GameConfigurationUtil.instance;
        }
    

        public virtual void change(GameOptionsForm gameOptionsForm, GameConfigurationGauge gauge)
        {
        this.update(gauge);
        GameConfigurationSingleton gameConfigurationSingleton = GameConfigurationSingleton.getInstance();
        GameConfiguration gameConfiguration = gameConfigurationSingleton.getInstanceByName(gauge.getLabel());
        this.updateChallange(gameOptionsForm, gameConfiguration);
        }
    

        public virtual void update(GameConfigurationGauge gauge)
        {
        GameConfigurationSingleton gameConfigurationSingleton = GameConfigurationSingleton.getInstance();
        GameConfiguration gameConfiguration = gameConfigurationSingleton.getInstanceByName(gauge.getLabel());
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        Object value = smallIntegerSingletonFactory.getAt(gauge.getValue() + gameConfiguration.getMinValue().intValue());
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.GAUGE_UPDATE);
        stringBuffer.append_(gameConfiguration.getName());
        stringBuffer.append_(this.FROM);
        stringBuffer.appendint(gameConfiguration.getValue().intValue());
        stringBuffer.append_(this.TO);
        stringBuffer.appendint(JR.intValue(value));
        this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.UPDATE);
        gameConfiguration.setValue(value);
        }
    

        public virtual void setDefault(GameConfigurationGauge gauge)
        {
        GameConfigurationSingleton gameConfigurationSingleton = GameConfigurationSingleton.getInstance();
        GameConfiguration gameConfiguration = gameConfigurationSingleton.getInstanceByName(gauge.getLabel());
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Gauge Default: ");
        stringBuffer.append_(gameConfiguration.getName());
        stringBuffer.append_(this.TO);
        stringBuffer.appendint(gameConfiguration.getDefaultValue().intValue());
        this.logUtil.putF(JR.toString(stringBuffer), this, "setDefault");
        gauge.setValue(gameConfiguration.getDefaultValue().intValue() - gameConfiguration.getMinValue().intValue());
        gameConfiguration.setValue(gameConfiguration.getDefaultValue());
        }
    

        public virtual void updateChallange(GameOptionsForm gameOptionsForm, GameConfiguration gameConfiguration)
        {
        GameConfigurationSingleton gameConfigurationSingleton = GameConfigurationSingleton.getInstance();
        GameConfigurationCentral gameConfigurationCentral = GameConfigurationCentral.getInstance();
        if (JR.same(gameConfiguration, gameConfigurationCentral.CHALLENGE_LEVEL))
        {
            this.logUtil.putF(this.commonStrings.START, this, "updateChallange");
            gameConfigurationCentral.COLLIDE_DAMAGE.setValue(gameConfiguration.getValue());
            gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.setValue(gameConfiguration.getValue());
            gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.setValue(gameConfiguration.getValue());
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setValue(gameConfiguration.getValue());
            int32 size = gameOptionsForm.size();
            for (int32 index = 0; index < size; index++)
            {
                LcduiItem item = gameOptionsForm.get(index);
                if ((item is GameConfigurationGauge))
                {
                    GameConfigurationGauge gauge = ((GameConfigurationGauge)(Object)(item));
                    String name = item.getLabel();
                    GameConfiguration nextGameConfiguration = gameConfigurationSingleton.getInstanceByName(name);
                    if (JR.same(nextGameConfiguration, gameConfigurationCentral.COLLIDE_DAMAGE))
                    {
                        gauge.setValue(gameConfigurationCentral.COLLIDE_DAMAGE.getValue().intValue() - gameConfiguration.getMinValue().intValue());
                    }
                    else if (JR.same(nextGameConfiguration, gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL))
                    {
                        gauge.setValue(gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue().intValue() - gameConfiguration.getMinValue().intValue());
                    }
                    else if (JR.same(nextGameConfiguration, gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL))
                    {
                        gauge.setValue(gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue().intValue() - gameConfiguration.getMinValue().intValue());
                    }
                    else if (JR.same(nextGameConfiguration, gameConfigurationCentral.SPEED_CHALLENGE_LEVEL))
                    {
                        gauge.setValue(gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue().intValue() - gameConfiguration.getMinValue().intValue());
                    }
                }
            }
        }
        }
    

        public virtual void updateCompetitionValue()
        {
        this.logUtil.putF(this.commonStrings.START, this, "updateCompetitionValue");
        GameConfigurationCentral gameConfigurationCentral = GameConfigurationCentral.getInstance();
        this.COMPETITION_VALUE = ((gameConfigurationCentral.COLLIDE_DAMAGE.getValue().intValue() + gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue().intValue()) + gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue().intValue()) + gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue().intValue();
        this.COMPETITION_VALUE = (this.COMPETITION_VALUE >> 2);
        }
    

        public virtual int32 getCompetitionValue()
        {
        return this.COMPETITION_VALUE;
        }
    }
}

