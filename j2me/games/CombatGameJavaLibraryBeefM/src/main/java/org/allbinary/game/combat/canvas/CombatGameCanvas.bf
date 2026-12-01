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

    public class CombatGameCanvas : AllBinaryGameCanvas
    {
        public static BasicLayerProcessor[] basicLayerProcessor;

        static this()
        {
            CombatGameCanvas.basicLayerProcessor = new BasicLayerProcessor[0];
        }
    

        public this(CommandListener cmdListener, AllBinaryGameLayerManager gameLayerManager, HighScoresFactoryInterface highScoresFactoryInterface, BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface, bool buffered) : base(cmdListener, gameLayerManager, highScoresFactoryInterface, gameInitializationInterfaceFactoryInterface, buffered)
        {
        
        }
    

        public void CombatGameCanvas_init()
        {
        DestroyEventCircularStaticPool.getInstance().init(this);
        ProgressCanvasFactory.getInstance().addNormalPortion(50, "Destroy Events");
        }
    

        public override void initApp(AbeClientInformationInterface abeClientInformation)
        {
        this.CombatGameCanvas_init();
        base.initApp(abeClientInformation);
        }
    

        public virtual void initConfigurablePortion(int32 portion)
        {
        DestroyedLayerProcessor.init();
        ProgressCanvasFactory.getInstance().addNormalPortion(portion, "Basic Processors");
        Features features = Features.getInstance();
        GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
        if (features.isFeature(gameFeatureFactory.DROPPED_ITEMS) && features.isFeature(gameFeatureFactory.DROPPED_ITEMS_FROM_DEATH))
        {
            CombatGameCanvas.basicLayerProcessor = new BasicLayerProcessor[2];
            CombatGameCanvas.basicLayerProcessor[0] = DestroyedLayerProcessor.getInstance();
            CombatGameCanvas.basicLayerProcessor[1] = DropLayerProcessor.getInstance();
        }
        else
        {
            CombatGameCanvas.basicLayerProcessor = new BasicLayerProcessor[1];
            CombatGameCanvas.basicLayerProcessor[0] = DestroyedLayerProcessor.getInstance();
        }
        }
    

        public override void processPlayingGame()
        {
        base.processPlayingGame();
        for (int32 index = ((int32)CombatGameCanvas.basicLayerProcessor.Count); (--index) >= 0; )
        {
            CombatGameCanvas.basicLayerProcessor[index].process(this.gameLayerManager);
        }
        }
    

        public override void cleanupGame()
        {
        base.cleanupGame();
        for (int32 index = ((int32)CombatGameCanvas.basicLayerProcessor.Count); (--index) >= 0; )
        {
            CombatGameCanvas.basicLayerProcessor[index].getList().clear();
        }
        GroupLayerManagerListener.getInstance().clear();
        GroupLayerManagerListener.getInstance().log();
        DestroyedEventHandler.getInstance().removeAllListeners();
        this.cleanupManager();
        }
    

        public virtual void cleanupManager()
        {
        this.gameLayerManager.cleanup();
        }
    }
}

