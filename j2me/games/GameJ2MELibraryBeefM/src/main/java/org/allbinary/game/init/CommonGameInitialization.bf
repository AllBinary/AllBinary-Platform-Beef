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

    public class CommonGameInitialization : BaseGameInitialization
    {
        public CommonStrings commonStrings;

        public void jfields_CommonGameInitialization()
        {
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(ResourceInitialization[] resourceInitializationArray, int32 portion) : base(resourceInitializationArray, portion)
        {
            this.jfields_CommonGameInitialization();
        
        }
    

        public override void init(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, int32 level)
        {
        base.init(abeClientInformation, commandListener, level);
        ResourceLoadingLevelFactory resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance();
        if ((!(this.isGameInitialized())) && (level == resourceLoadingLevelFactory.LOAD_ALL.getLevel()))
        {
            this.setGameInitialized(true);
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            SmallIntegerSingletonFactory.getInstance().init();
            progressCanvas.addNormalPortion(50, "Integers");
            PointFactory.getInstance().init();
            progressCanvas.addNormalPortion(50, "Points");
            AngleFactory.getInstance();
            progressCanvas.addNormalPortion(50, "Angles");
            this.initGame();
            this.resourceInitializationArray[this.GAME_RESOURCES].init();
        }
        base.resourceInitialization(level);
        }
    

        public virtual void initGame()
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    }
}

