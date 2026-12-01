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

    public class LogConfigTypeFactory
    {
        public String NO_DESCRIPTION;
        public LogConfigType INIT_SERVER;
        public LogConfigType LOBBY_SERVER;
        public LogConfigType GAME_SERVER;
        public LogConfigType GAME_SIMULATOR;
        public LogConfigType CUSTOM_TYPES;
        public static LogConfigTypeFactory instance;

        static this()
        {
            LogConfigTypeFactory.instance = new LogConfigTypeFactory();
        }

        public void jfields_LogConfigTypeFactory()
        {
            this.NO_DESCRIPTION = "No Description";
            this.INIT_SERVER = new LogConfigType("Init Server", this.NO_DESCRIPTION);
            this.LOBBY_SERVER = new LogConfigType("Lobby Server", this.NO_DESCRIPTION);
            this.GAME_SERVER = new LogConfigType("Game Server", this.NO_DESCRIPTION);
            this.GAME_SIMULATOR = new LogConfigType("Game Simulator", this.NO_DESCRIPTION);
            this.CUSTOM_TYPES = new LogConfigType("Custom Types", this.NO_DESCRIPTION);
        }
    

        public static LogConfigTypeFactory getInstance()
        {
        return LogConfigTypeFactory.instance;
        }
    

        public this()
        {
            this.jfields_LogConfigTypeFactory();
        LogConfigTypes.LOGGING.add(this.INIT_SERVER);
        }
    }
}

