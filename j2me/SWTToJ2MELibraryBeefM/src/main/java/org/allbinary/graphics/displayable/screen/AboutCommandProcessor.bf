// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2022 AllBinary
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

    public class AboutCommandProcessor
    {
        public static AboutCommandProcessor instance;

        static this()
        {
            AboutCommandProcessor.instance = new AboutCommandProcessor();
        }

        public this()
        {
        }
    

        public static AboutCommandProcessor getInstance()
        {
        return AboutCommandProcessor.instance;
        }
    

        public virtual void process(CommandListener midletCommandListener, Command command, Canvas canvas)
        {
        midletCommandListener.commandAction(command, canvas);
        }
    }
}

