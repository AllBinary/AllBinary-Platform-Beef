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

    public class GameFeatureUtil
    {
        public LogUtil logUtil;
        public TsUtil tsUtil;
        public EnumerationUtil enumerationUtil;
        public String ON_GAME_FEATURE_CHANGE;
        public String GAME_FEATURE_CHANGED;
        public static GameFeatureUtil instance;

        static this()
        {
            GameFeatureUtil.instance = new GameFeatureUtil();
        }

        public this()
        {
            this.jfields_GameFeatureUtil();
        }

        public void jfields_GameFeatureUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.tsUtil = TsUtil.getInstance();
            this.enumerationUtil = EnumerationUtil.getInstance();
            this.ON_GAME_FEATURE_CHANGE = "onGameFeatureChange";
            this.GAME_FEATURE_CHANGED = "Game Feature Changed: ";
        }
    

        public static GameFeatureUtil getInstance()
        {
        return GameFeatureUtil.instance;
        }
    

        public virtual void setDefault(ChoiceGroup choiceGroup)
        {
        StringMaker stringBuffer = new StringMaker();
        String METHOD_NAME = "setDefault";
        String SELECTED_ARRAY_RETURN = "selectedArray_return[";
        String SELECTED_SEP = "] = ";
        bool[] selectedArray_return = new bool[choiceGroup.size()];
        int32 total = choiceGroup.getSelectedFlags(selectedArray_return);
        stringBuffer.append_("Multiple Total Choices: ");
        stringBuffer.appendint(total);
        this.logUtil.putF(JR.toString(stringBuffer), this, METHOD_NAME);
        Features features = Features.getInstance();
        for (int32 index = 0; index < ((int32)selectedArray_return.Count); index++)
        {
            bool isSelected = selectedArray_return[index];
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_(SELECTED_ARRAY_RETURN);
            stringBuffer.appendint(index);
            stringBuffer.append_(SELECTED_SEP);
            stringBuffer.appendboolean(isSelected);
            this.logUtil.putF(JR.toString(stringBuffer), this, METHOD_NAME);
            String selectedChoiceLabel = choiceGroup.getString(index);
            Feature gameFeature = Feature.getInstance(selectedChoiceLabel);
            if (features.isDefault(gameFeature))
            {
                features.add(gameFeature);
                choiceGroup.setSelectedIndex(index, true);
            }
            else
            {
                features.remove(gameFeature);
                choiceGroup.setSelectedIndex(index, false);
            }
        }
        }
    

        public virtual void updateMultiple(ChoiceGroup choiceGroup)
        {
        StringMaker stringBuffer = new StringMaker();
        String METHOD_NAME = "updateMultiple";
        String SELECTED_ARRAY_RETURN = "selectedArray_return[";
        String SELECTED_SEP = "] = ";
        bool[] selectedArray_return = new bool[choiceGroup.size()];
        int32 total = choiceGroup.getSelectedFlags(selectedArray_return);
        stringBuffer.append_("Multiple Total Choices: ");
        stringBuffer.appendint(total);
        this.logUtil.putF(JR.toString(stringBuffer), this, METHOD_NAME);
        Features features = Features.getInstance();
        for (int32 index = 0; index < ((int32)selectedArray_return.Count); index++)
        {
            bool isSelected = selectedArray_return[index];
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_(SELECTED_ARRAY_RETURN);
            stringBuffer.appendint(index);
            stringBuffer.append_(SELECTED_SEP);
            stringBuffer.appendboolean(isSelected);
            this.logUtil.putF(JR.toString(stringBuffer), this, METHOD_NAME);
            String selectedChoiceLabel = choiceGroup.getString(index);
            Feature gameFeature = Feature.getInstance(selectedChoiceLabel);
            if ((!(isSelected)) && features.isFeature(gameFeature))
            {
                features.remove(gameFeature);
            }
            else if (isSelected && (!(features.isFeature(gameFeature))))
            {
                features.add(gameFeature);
            }
        }
        }
    

        public virtual void updateExclusiveForChoiceGroup(ChoiceGroup choiceGroup)
        {
        StringMaker stringBuffer = new StringMaker();
        String METHOD_NAME = "updateExclusive";
        String SELECTED_ARRAY_RETURN = "selectedArray_return[";
        String SELECTED_SEP = "] = ";
        bool[] selectedArray_return = new bool[choiceGroup.size()];
        int32 total = choiceGroup.getSelectedFlags(selectedArray_return);
        stringBuffer.append_("Exclusive Total Choices: 1==");
        stringBuffer.appendint(total);
        this.logUtil.putF(JR.toString(stringBuffer), this, METHOD_NAME);
        for (int32 index = 0; index < ((int32)selectedArray_return.Count); index++)
        {
            bool isSelected = selectedArray_return[index];
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_(SELECTED_ARRAY_RETURN);
            stringBuffer.appendint(index);
            stringBuffer.append_(SELECTED_SEP);
            stringBuffer.appendboolean(isSelected);
            this.logUtil.putF(JR.toString(stringBuffer), this, METHOD_NAME);
            if (isSelected)
            {
                String selectedChoiceLabel = choiceGroup.getString(index);
                this.updateExclusive(selectedChoiceLabel);
            }
        }
        }
    

        public virtual bool isExclusive(String itemLabel)
        {
        Enumeration enumeration = GameFeatureChoiceGroups.getExclusiveInstance().get().keys();
        String name = null;
        while (this.enumerationUtil.hasMoreElements(enumeration))
        {
            name = ((String)(Object)(this.enumerationUtil.nextElement(enumeration)));
            if (this.tsUtil.compareTo(itemLabel, name) == 0)
            {
                return true;
            }
        }
        return false;
        }
    

        public void updateExclusive(String selectedChoiceLabel)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(CommonLabels.getInstance().ITEM_LABEL).append_(selectedChoiceLabel)), this, "updateExclusive");
        Feature gameFeature = Feature.getInstance(selectedChoiceLabel);
        ABHashtable hashtable = GameFeatureChoiceGroups.getExclusiveInstance().get();
        Object[] objectArray = HashtableUtil.getInstance().getKeysAsArray(hashtable);
        BasicArrayList basicArrayList = null;
        Object anyType = null;
        int32 size = ((int32)objectArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            anyType = ((Object)(objectArray[index]));
            basicArrayList = ((BasicArrayList)(Object)(hashtable.get(anyType)));
            this.updateExclusiveList(gameFeature, basicArrayList);
        }
        }
    

        public virtual void updateExclusiveList(Feature gameFeature, BasicArrayList list)
        {
        if (list.contains(gameFeature))
        {
            Features features = Features.getInstance();
            int32 addIndex = list.indexOf(gameFeature);
            int32 size = list.size();
            for (int32 index = 0; index < size; index++)
            {
                if (addIndex != index)
                {
                    features.remove(((Feature)(Object)(list.objectArray[index])));
                }
                else
                {
                    features.add(((Feature)(Object)(list.objectArray[index])));
                }
            }
        }
        }
    }
}

