// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class BaseGameBehavior : DemoGameBehavior
    {
        public static BaseGameBehavior instanceC;

        static this()
        {
            BaseGameBehavior.instanceC = new BaseGameBehavior();
        }

        public this()
        {
        }
    

        public static DemoGameBehavior getInstance()
        {
        return BaseGameBehavior.instanceC;
        }
    

        public override void init()
        {
        GameAdState gameAdState = GameAdStateFactory.getInstance().getCurrentInstance();
        gameAdState.playingAdState();
        }
    

        public override void pause(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        Features features = Features.getInstance();
        if (features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL_AS_GAME_THREAD))
        {
            CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
            currentDisplayableFactory.setRunnable(allBinaryGameCanvas.gamePauseRunnable);
        }
        }
    

        public override void unPause(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        if (Features.getInstance().isDefault(OpenGLFeatureFactory.getInstance().OPENGL_AS_GAME_THREAD))
        {
            CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
            currentDisplayableFactory.setRunnable(allBinaryGameCanvas.gameRunnable);
            currentDisplayableFactory.setDisplayable(allBinaryGameCanvas);
        }
        }
    

        public override void updateTouch(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        allBinaryGameCanvas.updateTouch2();
        }
    

        public override void updateScreenButtonPaintable(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        allBinaryGameCanvas.updateScreenButtonPaintable2();
        }
    

        public override void setGameState(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        allBinaryGameCanvas.updateGameState();
        }
    

        public override void removeAllGameKeyInputListeners(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        allBinaryGameCanvas.removeAllGameKeyInputListeners2();
        }
    

        public override void updateEndGameProcessor(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        allBinaryGameCanvas.updateEndGameProcessor2();
        }
    

        public override void buildGame(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        allBinaryGameCanvas.buildGame2();
        }
    

        public override void run(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        allBinaryGameCanvas.run2();
        }
    

        public override void setHighScore(AbeClientInformationInterface abeClientInformation, AllBinaryGameCanvas allBinaryGameCanvas, String name, int64 score, bool autoSubmit, bool isLast)
        {
        allBinaryGameCanvas.setHighScore2(abeClientInformation, name, score, autoSubmit, isLast);
        }
    }
}

