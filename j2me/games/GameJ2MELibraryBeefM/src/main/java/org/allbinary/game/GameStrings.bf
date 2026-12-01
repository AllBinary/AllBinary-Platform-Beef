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

    public class GameStrings
    {
        public String PROCESS_TICK;
        public String ON_GAME_INITIALIZED;
        public String UPDATESURFACE;
        public String ON_SET_DISPLAYABLE;
        public String UNPAUSE;
        public String TOGGLE_MENU;
        public String SET_GAME_OVER;
        public String GAME_STATE;
        public String SET_GAME_STATE;
        public String STOP_GAME_CANVAS_RUNNABLE_INTERFACE;
        public static GameStrings instance;

        static this()
        {
            GameStrings.instance = new GameStrings();
        }

        public this()
        {
            this.jfields_GameStrings();
        }

        public void jfields_GameStrings()
        {
            this.PROCESS_TICK = "processTick";
            this.ON_GAME_INITIALIZED = "onGameInitialized";
            this.UPDATESURFACE = "updateSurface";
            this.ON_SET_DISPLAYABLE = "onSetDisplayable";
            this.UNPAUSE = "unPause";
            this.TOGGLE_MENU = "toggleMenu";
            this.SET_GAME_OVER = "setGameOver";
            this.GAME_STATE = "Game State: ";
            this.SET_GAME_STATE = "setGameState";
            this.STOP_GAME_CANVAS_RUNNABLE_INTERFACE = "stopGameCanvasRunnableInterface";
        }
    

        public static GameStrings getInstance()
        {
        return GameStrings.instance;
        }
    }
}

