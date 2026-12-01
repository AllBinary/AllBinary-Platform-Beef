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

    public class DemoLimitedCommandTextItemArrayFactory
    {
        public CommandTextItemArrayFactory commandTextItemArrayFactory;
        public static DemoLimitedCommandTextItemArrayFactory instance;

        static this()
        {
            DemoLimitedCommandTextItemArrayFactory.instance = new DemoLimitedCommandTextItemArrayFactory();
        }

        public this()
        {
            this.jfields_DemoLimitedCommandTextItemArrayFactory();
        }

        public void jfields_DemoLimitedCommandTextItemArrayFactory()
        {
            this.commandTextItemArrayFactory = new CommandTextItemArrayFactory(new LimitCommandsVisitor());
        }
    

        public static DemoLimitedCommandTextItemArrayFactory getInstance()
        {
        return DemoLimitedCommandTextItemArrayFactory.instance;
        }
    

        public virtual CommandTextItemArrayFactory getCommandTextItemArrayFactory()
        {
        return this.commandTextItemArrayFactory;
        }
    }
}

