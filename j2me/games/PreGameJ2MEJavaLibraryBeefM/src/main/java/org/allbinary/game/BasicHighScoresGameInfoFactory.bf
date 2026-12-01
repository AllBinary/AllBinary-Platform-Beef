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

    public class BasicHighScoresGameInfoFactory
    {
        public GameInfo MULTI_PLAYER_SERVER;
        public GameInfo SINGLE_PLAYER_SERVER;
        public static BasicHighScoresGameInfoFactory SINGLETON;

        static this()
        {
            BasicHighScoresGameInfoFactory.SINGLETON = new BasicHighScoresGameInfoFactory();
        }

        public this()
        {
            this.jfields_BasicHighScoresGameInfoFactory();
        }

        public void jfields_BasicHighScoresGameInfoFactory()
        {
            this.MULTI_PLAYER_SERVER = new GameInfo(GameTypeFactory.getInstance().MULTI_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, 0, 0);
            this.SINGLE_PLAYER_SERVER = new GameInfo(GameTypeFactory.getInstance().SINGLE_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, 0, 0);
        }
    

        public static BasicHighScoresGameInfoFactory getInstance()
        {
        return BasicHighScoresGameInfoFactory.SINGLETON;
        }
    }
}

