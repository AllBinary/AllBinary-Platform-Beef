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

    public class IntermissionFactory
    {
        public GameState START_LEVEL_INTERMISSION_GAME_STATE;
        public GameState WAIT_LEVEL_INTERMISSION_GAME_STATE;
        public GameState SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE;
        public GameState SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE;
        public static IntermissionFactory instance;

        static this()
        {
            IntermissionFactory.instance = new IntermissionFactory();
        }

        public this()
        {
            this.jfields_IntermissionFactory();
        }

        public void jfields_IntermissionFactory()
        {
            this.START_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory.getInstance().createGameState("START_LEVEL_INTERMISSION_GAME_STATE");
            this.WAIT_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory.getInstance().createGameState("WAIT_LEVEL_INTERMISSION_GAME_STATE");
            this.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory.getInstance().createGameState("SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE");
            this.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory.getInstance().createGameState("SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE");
        }
    

        public static IntermissionFactory getInstance()
        {
        return IntermissionFactory.instance;
        }
    }
}

