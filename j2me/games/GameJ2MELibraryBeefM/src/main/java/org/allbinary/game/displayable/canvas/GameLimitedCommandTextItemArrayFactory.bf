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

    public class GameLimitedCommandTextItemArrayFactory
    {
        public CommandTextItemArrayFactory commandTextItemArrayFactory;
        public static GameLimitedCommandTextItemArrayFactory instance;

        static this()
        {
            GameLimitedCommandTextItemArrayFactory.instance = new GameLimitedCommandTextItemArrayFactory();
        }

        public this()
        {
            this.jfields_GameLimitedCommandTextItemArrayFactory();
        }

        public void jfields_GameLimitedCommandTextItemArrayFactory()
        {
            this.commandTextItemArrayFactory = new CommandTextItemArrayFactory(new LimitCommandsVisitor());
        }
    

        public static GameLimitedCommandTextItemArrayFactory getInstance()
        {
        return GameLimitedCommandTextItemArrayFactory.instance;
        }
    

        public virtual CommandTextItemArrayFactory getCommandTextItemArrayFactory()
        {
        return this.commandTextItemArrayFactory;
        }
    }
}

