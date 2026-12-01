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

    public class BaseChangedGameFeatureListener : GameFeatureListenerInterface
    {
        public LogUtil logUtil;
        public GameFeatureUtil gameFeatureUtil;
        public BasicArrayList list;
        public bool changed;

        public this()
        {
            this.jfields_BaseChangedGameFeatureListener();
        }

        public void jfields_BaseChangedGameFeatureListener()
        {
            this.logUtil = LogUtil.getInstance();
            this.gameFeatureUtil = GameFeatureUtil.getInstance();
            this.list = new BasicArrayListD();
            this.changed = true;
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(CommonStrings.getInstance().NOT_IMPLEMENTED, this);
        }
    

        public virtual void onGameFeatureChange(GameFeatureEvent gameFeatureEvent)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(this.gameFeatureUtil.GAME_FEATURE_CHANGED).append_(gameFeatureEvent.getWhatChanged())), this, this.gameFeatureUtil.ON_GAME_FEATURE_CHANGE);
        this.list.add(gameFeatureEvent.getGameOption());
        this.setChanged(true);
        }
    

        public virtual void add(Feature gameFeature)
        {
        this.list.add(gameFeature);
        }
    

        public virtual void remove(Feature gameFeature)
        {
        this.list.remove(gameFeature);
        }
    

        public virtual void setChanged(bool initialized)
        {
        this.changed = initialized;
        if (!(this.isChanged()))
        {
            this.list.clear();
        }
        }
    

        public virtual bool isChangedFeature(Feature gameFeature)
        {
        bool isChanged = this.list.contains(gameFeature);
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("GameFeature: ");
        stringBuffer.append_(StringUtil.getInstance().toString(gameFeature));
        stringBuffer.append_(" isFeature: ");
        stringBuffer.appendboolean(Features.getInstance().isFeature(gameFeature));
        stringBuffer.append_(" isChanged: ");
        stringBuffer.appendboolean(isChanged);
        this.logUtil.putF(JR.toString(stringBuffer), this, "isChanged");
        return isChanged;
        }
    

        public virtual bool isChanged()
        {
        return this.changed;
        }
    }
}

