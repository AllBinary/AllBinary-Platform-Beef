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

    public class GameOptionsForm : CommandForm
    {
        public MIDPUtil meUtil;

        public void jfields_GameOptionsForm()
        {
            this.meUtil = MIDPUtil.getInstance();
        }
    

        public this(CommandListener commandListener, String title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor) : base(commandListener, title, backgrounBasicColor, foregroundBasicColor)
        {
            this.jfields_GameOptionsForm();
        
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.addConfiguration();
        GameFeatureFormUtil gameFeatureFormUtil = GameFeatureFormUtil.getInstance();
        gameFeatureFormUtil.addChoiceGroup(this, GameFeatureChoiceGroups.getExclusiveInstance().get(), Choice.JStatic.EXCLUSIVE);
        gameFeatureFormUtil.addChoiceGroup(this, GameFeatureChoiceGroups.getMultipleInstance().get(), Choice.JStatic.MULTIPLE);
        this.initCommands(commandListener);
        this.setItemStateListener(new GameFeatureItemStateListener(this));
        this.addTextFieldsIfSimulated();
        }
    

        public virtual void closeClientInformation(AbeClientInformationInterface abeClientInformation)
        {
        base.close();
        this.save(abeClientInformation);
        }
    

        public void addTextFieldsIfSimulated()
        {
        String key = OrientationData.getInstance().ORIENTATION_SENSOR_INPUT;
        ABHashtable hashtable = GameFeatureChoiceGroups.getExclusiveInstance().get();
        if (hashtable != null)
        {
            Object listCanBeNull = hashtable.get(key);
            if (listCanBeNull != null)
            {
                BasicArrayList list = ((BasicArrayList)(Object)(listCanBeNull));
                if (list.contains(SensorFeatureFactory.getInstance().SIMULATED_ORIENTATION_SENSORS))
                {
                    this.addTextFields();
                }
            }
        }
        }
    

        public void addTextFields()
        {
        ABHashtable hashtable = GameConfigurationTextInput.getHashtable();
        int32 size = hashtable.size();
        Object[] objectArray = HashtableUtil.getInstance().getKeysAsArray(hashtable);
        GameConfigurationTextInput gameConfigurationTextInput = null;
        TextField textField = null;
        for (int32 index = 0; index < size; index++)
        {
            gameConfigurationTextInput = ((GameConfigurationTextInput)(Object)(hashtable.get(((Object)(objectArray[index])))));
            textField = new TextField(gameConfigurationTextInput.getLabel(), gameConfigurationTextInput.getText(), 30, TextField.ANY);
            this.meUtil.appendItem(this, textField);
        }
        }
    

        public void addConfiguration()
        {
        String METHOD_NAME = "addConfiguration";
        String NAME = "Name: ";
        BasicArrayList list = GameConfigurationSingleton.getInstance().getOptionsBasicArrayList();
        Command GAUGE_CHANGE = MyCommandsFactory.getInstance().GAUGE_CHANGE;
        StringMaker stringMaker = new StringMaker();
        int32 size = list.size();
        GameConfiguration gameConfiguration = null;
        GameConfigurationGauge gauge = null;
        for (int32 index = 0; index < size; index++)
        {
            gameConfiguration = ((GameConfiguration)(Object)(list.objectArray[index]));
            stringMaker.delete_(0, stringMaker.length());
            this.logUtil.putF(JR.toString(stringMaker.append_(NAME).append_(JR.toString(gameConfiguration))), this, METHOD_NAME);
            gauge = new GameConfigurationGauge(gameConfiguration);
            gauge.setDefaultCommand(GAUGE_CHANGE);
            gauge.setItemCommandListener(new GameFeatureItemCommandListener(this));
            this.meUtil.appendItem(this, gauge);
        }
        }
    

        public override void initCommands(CommandListener cmdListener)
        {
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        this.removeAllCommands();
        this.addCommand(gameCommandsFactory.CLOSE_OPTIONS);
        this.addCommand(gameCommandsFactory.DEFAULT_OPTIONS);
        this.setCommandListener(cmdListener);
        }
    

        public virtual void save(AbeClientInformationInterface abeClientInformation)
        {
        int32 size = this.size();
        LcduiItem item = null;
        for (int32 index = 0; index < size; index++)
        {
            item = this.get(index);
            if ((item is GameConfigurationGauge))
            {
                GameConfigurationUtil.getInstance().update(((GameConfigurationGauge)(Object)(item)));
            }
            else if ((item is TextField))
            {
                GameConfigurationTextInput.update(((TextField)(Object)(item)));
            }
        }
        GameConfigurationUtil.getInstance().updateCompetitionValue();
        ABHashtable hashtable = StdUtil.getInstance().createHashtable();
        GameConfiguration SCALE = GameConfigurationCentral.getInstance().SCALE;
        hashtable.put(SCALE.getName(), JInteger.toString(SCALE.getValue().intValue()));
        KeyValuePersistance keyValuePersistance = GameConfigurationPersistanceSingleton.getInstance();
        keyValuePersistance.clear();
        keyValuePersistance.loadAll(abeClientInformation);
        BasicArrayList list = keyValuePersistance.getIds();
        keyValuePersistance.save(abeClientInformation, hashtable);
        int32 size2 = list.size();
        Object integer = null;
        for (int32 index = 0; index < size2; index++)
        {
            integer = ((Object)(list.objectArray[index]));
            keyValuePersistance.delete_(abeClientInformation, JR.intValue(integer));
        }
        }
    }
}

