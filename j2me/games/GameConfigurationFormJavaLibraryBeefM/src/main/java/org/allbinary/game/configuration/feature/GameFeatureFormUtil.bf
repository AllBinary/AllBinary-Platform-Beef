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

    public class GameFeatureFormUtil
    {
        public LogUtil logUtil;
        public MIDPUtil meUtil;
        public static GameFeatureFormUtil instance;

        static this()
        {
            GameFeatureFormUtil.instance = new GameFeatureFormUtil();
        }

        public this()
        {
            this.jfields_GameFeatureFormUtil();
        }

        public void jfields_GameFeatureFormUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.meUtil = MIDPUtil.getInstance();
        }
    

        public static GameFeatureFormUtil getInstance()
        {
        return GameFeatureFormUtil.instance;
        }
    

        public virtual ChoiceGroup getChoiceGroup(ABHashtable hashtable, String name, int32 option)
        {
        StringMaker stringMaker = new StringMaker();
        ChoiceGroup choiceGroup = new ChoiceGroup(name, option, StringUtil.getInstance().getArrayInstance(), NullImage.NULL_IMAGE_ARRAY);
        BasicArrayList list = ((BasicArrayList)(Object)(hashtable.get(((Object)(name)))));
        Features features = Features.getInstance();
        String ADD_CHOICE = ": Adding Choice: ";
        String GET_CHOICE_GROUP = "getChoiceGroup";
        int32 size = list.size();
        for (int32 index = 0; index < size; index++)
        {
            Feature gameFeature = ((Feature)(Object)(list.objectArray[index]));
            stringMaker.delete_(0, stringMaker.length());
            this.logUtil.putF(JR.toString(stringMaker.append_(name).append_(ADD_CHOICE).append_(JR.toString(gameFeature))), this, GET_CHOICE_GROUP);
            choiceGroup.append_(JR.toString(gameFeature), NullImage.NULL_IMAGE);
            if (features.isFeature(gameFeature))
            {
                choiceGroup.setSelectedIndex(index, true);
            }
        }
        return choiceGroup;
        }
    

        public virtual void addChoiceGroup(CommandForm form, ABHashtable hashtable, int32 option)
        {
        StringMaker stringMaker = new StringMaker();
        String ADDING_CHOICE_GROUP = "Adding Choice Group: ";
        String ADD_CHOICE_GROUP = "addChoiceGroup";
        int32 size = hashtable.size();
        Object[] objectArray = HashtableUtil.getInstance().getKeysAsArray(hashtable);
        String name = null;
        for (int32 index = 0; index < size; index++)
        {
            name = ((String)(Object)(objectArray[index]));
            stringMaker.delete_(0, stringMaker.length());
            this.logUtil.putF(JR.toString(stringMaker.append_(ADDING_CHOICE_GROUP).append_(name)), this, ADD_CHOICE_GROUP);
            this.meUtil.appendItem(form, this.getChoiceGroup(hashtable, name, option));
        }
        }
    

        public virtual void setDefault(CommandForm form)
        {
        int32 size = form.size();
        for (int32 index = 0; index < size; index++)
        {
            LcduiItem item = form.get(index);
            if ((item is GameConfigurationGauge))
            {
                GameConfigurationUtil.getInstance().setDefault(((GameConfigurationGauge)(Object)(item)));
            }
            else if ((item is ChoiceGroup))
            {
                GameFeatureUtil.getInstance().setDefault(((ChoiceGroup)(Object)(item)));
            }
        }
        }
    }
}

