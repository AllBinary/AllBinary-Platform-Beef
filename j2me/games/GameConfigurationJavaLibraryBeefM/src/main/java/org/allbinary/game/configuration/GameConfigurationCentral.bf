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

    public class GameConfigurationCentral
    {
        public LogUtil logUtil;
        public GameConfiguration SCALE;
        public GameConfiguration ORIENTATION;
        public GameConfiguration SENSOR_UPDATE_RATE;
        public GameConfiguration VIBRATION;
        public GameConfiguration CHALLENGE_LEVEL;
        public GameConfiguration COLLIDE_DAMAGE;
        public GameConfiguration DURABILITY_CHALLENGE_LEVEL;
        public GameConfiguration SPEED_CHALLENGE_LEVEL;
        public GameConfiguration ATTACK_CHALLENGE_LEVEL;
        public GameConfiguration CONTROL_LEVEL;
        public GameConfiguration PLAYER_INPUT_WAIT;
        public GameConfiguration SPEED;
        public GameConfiguration SOUND_VOLUME;
        public GameConfiguration MAX_GAME_OBJECTS;
        public GameConfiguration MAX_LAYERS;
        public int32 gameControlFidelity;
        public static Object SINGLETON;

        static this()
        {
            GameConfigurationCentral.SINGLETON = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_GameConfigurationCentral()
        {
            this.logUtil = LogUtil.getInstance();
            this.gameControlFidelity = 36;
        }
    

        public static GameConfigurationCentral getInstance()
        {
        if (JR.same(GameConfigurationCentral.SINGLETON, NullUtil.getInstance().NULL_OBJECT))
        {
            GameConfigurationCentral.SINGLETON = new GameConfigurationCentral();
        }
        return ((GameConfigurationCentral)(Object)(GameConfigurationCentral.SINGLETON));
        }
    

        public this()
        {
            this.jfields_GameConfigurationCentral();
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.SCALE = new GameConfiguration("Scale", smallIntegerSingletonFactory.getAt(2), smallIntegerSingletonFactory.getAt(2), smallIntegerSingletonFactory.getAt(3));
        this.ORIENTATION = new GameConfiguration("Orientation", smallIntegerSingletonFactory.getAt(0), smallIntegerSingletonFactory.getAt(0), smallIntegerSingletonFactory.getAt(8));
        this.SENSOR_UPDATE_RATE = new GameConfiguration("Sensor Update Rate", smallIntegerSingletonFactory.getAt(0), smallIntegerSingletonFactory.getAt(0), smallIntegerSingletonFactory.getAt(3));
        this.VIBRATION = new GameConfiguration("Vibration", smallIntegerSingletonFactory.getAt(0), smallIntegerSingletonFactory.getAt(0), smallIntegerSingletonFactory.getAt(3));
        this.CHALLENGE_LEVEL = new GameConfiguration("Global Challenge Level", smallIntegerSingletonFactory.getAt(3), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.COLLIDE_DAMAGE = new GameConfiguration("Collide Damage Challenge Level", smallIntegerSingletonFactory.getAt(3), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.DURABILITY_CHALLENGE_LEVEL = new GameConfiguration("Enemy Durability Challenge Level", smallIntegerSingletonFactory.getAt(3), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.SPEED_CHALLENGE_LEVEL = new GameConfiguration("Enemy Speed Challenge Level", smallIntegerSingletonFactory.getAt(3), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.ATTACK_CHALLENGE_LEVEL = new GameConfiguration("Enemy Attack Challenge Level", smallIntegerSingletonFactory.getAt(3), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.CONTROL_LEVEL = new GameConfiguration("Control Fidelity", smallIntegerSingletonFactory.getAt(5), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.PLAYER_INPUT_WAIT = new GameConfiguration("Input Wait", smallIntegerSingletonFactory.getAt(5), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.SPEED = new GameConfiguration("Game Speed (Device Specific)", smallIntegerSingletonFactory.getAt(5), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(10));
        this.SOUND_VOLUME = new GameConfiguration("Sound Volume", smallIntegerSingletonFactory.getAt(6), smallIntegerSingletonFactory.getAt(0), smallIntegerSingletonFactory.getAt(10));
        this.MAX_GAME_OBJECTS = new GameConfiguration("Max Game Objects", smallIntegerSingletonFactory.getAt(20), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(50));
        this.MAX_LAYERS = new GameConfiguration("Max Layers", smallIntegerSingletonFactory.getAt(20), smallIntegerSingletonFactory.getAt(1), smallIntegerSingletonFactory.getAt(50));
        }
    

        public virtual void load(AbeClientInformationInterface abeClientInformation)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        {
            SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
            KeyValuePersistance keyValuePersistance = GameConfigurationPersistanceSingleton.getInstance();
            keyValuePersistance.clear();
            keyValuePersistance.loadAll(abeClientInformation);
            BasicArrayList list = keyValuePersistance.getIds();
            if (list.size() > 0)
            {
                ABHashtable hashtable = keyValuePersistance.get(0);
                Object anyType = ((Object)(this.SCALE.getName()));
                String value = ((String)(Object)(hashtable.get(anyType)));
                this.SCALE.setValue(smallIntegerSingletonFactory.getAt(JInteger.valueOf(value).intValue()));
            }
            else
            {
                this.logUtil.putF("No Game Configuration To Load", this, commonStrings.LOAD);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.LOAD, e);
        }
        }
    

        public virtual void setGameControlFidelity(int32 gameControlFidelity)
        {
        this.gameControlFidelity = gameControlFidelity;
        }
    

        public virtual int32 getGameControlFidelity()
        {
        return this.gameControlFidelity;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonStrings = CommonSeps.getInstance();
        stringBuffer.append_(commonStrings.COMMA_SEP);
        stringBuffer.append_(this.SCALE.getName());
        stringBuffer.append_(commonStrings.EQUALS);
        stringBuffer.appendint(this.SCALE.getValue().intValue());
        stringBuffer.append_(commonStrings.COMMA_SEP);
        stringBuffer.append_(this.ORIENTATION.getName());
        stringBuffer.append_(commonStrings.EQUALS);
        stringBuffer.appendint(this.ORIENTATION.getValue().intValue());
        stringBuffer.append_(commonStrings.COMMA_SEP);
        stringBuffer.append_(this.SENSOR_UPDATE_RATE.getName());
        stringBuffer.append_(commonStrings.EQUALS);
        stringBuffer.appendint(this.SENSOR_UPDATE_RATE.getValue().intValue());
        stringBuffer.append_(commonStrings.COMMA_SEP);
        stringBuffer.append_(this.VIBRATION.getName());
        stringBuffer.append_(commonStrings.EQUALS);
        stringBuffer.appendint(this.VIBRATION.getValue().intValue());
        stringBuffer.append_(commonStrings.COMMA_SEP);
        stringBuffer.append_(this.CHALLENGE_LEVEL.getName());
        stringBuffer.append_(commonStrings.EQUALS);
        stringBuffer.appendint(this.CHALLENGE_LEVEL.getValue().intValue());
        stringBuffer.append_(commonStrings.COMMA_SEP);
        stringBuffer.append_(this.COLLIDE_DAMAGE.getName());
        stringBuffer.append_(commonStrings.EQUALS);
        stringBuffer.appendint(this.COLLIDE_DAMAGE.getValue().intValue());
        stringBuffer.append_(commonStrings.COMMA_SEP);
        stringBuffer.append_(this.DURABILITY_CHALLENGE_LEVEL.getName());
        stringBuffer.append_(commonStrings.EQUALS);
        stringBuffer.appendint(this.DURABILITY_CHALLENGE_LEVEL.getValue().intValue());
        stringBuffer.append_(commonStrings.COMMA_SEP);
        stringBuffer.append_(this.SPEED_CHALLENGE_LEVEL.getName());
        stringBuffer.append_(commonStrings.EQUALS);
        stringBuffer.appendint(this.SPEED_CHALLENGE_LEVEL.getValue().intValue());
        stringBuffer.append_(commonStrings.COMMA_SEP);
        stringBuffer.append_(this.ATTACK_CHALLENGE_LEVEL.getName());
        stringBuffer.append_(commonStrings.EQUALS);
        stringBuffer.appendint(this.ATTACK_CHALLENGE_LEVEL.getValue().intValue());
        stringBuffer.append_(commonStrings.COMMA_SEP);
        stringBuffer.append_(this.CONTROL_LEVEL.getName());
        stringBuffer.append_(commonStrings.EQUALS);
        stringBuffer.appendint(this.CONTROL_LEVEL.getValue().intValue());
        stringBuffer.append_(commonStrings.COMMA_SEP);
        stringBuffer.append_(this.SPEED.getName());
        stringBuffer.append_(commonStrings.EQUALS);
        stringBuffer.appendint(this.SPEED.getValue().intValue());
        stringBuffer.append_(commonStrings.COMMA_SEP);
        stringBuffer.append_(this.MAX_GAME_OBJECTS.getName());
        stringBuffer.append_(commonStrings.EQUALS);
        stringBuffer.appendint(this.MAX_GAME_OBJECTS.getValue().intValue());
        stringBuffer.append_(commonStrings.COMMA_SEP);
        stringBuffer.append_(this.MAX_LAYERS.getName());
        stringBuffer.append_(commonStrings.EQUALS);
        stringBuffer.appendint(this.MAX_LAYERS.getValue().intValue());
        return JR.toString(stringBuffer);
        }
    }
}

