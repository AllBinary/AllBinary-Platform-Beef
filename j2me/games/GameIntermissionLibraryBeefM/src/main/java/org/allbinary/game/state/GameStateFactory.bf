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

    public class GameStateFactory
    {
        public int32 index;
        public GameState NO_GAME_STATE;
        public GameState PLAYING_GAME_STATE;
        public GameState SHOW_END_RESULT_GAME_STATE;
        public GameState SHOW_HIGH_SCORE_GAME_STATE;
        public static Object instance;

        static this()
        {
            GameStateFactory.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_GameStateFactory()
        {
            this.index = 0;
            this.NO_GAME_STATE = this.createGameState("NO_GAME_STATE");
            this.PLAYING_GAME_STATE = this.createGameState("PLAYING_GAME_STATE");
            this.SHOW_END_RESULT_GAME_STATE = this.createGameState("SHOW_END_RESULT_GAME_STATE");
            this.SHOW_HIGH_SCORE_GAME_STATE = this.createGameState("SHOW_HIGH_SCORE_GAME_STATE");
        }
    

        public static GameStateFactory getInstance()
        {
        if (JR.same(GameStateFactory.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            GameStateFactory.instance = new GameStateFactory();
        }
        return ((GameStateFactory)(Object)(GameStateFactory.instance));
        }
    

        public this()
        {
            this.jfields_GameStateFactory();
        }
    

        public virtual GameState createGameState(String name)
        {
        return new GameState(name, this.index++);
        }
    }
}

