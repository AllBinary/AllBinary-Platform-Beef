// Generated Code Do Not Modify
namespace AllBinary
{

    public class BasicHighScoresFactory : HighScoresBase
    {
        public LogUtil logUtil;
        public AbeClientInformationInterface abeClientInformation;
        public HighScores[] highScoresArray;
        public String TOP;
        public String SCORES;
        public String PERSONAL_HIGH_SCORES;
        public String FETCH;

        public void jfields_BasicHighScoresFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.highScoresArray = new HighScores[1];
            this.TOP = "Top";
            this.SCORES = "Scores";
            this.PERSONAL_HIGH_SCORES = "Personal Top Scores";
            this.FETCH = "fetchHighScores";
        }
    

        public this(AbeClientInformationInterface abeClientInformation, SoftwareInformation softwareInformation)
        {
            this.jfields_BasicHighScoresFactory();
        this.abeClientInformation = abeClientInformation;
        }
    

        public override void fetchHighScores(GameInfo gameInfo, HighScoresResultsListener highScoresResultsListener)
        {
        this.logUtil.putF("Getting Local HighScores", this, this.FETCH);
        this.fetchHighScoresPreload(gameInfo, highScoresResultsListener, true);
        }
    

        public override void fetchHighScoresPreload(GameInfo gameInfo, HighScoresResultsListener highScoresResultsListener, bool preload)
        {
        {
            this.highScoresArray[0] = RecordStoreHighScores.getInstance(this.abeClientInformation, gameInfo, this.TOP, this.PERSONAL_HIGH_SCORES, this.SCORES, new ScoreComparator(true));
            highScoresResultsListener.setHighScoresArray(this.highScoresArray);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.FETCH, e);
        }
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
}

