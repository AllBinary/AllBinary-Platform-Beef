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

    public class GameInitializationUtil
    {
        public GameInitializedEvent EVENT;
        public static GameInitializationUtil instance;

        static this()
        {
            GameInitializationUtil.instance = new GameInitializationUtil();
        }

        public this()
        {
            this.jfields_GameInitializationUtil();
        }

        public void jfields_GameInitializationUtil()
        {
            this.EVENT = new GameInitializedEvent(this);
        }
    

        public void initDemo(AbeClientInformationInterface abeClientInformation, MyCanvas canvas, BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface)
        {
        MainFeatureFactory mainFeatureFactory = MainFeatureFactory.getInstance();
        if (ChangedGameFeatureListener.getInstance().isChangedFeature(mainFeatureFactory.STATIC))
        {
            GameInitializationInterface gameInitializationInterface = gameInitializationInterfaceFactoryInterface.getInstance();
            Features features = Features.getInstance();
            if (features.isFeature(mainFeatureFactory.LOAD_ALL))
            {
                this.initGame(abeClientInformation, canvas, gameInitializationInterfaceFactoryInterface);
            }
            else if (features.isFeature(mainFeatureFactory.LOAD_ONDEMAND))
            {
                ResourceLoadingLevelFactory resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance();
                gameInitializationInterface.init(abeClientInformation, canvas.getCustomCommandListener(), resourceLoadingLevelFactory.LOAD_EARLY.getLevel());
                this.EVENT.setResourceLoadingLevel(resourceLoadingLevelFactory.LOAD_EARLY);
            }
            else
            {
                { JR.Throw(new JException("No Loading Feature Available")); return; }
            }
            GameInitializedEventHandler.getInstance().fireEvent(this.EVENT);
        }
        }
    

        public void initGame(AbeClientInformationInterface abeClientInformation, MyCanvas canvas, BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface)
        {
        if (ChangedGameFeatureListener.getInstance().isChangedFeature(MainFeatureFactory.getInstance().STATIC))
        {
            GameInitializationInterface gameInitializationInterface = gameInitializationInterfaceFactoryInterface.getInstance();
            ResourceLoadingLevelFactory resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance();
            gameInitializationInterface.init(abeClientInformation, canvas.getCustomCommandListener(), resourceLoadingLevelFactory.LOAD_ALL.getLevel());
            this.EVENT.setResourceLoadingLevel(resourceLoadingLevelFactory.LOAD_ALL);
            GameInitializedEventHandler.getInstance().fireEvent(this.EVENT);
            ChangedGameFeatureListener.getInstance().remove(MainFeatureFactory.getInstance().STATIC);
        }
        }
    

        public static GameInitializationUtil getInstance()
        {
        return GameInitializationUtil.instance;
        }
    }
}

