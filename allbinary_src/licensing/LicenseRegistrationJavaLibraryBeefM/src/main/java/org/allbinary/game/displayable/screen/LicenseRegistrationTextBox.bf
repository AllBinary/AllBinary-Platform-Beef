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

    public class LicenseRegistrationTextBox : CustomTextBox
    {
        public LogUtil logUtil;
        public Paintable pleaseWaitPaintable;
        public Paintable paintable;
        public static Command DISPLAY_COMMAND;
        public static Command SUBMIT_COMMAND;

        static this()
        {
            LicenseRegistrationTextBox.DISPLAY_COMMAND = new Command("Register", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 3);
            LicenseRegistrationTextBox.SUBMIT_COMMAND = new Command("Submit", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 3);
        }

        public void jfields_LicenseRegistrationTextBox()
        {
            this.logUtil = LogUtil.getInstance();
            this.pleaseWaitPaintable = new SimpleTextPaintable(this.commonStrings.PLEASE_WAIT, BasicColorFactory.getInstance().WHITE);
            this.paintable = NullPaintable.getInstance();
        }
    

        public this(CommandListener cmdListener, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor) : base(cmdListener, "Enter Registration Code:", StringUtil.getInstance().EMPTY_STRING, 60, TextField.ANY, Font.getDefaultFont(), backgrounBasicColor, foregroundBasicColor)
        {
            this.jfields_LicenseRegistrationTextBox();
        
        }
    

        public override void initCommands(CommandListener cmdListener)
        {
        this.removeAllCommands();
        this.addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS);
        this.addCommand(GameCommandsFactory.getInstance().TOGGLE_KEYBOARD);
        this.addCommand(LicenseRegistrationTextBox.SUBMIT_COMMAND);
        this.setCommandListener(cmdListener);
        }
    

        public override void open()
        {
        {
            VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();
            virtualKeyboardEventHandler.fireEvent(virtualKeyboardEventHandler.SHOW_EVENT);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "open", e);
        }
        base.open();
        this.paintable = NullPaintable.getInstance();
        this.repaint();
        }
    

        public override void close()
        {
        {
            VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();
            virtualKeyboardEventHandler.fireEvent(virtualKeyboardEventHandler.HIDE_EVENT);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "open", e);
        }
        this.paintable = this.pleaseWaitPaintable;
        this.repaint();
        base.close();
        }
    

        public override void paint(Graphics graphics)
        {
        base.paint(graphics);
        this.paintable.paint(graphics);
        }
    

        public override void submit()
        {
        CommandListener commandListener = this.getCustomCommandListener();
        commandListener.commandAction(LicenseRegistrationTextBox.SUBMIT_COMMAND, this);
        }
    }
}

