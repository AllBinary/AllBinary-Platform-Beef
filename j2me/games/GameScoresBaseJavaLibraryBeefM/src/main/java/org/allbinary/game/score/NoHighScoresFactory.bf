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

    public class NoHighScoresFactory : HighScoresBase
    {
        public LogUtil logUtil;
        public HighScores[] NO_HIGH_SCORES;
        public static NoHighScoresFactory instance;

        static this()
        {
            NoHighScoresFactory.instance = new NoHighScoresFactory();
        }

        public void jfields_NoHighScoresFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.NO_HIGH_SCORES = new HighScores[0];
        }
    

        public static NoHighScoresFactory getInstance()
        {
        return NoHighScoresFactory.instance;
        }
    

        public this()
        {
            this.jfields_NoHighScoresFactory();
        }
    

        public override void fetchHighScores(GameInfo gameInfo, HighScoresResultsListener highScoresResultsListener)
        {
        this.logUtil.putF("Getting No HighScores", this, "fetchHighScores");
        highScoresResultsListener.setHighScoresArray(this.NO_HIGH_SCORES);
        }
    

        public override HighScoresHelperBaseInterface createHighScoresHelper()
        {
        return new HighScoresHelperBase();
        }
    }
}

