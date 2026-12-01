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

    public class CommandUriAction
    {
        public LogUtil logUtil;
        public static CommandUriAction instance;

        static this()
        {
            CommandUriAction.instance = new CommandUriAction();
        }

        public this()
        {
            this.jfields_CommandUriAction();
        }

        public void jfields_CommandUriAction()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static CommandUriAction getInstance()
        {
        return CommandUriAction.instance;
        }
    

        public virtual void add(Command command, String url)
        {
        }
    

        public virtual void process(Command command)
        {
        }
    }
}

