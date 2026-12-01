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

    public class GameInfoData
    {
        public String GAME_TYPE;
        public String GAME_MODE;
        public String PLAYER_TYPE;
        public String HIGHEST_LEVEL;
        public String CURRENT_LEVEL;
        public String SOFTWARE_INFORMATION;
        public static GameInfoData instance;

        static this()
        {
            GameInfoData.instance = new GameInfoData();
        }

        public void jfields_GameInfoData()
        {
            this.GAME_TYPE = "GAME_TYPE";
            this.GAME_MODE = "GAME_MODE";
            this.PLAYER_TYPE = "PLAYER_TYPE";
            this.HIGHEST_LEVEL = "HIGHEST_LEVEL";
            this.CURRENT_LEVEL = "CURRENT_LEVEL";
            this.SOFTWARE_INFORMATION = "SOFTWARE_INFORMATION";
        }
    

        public static GameInfoData getInstance()
        {
        return GameInfoData.instance;
        }
    

        public this()
        {
            this.jfields_GameInfoData();
        }
    }
}

