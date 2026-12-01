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

    public class CommandRunnable : Runnable
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public CommandFormInputProcessor commandFormInputProcessor;
        public Command command;

        public void jfields_CommandRunnable()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(CommandFormInputProcessor commandFormInputProcessor, Command command)
        {
            this.jfields_CommandRunnable();
        this.commandFormInputProcessor = commandFormInputProcessor;
        this.command = command;
        }
    

        public virtual void run()
        {
        {
            this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            MyCanvas canvas = this.commandFormInputProcessor.getCanvas();
            CommandListener commandListener = canvas.getCustomCommandListener();
            commandListener.commandAction(this.command, canvas);
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
        }
    }
}

