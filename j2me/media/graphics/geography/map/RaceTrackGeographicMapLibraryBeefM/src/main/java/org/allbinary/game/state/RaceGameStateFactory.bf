// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class RaceGameStateFactory
    {
        public GameState START_GAME_STATE;
        public GameState YELLOW_LIGHT_GAME_STATE;
        public GameState RED_LIGHT_GAME_STATE;
        public static Object instance;

        static this()
        {
            RaceGameStateFactory.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public this()
        {
            this.jfields_RaceGameStateFactory();
        }

        public void jfields_RaceGameStateFactory()
        {
            this.START_GAME_STATE = GameStateFactory.getInstance().createGameState("START_GAME_STATE");
            this.YELLOW_LIGHT_GAME_STATE = GameStateFactory.getInstance().createGameState("YELLOW_LIGHT_GAME_STATE");
            this.RED_LIGHT_GAME_STATE = GameStateFactory.getInstance().createGameState("RED_LIGHT_GAME_STATE");
        }
    

        public static RaceGameStateFactory getInstance()
        {
        if (JR.same(RaceGameStateFactory.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            RaceGameStateFactory.instance = new RaceGameStateFactory();
        }
        return ((RaceGameStateFactory)(Object)(RaceGameStateFactory.instance));
        }
    }
}

