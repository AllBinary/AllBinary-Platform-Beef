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

    public class GameInputStrings
    {
        public String PROCESS_INPUT;
        public String KEY_PRESSED;
        public String KEY_RELEASED;
        public String KEY_REPEATED;
        public String ON_PRESS_GAME_KEY;
        public String ON_DOWN_GAME_KEY;
        public String ON_UP_GAME_KEY;
        public String NO_KEY;
        public String ADD_KEY_EVENT;
        public String REMOVE_KEY_EVENT;
        public String STRAFE_LEFT;
        public String STRAFE_RIGHT;
        public String PROCESS_MOTION_INPUT;
        public String UDPATE_CURRENT_TOUCH_INPUT_FACTORY;
        public String ENABLE_PLAYER_GAME_INPUTS;
        public String ENABLE_PLAYER_GAME_INPUT;
        public static GameInputStrings instance;

        static this()
        {
            GameInputStrings.instance = new GameInputStrings();
        }

        public this()
        {
            this.jfields_GameInputStrings();
        }

        public void jfields_GameInputStrings()
        {
            this.PROCESS_INPUT = "processInput";
            this.KEY_PRESSED = "keyPressed";
            this.KEY_RELEASED = "keyReleased";
            this.KEY_REPEATED = "keyRepeated";
            this.ON_PRESS_GAME_KEY = "onPressGameKeyEvent";
            this.ON_DOWN_GAME_KEY = "onDownGameKeyEvent";
            this.ON_UP_GAME_KEY = "onUpGameKeyEvent";
            this.NO_KEY = "Key Code Not Mapped For Game: ";
            this.ADD_KEY_EVENT = "addGameKeyEvent";
            this.REMOVE_KEY_EVENT = "removeGameKeyEvent";
            this.STRAFE_LEFT = "strafeLeft";
            this.STRAFE_RIGHT = "strafeRight";
            this.PROCESS_MOTION_INPUT = "processMotionInput";
            this.UDPATE_CURRENT_TOUCH_INPUT_FACTORY = "updateCurrentTouchInputFactory";
            this.ENABLE_PLAYER_GAME_INPUTS = "Enabling PlayerGameInputs: ";
            this.ENABLE_PLAYER_GAME_INPUT = "Enabling PlayerGameInput: ";
        }
    

        public static GameInputStrings getInstance()
        {
        return GameInputStrings.instance;
        }
    }
}

