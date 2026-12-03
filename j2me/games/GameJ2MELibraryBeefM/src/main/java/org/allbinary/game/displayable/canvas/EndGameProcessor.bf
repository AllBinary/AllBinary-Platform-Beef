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

    public class EndGameProcessor : Processor
    {
        public GameStateFactory gameStateFactory;
        public AllBinaryGameCanvas gameCanvas;
        public int64 WAIT;

        public void jfields_EndGameProcessor()
        {
            this.gameStateFactory = GameStateFactory.getInstance();
            this.WAIT = 5000;
        }
    

        public this(AllBinaryGameCanvas gameCanvas)
        {
            this.jfields_EndGameProcessor();
        this.gameCanvas = gameCanvas;
        }
    

        public override void process()
        {
        if (this.gameCanvas.isHighScoreSubmitted())
        {
            if (this.gameCanvas.getGameStateTimeHelper().isElapsedTNT(this.WAIT))
            {
                if (JR.same(this.gameCanvas.getGameState(), this.gameStateFactory.SHOW_END_RESULT_GAME_STATE))
                {
                    HighScoresHelperBase highScoresBase = ((HighScoresHelperBase)(Object)(this.gameCanvas.highScoresHelper));
                    HighScores highScores = highScoresBase.getSelectedHighScores();
                    if (!JR.same(highScores, NullHighScoresSingletonFactory.getInstance()))
                    {
                        highScoresBase.selectHighScores();
                        this.gameCanvas.getRealHighScoresPaintable().setHighScores(highScores);
                        this.gameCanvas.setGameState(this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE);
                        this.gameCanvas.setHighScoresPaintable(this.gameCanvas.getRealHighScoresPaintable());
                    }
                }
                else if (JR.same(this.gameCanvas.getGameState(), this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE))
                {
                    this.gameCanvas.setGameState(this.gameStateFactory.SHOW_END_RESULT_GAME_STATE);
                    this.gameCanvas.setHighScoresPaintable(NullPaintable.getInstance());
                }
            }
        }
        }
    }
}

