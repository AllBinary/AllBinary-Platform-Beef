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

    public class GameFeatureItemStateListener : ItemStateListener
    {
        public LogUtil logUtil;
        public GameOptionsForm gameOptionsForm;
        public static BasicArrayList toggleList;

        static this()
        {
            GameFeatureItemStateListener.toggleList = new BasicArrayListD();
        }

        public void jfields_GameFeatureItemStateListener()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(GameOptionsForm gameOptionsForm)
        {
            this.jfields_GameFeatureItemStateListener();
        this.gameOptionsForm = gameOptionsForm;
        GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
        GameFeatureItemStateListener.add(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR);
        GameFeatureItemStateListener.add(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR);
        GameFeatureItemStateListener.add(gameFeatureFactory.DAMAGE_FLOATERS);
        GameFeatureItemStateListener.add(gameFeatureFactory.DROPPED_ITEMS);
        GameFeatureItemStateListener.add(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR);
        GameFeatureItemStateListener.add(gameFeatureFactory.HEALTH_BARS);
        GameFeatureItemStateListener.add(gameFeatureFactory.SOUND);
        GameFeatureItemStateListener.add(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR);
        }
    

        public static void add(GameFeature gameFeature)
        {
        if (!(GameFeatureItemStateListener.toggleList.contains(gameFeature)))
        {
            GameFeatureItemStateListener.toggleList.add(gameFeature);
        }
        }
    

        public virtual void itemStateChanged(LcduiItem item)
        {
        {
            String itemLabel = item.getLabel();
            this.logUtil.putF(JR.toString(new StringMaker().append_(CommonLabels.getInstance().ITEM_LABEL).append_(itemLabel)), this, "itemStateChanged");
            if ((item is GameConfigurationGauge))
            {
                GameConfigurationUtil.getInstance().change(this.gameOptionsForm, ((GameConfigurationGauge)(Object)(item)));
            }
            else if ((item is ChoiceGroup))
            {
                GameFeatureUtil gameFeatureUtil = GameFeatureUtil.getInstance();
                if (gameFeatureUtil.isExclusive(itemLabel))
                {
                    gameFeatureUtil.updateExclusiveForChoiceGroup(((ChoiceGroup)(Object)(item)));
                }
                else
                {
                    gameFeatureUtil.updateMultiple(((ChoiceGroup)(Object)(item)));
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "itemStateChanged", e);
        }
        }
    }
}

