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

    public class HighScoreUtil : HighScoresResultsListener
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public HighScoresFactoryInterface highScoresFactoryInterface;
        public HighScores[] highScoresArray;
        public HighScore highScore;
        public AbeClientInformationInterface abeClientInformation;
        public GameInfo gameInfo;
        public HighScoresHelperBaseInterface highScoresHelper;
        public bool firstTime;
        public static Command SUBMIT_TEXTBOX_COMMAND;

        static this()
        {
            HighScoreUtil.SUBMIT_TEXTBOX_COMMAND = new Command("Submit", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
        }

        public void jfields_HighScoreUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.firstTime = true;
        }
    

        public this(HighScoresFactoryInterface highScoresFactoryInterface, HighScoresHelperBaseInterface highScoresHelper, AbeClientInformationInterface abeClientInformation, GameInfo gameInfo, CommandListener cmdListener, String name, HighScore highScore)
        {
            this.jfields_HighScoreUtil();
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.highScoresHelper = highScoresHelper;
        this.highScoresArray = this.highScoresHelper.getHighScoresArray();
        this.highScore = highScore;
        this.abeClientInformation = abeClientInformation;
        this.gameInfo = gameInfo;
        }
    

        public virtual void setHighScoresArray(HighScores[] highScoresArray)
        {
        this.highScoresArray = highScoresArray;
        this.firstTime = false;
        this.saveHighScore();
        }
    

        public virtual void update(String name)
        {
        HighScoreNamePersistanceSingleton.getInstance().save(this.abeClientInformation, this.gameInfo, name);
        this.highScore.setName(name);
        }
    

        public virtual void saveHighScore()
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(this.commonStrings.START).append_(StringUtil.getInstance().toString(this.highScore))), this, "saveHighScore");
        int32 size = ((int32)this.highScoresArray.Count);
        if (this.firstTime && (size == 0))
        {
            this.logUtil.putF("Games canvas did not give us any HighScores", this, "saveHighScore");
            this.highScoresFactoryInterface.fetchHighScores(this.gameInfo, this);
            return;
        }
        HighScores highScores = null;
        String highScoresAsString = null;
        for (int32 index = 0; index < size; index++)
        {
            highScores = this.highScoresArray[index];
            highScores.addHighScore(this.highScore);
            highScoresAsString = JR.toString(highScores);
            this.logUtil.putF(JR.toString(new StringMaker().append_("Added/Adding Score: ").append_(highScoresAsString)), this, "saveHighScore");
        }
        this.highScoresHelper.setHighScoresArray(this.highScoresArray);
        }
    

        public virtual void submit(MyCanvas myCanvas)
        {
        CommandListener commandListener = myCanvas.getCustomCommandListener();
        commandListener.commandAction(HighScoreUtil.SUBMIT_TEXTBOX_COMMAND, myCanvas);
        }
    }
}

