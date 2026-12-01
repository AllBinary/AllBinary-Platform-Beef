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

    public class BasicHighScoresFactory : HighScoresBase
    {
        public LogUtil logUtil;
        public AbeClientInformationInterface abeClientInformation;
        public SoftwareInformation softwareInformation;
        public HighScores[] highScoresArray;
        public String TOP;
        public String SCORES;
        public String PERSONAL_HIGH_SCORES;
        public String WORLD_TOP_SCORES;
        public String FETCH;

        public void jfields_BasicHighScoresFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.highScoresArray = new HighScores[2];
            this.TOP = "Top";
            this.SCORES = "Scores";
            this.PERSONAL_HIGH_SCORES = "Personal Top Scores";
            this.WORLD_TOP_SCORES = "World Top Scores";
            this.FETCH = "fetchHighScores";
        }
    

        public this(AbeClientInformationInterface abeClientInformation, SoftwareInformation softwareInformation)
        {
            this.jfields_BasicHighScoresFactory();
        this.abeClientInformation = abeClientInformation;
        this.softwareInformation = softwareInformation;
        }
    

        public override void fetchHighScores(GameInfo gameInfo, HighScoresResultsListener highScoresResultsListener)
        {
        this.logUtil.putF("Getting Remote/Local HighScores", this, this.FETCH);
        this.fetchHighScoresPreload(gameInfo, highScoresResultsListener, true);
        }
    

        public override void fetchHighScoresPreload(GameInfo gameInfo, HighScoresResultsListener highScoresResultsListener, bool preload)
        {
        SecondaryThreadPool.getInstance().runTask(new BasicHighScoresFactory_jAnon1(this, gameInfo, preload, highScoresResultsListener));
        }
    

        public override HighScoresHelperBaseInterface createHighScoresHelper()
        {
        return new HighScoresHelper2();
        }
    

        public static bool loaded(int32 index2)
        {
        if (index2 >= 0)
        {
            return true;
        }
        return false;
        }
    }

    public class BasicHighScoresFactory_jAnon1 : ARunnable
    {
        public BasicHighScoresFactory jouter;
        public GameInfo jc_gameInfo;
        public bool jc_preload;
        public HighScoresResultsListener jc_highScoresResultsListener;

        public this(BasicHighScoresFactory jouter, GameInfo jc_gameInfo, bool jc_preload, HighScoresResultsListener jc_highScoresResultsListener) : base()
        {
            this.jouter = jouter;
            this.jc_gameInfo = jc_gameInfo;
            this.jc_preload = jc_preload;
            this.jc_highScoresResultsListener = jc_highScoresResultsListener;
        }

        public override void run()
        {
                LogUtil logUtil = LogUtil.getInstance();
                {
                    logUtil.putF(this.jouter.commonStrings.START, this, this.jouter.FETCH);
                    this.jouter.highScoresArray[0] = RecordStoreHighScores.getInstance(this.jouter.abeClientInformation, this.jc_gameInfo, this.jouter.TOP, this.jouter.PERSONAL_HIGH_SCORES, this.jouter.SCORES, new ScoreComparator(true));
                    GameType gameType = this.jc_gameInfo.getGameType();
                    GameTypeFactory gameTypeFactory = GameTypeFactory.getInstance();
                    GameInfo gameInfo2 = this.jc_gameInfo;
                    if ((JR.same(gameType, gameTypeFactory.SINGLE_PLAYER)) || (JR.same(gameType, gameTypeFactory.BOT)))
                    {
                        gameInfo2 = BasicHighScoresGameInfoFactory.getInstance().SINGLE_PLAYER_SERVER;
                    }
                    else if (JR.same(gameType, gameTypeFactory.MULTI_PLAYER))
                    {
                        gameInfo2 = BasicHighScoresGameInfoFactory.getInstance().MULTI_PLAYER_SERVER;
                    }
                    this.jouter.highScoresArray[1] = RemoteHighScores.getInstancePreload(this.jouter.abeClientInformation, this.jouter.softwareInformation, gameInfo2, this.jouter.WORLD_TOP_SCORES, this.jouter.SCORES, BooleanFactory.getInstance().FALSE, this.jc_preload);
                    logUtil.putF(this.jouter.commonStrings.END, this, this.jouter.FETCH);
                    LastFetchHighScoresFactory.getInstance().highScoresArray = this.jouter.highScoresArray;
                    this.jc_highScoresResultsListener.setHighScoresArray(this.jouter.highScoresArray);
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.FETCH, e);
                }
        }
    }
}

