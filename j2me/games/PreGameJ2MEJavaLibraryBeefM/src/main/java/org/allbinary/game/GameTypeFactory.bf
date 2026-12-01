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

    public class GameTypeFactory
    {
        public GameType[] NULL_GAME_TYPE_ARRAY;
        public GameType NONE;
        public GameType SINGLE_PLAYER;
        public GameType MULTI_PLAYER;
        public GameType BOT;
        public static GameTypeFactory instance;

        static this()
        {
            GameTypeFactory.instance = new GameTypeFactory();
        }

        public this()
        {
            this.jfields_GameTypeFactory();
        }

        public void jfields_GameTypeFactory()
        {
            this.NULL_GAME_TYPE_ARRAY = new GameType[0];
            this.NONE = new GameType(StringUtil.getInstance().NULL_STRING);
            this.SINGLE_PLAYER = new GameType("Single Player");
            this.MULTI_PLAYER = new GameType("Multi Player");
            this.BOT = new GameType("Artificial Player");
        }
    

        public static GameTypeFactory getInstance()
        {
        return GameTypeFactory.instance;
        }
    }
}

