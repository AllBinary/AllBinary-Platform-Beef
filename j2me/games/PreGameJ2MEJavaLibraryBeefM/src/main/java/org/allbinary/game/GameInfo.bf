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

    public class GameInfo
    {
        public LogUtil logUtil;
        public GameInfoData gameInfoData;
        public GameType gameType;
        public GameMode gameMode;
        public PlayerType playerType;
        public int32 highestLevel;
        public int32 currentLevel;
        public String NEW_LEVEL;
        public String SET_CURRENT_LEVEL;
        public String NEXT_GAME_LEVEL;
        public static GameInfo NONE;
        public const String LEVEL_NAME = "LEVEL";

        static this()
        {
            GameInfo.NONE = new GameInfo(GameTypeFactory.getInstance().NONE, GameMode.NONE, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, -1, -1);
        }

        public void jfields_GameInfo()
        {
            this.logUtil = LogUtil.getInstance();
            this.gameInfoData = GameInfoData.getInstance();
            this.NEW_LEVEL = "New Level: ";
            this.SET_CURRENT_LEVEL = "setCurrentLevel";
            this.NEXT_GAME_LEVEL = "nextGameLevel";
        }
    

        public this(GameType gameType, GameMode gameMode, PlayerType playerType, int32 highestLevel, int32 currentLevel)
        {
            this.jfields_GameInfo();
        this.gameType = gameType;
        this.gameMode = gameMode;
        this.setHighestLevel(highestLevel);
        this.currentLevel = currentLevel;
        this.playerType = playerType;
        }
    

        public virtual GameType getGameType()
        {
        return this.gameType;
        }
    

        public virtual GameMode getGameMode()
        {
        return this.gameMode;
        }
    

        public virtual PlayerType getPlayerType()
        {
        return this.playerType;
        }
    

        public virtual int32 getHighestLevel()
        {
        return this.highestLevel;
        }
    

        public virtual void setHighestLevel(int32 highestLevel)
        {
        this.highestLevel = highestLevel;
        }
    

        public virtual int32 getCurrentLevel()
        {
        return this.currentLevel;
        }
    

        public virtual void setCurrentLevel(int32 currentLevel)
        {
        this.currentLevel = currentLevel;
        this.logUtil.putF(JR.toString(new StringMaker().append_(this.NEW_LEVEL).appendint(this.getCurrentLevel())), this, this.SET_CURRENT_LEVEL);
        }
    

        public virtual void nextGameLevel()
        {
        if (this.getCurrentLevel() < this.getHighestLevel())
        {
            this.currentLevel++;
        }
        this.logUtil.putF(JR.toString(new StringMaker().append_(CommonLabels.getInstance().NEXT).append_(CommonSeps.getInstance().SPACE).append_(this.NEW_LEVEL).appendint(this.getCurrentLevel())), this, this.NEXT_GAME_LEVEL);
        }
    

        public virtual void previousGameLevel()
        {
        if (this.getCurrentLevel() > 1)
        {
            this.currentLevel--;
        }
        }
    

        public virtual bool isLastLevel()
        {
        if (this.getCurrentLevel() >= this.getHighestLevel())
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual ABHashtable toHashtable()
        {
        ABHashtable hashtable = StdUtil.getInstance().createHashtable();
        hashtable.put(this.gameInfoData.GAME_TYPE, JR.toString(this.getGameType()));
        hashtable.put(this.gameInfoData.GAME_MODE, JR.toString(this.gameMode));
        hashtable.put(this.gameInfoData.PLAYER_TYPE, JR.toString(this.playerType));
        hashtable.put(this.gameInfoData.HIGHEST_LEVEL, JInteger.toString(this.getHighestLevel()));
        hashtable.put(this.gameInfoData.CURRENT_LEVEL, JInteger.toString(this.currentLevel));
        return hashtable;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        stringBuffer.append_(this.gameInfoData.GAME_TYPE);
        stringBuffer.append_(commonSeps.EQUALS);
        stringBuffer.append_(JR.toString(this.getGameType()));
        stringBuffer.append_(commonSeps.COMMA_SEP);
        stringBuffer.append_(this.gameInfoData.GAME_MODE);
        stringBuffer.append_(commonSeps.EQUALS);
        stringBuffer.append_(JR.toString(this.gameMode));
        stringBuffer.append_(commonSeps.COMMA_SEP);
        stringBuffer.append_(this.gameInfoData.PLAYER_TYPE);
        stringBuffer.append_(commonSeps.EQUALS);
        stringBuffer.append_(StringUtil.getInstance().toString(this.playerType));
        stringBuffer.append_(commonSeps.COMMA_SEP);
        stringBuffer.append_(this.gameInfoData.HIGHEST_LEVEL);
        stringBuffer.append_(commonSeps.EQUALS);
        stringBuffer.appendint(this.getHighestLevel());
        stringBuffer.append_(commonSeps.COMMA_SEP);
        stringBuffer.append_(this.gameInfoData.CURRENT_LEVEL);
        stringBuffer.append_(commonSeps.EQUALS);
        stringBuffer.appendint(this.currentLevel);
        return JR.toString(stringBuffer);
        }
    }
}

