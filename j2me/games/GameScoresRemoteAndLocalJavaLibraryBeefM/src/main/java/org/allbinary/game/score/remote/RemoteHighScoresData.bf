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

    public class RemoteHighScoresData
    {
        public String HIGH_SCORES;
        public String CUSTOMER_USER_NAME;
        public String DISPLAY_NAME;
        public String SCORE;
        public String GAME_INFO;
        public String GAME_CONFIGURATION;
        public static RemoteHighScoresData SINGLETON;

        static this()
        {
            RemoteHighScoresData.SINGLETON = new RemoteHighScoresData();
        }

        public this()
        {
            this.jfields_RemoteHighScoresData();
        }

        public void jfields_RemoteHighScoresData()
        {
            this.HIGH_SCORES = "HIGH_SCORES";
            this.CUSTOMER_USER_NAME = "CUSTOMER_USER_NAME";
            this.DISPLAY_NAME = "DISPLAY_NAME";
            this.SCORE = "SCORE";
            this.GAME_INFO = "GAME_INFO";
            this.GAME_CONFIGURATION = "GAME_CONFIGURATION";
        }
    

        public static RemoteHighScoresData getInstance()
        {
        return RemoteHighScoresData.SINGLETON;
        }
    }
}

