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

    public class SaveGameForm : CommandForm
    {
        public MIDPUtil meUtil;
        public static CommandForm FORM;

        static this()
        {
            SaveGameForm.FORM = CommandForm.getNullCommandForm();
        }

        public void jfields_SaveGameForm()
        {
            this.meUtil = MIDPUtil.getInstance();
        }
    

        public static CommandForm createForm(CommandListener commandListener, String title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
        {
        SaveGameForm.FORM = new SaveGameForm(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        return SaveGameForm.FORM;
        }
    

        public static CommandForm getInstance()
        {
        return SaveGameForm.FORM;
        }
    

        public this(CommandListener commandListener, String title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor) : base(commandListener, title, backgrounBasicColor, foregroundBasicColor)
        {
            this.jfields_SaveGameForm();
        
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        String timeString = JLong.toString(ABSystemWrapper.getInstance().currentTimeMillis());
        this.meUtil.appendItem(this, new TextField("Name: ", timeString, 30, TextField.ANY));
        this.initCommands(commandListener);
        }
    

        public override void initCommands(CommandListener cmdListener)
        {
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        this.removeAllCommands();
        this.addCommand(gameCommandsFactory.SAVE);
        this.addCommand(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener(cmdListener);
        }
    }
}

