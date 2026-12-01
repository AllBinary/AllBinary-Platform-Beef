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

    public class MyCommandsFactory
    {
        public Command NO_COMMAND;
        public Command GAUGE_CHANGE;
        public Command SET_DISPLAYABLE;
        public Command PAUSE_COMMAND;
        public Command RESUME_COMMAND;
        public static MyCommandsFactory instance;

        static this()
        {
            MyCommandsFactory.instance = new MyCommandsFactory();
        }

        public void jfields_MyCommandsFactory()
        {
            this.NO_COMMAND = new Command(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, -1, -1);
            this.GAUGE_CHANGE = new Command("GAUGE_CHANGE", StringUtil.getInstance().EMPTY_STRING, Command.ITEM, 1);
            this.SET_DISPLAYABLE = new Command("Display", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 2);
            this.PAUSE_COMMAND = new Command("Pause", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 0);
            this.RESUME_COMMAND = new Command("Resume", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 0);
        }
    

        public static MyCommandsFactory getInstance()
        {
        return MyCommandsFactory.instance;
        }
    

        public this()
        {
            this.jfields_MyCommandsFactory();
        }
    }
}

