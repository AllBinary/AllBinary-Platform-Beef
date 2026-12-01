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

    public class HighScoreCommands
    {
        public Command DISPLAY;
        public Command PERSONAL;
        public Command WORLD;
        public static HighScoreCommands instance;

        static this()
        {
            HighScoreCommands.instance = new HighScoreCommands();
        }

        public this()
        {
            this.jfields_HighScoreCommands();
        }

        public void jfields_HighScoreCommands()
        {
            this.DISPLAY = new Command("Scores", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
            this.PERSONAL = new Command("Personal", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
            this.WORLD = new Command("World", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
        }
    

        public static HighScoreCommands getInstance()
        {
        return HighScoreCommands.instance;
        }
    }
}

