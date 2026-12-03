// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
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

    public class CommandForm : Form, MyCommandInterface, MenuListener
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public Processor repaintProcessor;
        public ABStack commandStack;
        public static Object NULL_COMMAND_FORM;

        static this()
        {
            CommandForm.NULL_COMMAND_FORM = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_CommandForm()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.repaintProcessor = ScreenRepaintProcessorFactory.getInstance().create(this);
        }
    

        public static CommandForm getNullCommandForm()
        {
        if (JR.same(CommandForm.NULL_COMMAND_FORM, NullUtil.getInstance().NULL_OBJECT))
        {
            CommandForm.NULL_COMMAND_FORM = new CommandForm(NullCommandListener.NULL_COMMAND_LISTENER, StringUtil.getInstance().EMPTY_STRING, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return ((CommandForm)(Object)(CommandForm.NULL_COMMAND_FORM));
        }
    

        public this(CommandListener commandListener, String formTitle, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor) : base(formTitle)
        {
            this.jfields_CommandForm();
        
        this.commandStack = StdUtil.getInstance().createStack();
        {
            this.repaintProcessor.process();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        }
    

        public virtual void initCommands(CommandListener cmdListener)
        {
        }
    

        public virtual void open()
        {
        this.logUtil.putF(this.commonStrings.START, this, "open");
        }
    

        public virtual void close()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CLOSE);
        }
    

        public virtual void update()
        {
        this.repaintProcessor.process();
        }
    

        public virtual int32 getSourceId()
        {
        return 0;
        }
    

        public override void addCommand(Command command)
        {
        this.commandStack.push(command);
        base.addCommand(command);
        }
    

        public virtual void removeAllCommands()
        {
        int32 size = this.commandStack.size();
        for (int32 index = 0; index < size; index++)
        {
            base.removeCommand(((Command)(Object)(this.commandStack.pop())));
        }
        }
    }
}

