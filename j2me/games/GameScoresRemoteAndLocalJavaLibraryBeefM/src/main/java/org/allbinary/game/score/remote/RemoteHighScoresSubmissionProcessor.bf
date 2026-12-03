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

    public class RemoteHighScoresSubmissionProcessor : RemoteHighScoresSubmissionProcessorInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public NoCrypt noCrypt;

        public void jfields_RemoteHighScoresSubmissionProcessor()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.noCrypt = new NoCrypt();
        }
    

        public this()
        {
            this.jfields_RemoteHighScoresSubmissionProcessor();
        }
    

        public virtual void process(RemoteHighScores remoteHighScores, AbeClientInformationInterface abeClientInformation, HighScore highScore)
        {
        {
            this.logUtil.putF("Begin Remote HighScores Submission", this, this.commonStrings.PROCESS);
            GameInfoData gameInfoData = GameInfoData.getInstance();
            ABHashtable hashtable = abeClientInformation.toHashtable();
            HashtableUtil.getInstance().putAll(highScore.getGameInfo().toHashtable(), hashtable);
            hashtable.put(RemoteHighScoresData.getInstance().CUSTOMER_USER_NAME, "None");
            hashtable.put(RemoteHighScoresData.getInstance().DISPLAY_NAME, highScore.getName());
            hashtable.put(gameInfoData.SOFTWARE_INFORMATION, JR.toString(remoteHighScores.getSoftwareInformation()));
            hashtable.put(remoteHighScores.ASCENDING, JR.toString(remoteHighScores.getAscending()));
            DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
            hashtable.put(displayInfoSingleton.ORIENTATION, BooleanFactory.getInstance().toStringb(displayInfoSingleton.isPortrait()));
            hashtable.put(RemoteHighScoresData.getInstance().GAME_CONFIGURATION, JR.toString(GameConfigurationCentral.getInstance()));
            hashtable.put(RemoteHighScoresData.getInstance().SCORE, JLong.toString(highScore.getScore()));
            if (XmlRpcAbeClient.isOnline)
            {
                ABHashtable resultHashtable = ((ABHashtable)(Object)(new XmlRpcRemoteHighScoresClient(abeClientInformation, "highscoresubmissionservicessl.php", "HighScoreSubmissionService.process").get(hashtable, this.noCrypt)));
                remoteHighScores.update(resultHashtable);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
        }
    }
}

