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

    public class Features
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public BasicArrayList list;
        public BasicArrayList defaultList;
        public static Object SINGLETON;

        static this()
        {
            Features.SINGLETON = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_Features()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public static Features getInstance()
        {
        if (JR.same(Features.SINGLETON, NullUtil.getInstance().NULL_OBJECT))
        {
            Features.SINGLETON = new Features();
        }
        return ((Features)(Object)(Features.SINGLETON));
        }
    

        public this()
        {
            this.jfields_Features();
        this.list = new BasicArrayListD();
        this.defaultList = new BasicArrayListD();
        this.init();
        }
    

        public virtual void addDefault(Feature gameFeature)
        {
        this.add(gameFeature);
        if (!(this.defaultList.contains(gameFeature)))
        {
            this.defaultList.add(gameFeature);
        }
        }
    

        public virtual void add(Feature gameFeature)
        {
        if (!(this.list.contains(gameFeature)))
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_(CommonLabels.getInstance().START_LABEL).append_(JR.toString(gameFeature))), this, this.commonStrings.ADD);
            this.list.add(gameFeature);
            GameFeatureEventHandler.getInstance().fireEvent(new GameFeatureEvent(gameFeature, JR.toString(gameFeature)));
        }
        }
    

        public virtual void removeDefault(Feature gameFeature)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(CommonLabels.getInstance().START_LABEL).append_(JR.toString(gameFeature))), this, "removeDefault");
        this.remove(gameFeature);
        this.defaultList.remove(gameFeature);
        }
    

        public virtual void remove(Feature gameFeature)
        {
        if (this.list.contains(gameFeature))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.REMOVE);
            this.list.remove(gameFeature);
            GameFeatureEventHandler.getInstance().fireEvent(new GameFeatureEvent(gameFeature, JR.toString(gameFeature)));
        }
        }
    

        public void init()
        {
        {
            GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
            InputFeatureFactory inputFeatureFactory = InputFeatureFactory.getInstance();
            SensorFeatureFactory sensorFeatureFactory = SensorFeatureFactory.getInstance();
            TouchFeatureFactory touchFeatureFactory = TouchFeatureFactory.getInstance();
            this.addDefault(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR);
            this.addDefault(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR);
            this.addDefault(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR);
            this.addDefault(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR);
            this.addDefault(inputFeatureFactory.MULTI_KEY_PRESS);
            this.addDefault(inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES);
            this.addDefault(gameFeatureFactory.SCREEN_SHAKE);
            this.addDefault(gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION);
            GenericOperatingSystem operatingSystemInterface = OperatingSystemFactory.getInstance().getOperatingSystemInstance();
            if (operatingSystemInterface.isOverScan())
            {
                this.addDefault(sensorFeatureFactory.NO_ORIENTATION);
                this.addDefault(touchFeatureFactory.HIDE_SCREEN_BUTTONS);
            }
            else
            {
                this.addDefault(sensorFeatureFactory.ORIENTATION_SENSORS);
                this.addDefault(touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS);
            }
            this.addDefault(touchFeatureFactory.TOUCH_ENABLED);
            this.addDefault(MainFeatureFactory.getInstance().FULL_SCREEN);
            this.addDefault(MainFeatureFactory.getInstance().LOAD_ONDEMAND);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
        }
        }
    

        public virtual bool isDefault(Feature gameFeature)
        {
        return this.defaultList.contains(gameFeature);
        }
    

        public virtual bool isFeature(Feature gameFeature)
        {
        return this.list.contains(gameFeature);
        }
    

        public virtual void toggle(Feature gameFeature)
        {
        if (this.isFeature(gameFeature))
        {
            this.remove(gameFeature);
        }
        else
        {
            this.add(gameFeature);
        }
        }
    }
}

