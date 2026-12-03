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

    public class GameFeatureItemCommandListener : ItemCommandListener
    {
        public LogUtil logUtil;
        public GameOptionsForm gameOptionsForm;

        public void jfields_GameFeatureItemCommandListener()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(GameOptionsForm gameOptionsForm)
        {
            this.jfields_GameFeatureItemCommandListener();
        this.gameOptionsForm = gameOptionsForm;
        }
    

        public virtual void commandAction(Command command, LcduiItem item)
        {
        {
            String itemLabel = item.getLabel();
            this.logUtil.putF(JR.toString(new StringMaker().append_(CommonLabels.getInstance().ITEM_LABEL).append_(itemLabel)), this, MidletStrings.getInstance().COMMAND_ACTION);
            if ((item is GameConfigurationGauge))
            {
                GameConfigurationUtil.getInstance().change(this.gameOptionsForm, ((GameConfigurationGauge)(Object)(item)));
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, MidletStrings.getInstance().COMMAND_ACTION, e);
        }
        }
    }
}

