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

    public class EndGameInfo
    {
        public String NORMAL_GAME_OVER_WIN;
        public String TEASER_DEMO_GAME_END_LAST_LEVEL;
        public String TEASER_DEMO_GAME_END;
        public String gameOverStr;
        public String winStr;

        public this()
        {
            this.jfields_EndGameInfo();
        }

        public void jfields_EndGameInfo()
        {
            this.NORMAL_GAME_OVER_WIN = "You Won";
            this.TEASER_DEMO_GAME_END_LAST_LEVEL = "End of Demo.";
            this.TEASER_DEMO_GAME_END = "Demo Game Over.";
            this.gameOverStr = StringUtil.getInstance().EMPTY_STRING;
            this.winStr = this.gameOverStr;
        }
    

        public void update(GameInfo gameInfo, MyCanvas myCanvas)
        {
        if (gameInfo.isLastLevel())
        {
            this.setWinStr(this.TEASER_DEMO_GAME_END_LAST_LEVEL);
            this.setGameOverStr(this.TEASER_DEMO_GAME_END_LAST_LEVEL);
        }
        else
        {
            this.setWinStr(this.NORMAL_GAME_OVER_WIN);
            this.setGameOverStr(this.TEASER_DEMO_GAME_END);
        }
        }
    

        public virtual String getGameOverStr()
        {
        return this.gameOverStr;
        }
    

        public virtual void setGameOverStr(String gameOverStr)
        {
        this.gameOverStr = gameOverStr;
        }
    

        public virtual String getWinStr()
        {
        return this.winStr;
        }
    

        public virtual void setWinStr(String winStr)
        {
        this.winStr = winStr;
        }
    }
}

