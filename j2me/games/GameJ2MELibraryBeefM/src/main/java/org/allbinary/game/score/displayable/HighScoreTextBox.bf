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

    public class HighScoreTextBox : CustomTextBox
    {
        public VirtualKeyboardEventHandler virtualKeyboardEventHandler;
        public HighScoreUtil highScoreUtil;
        public Paintable pleaseWait;
        public Paintable paintable;
        public bool submitted;

        public void jfields_HighScoreTextBox()
        {
            this.virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();
            this.pleaseWait = new SimpleTextPaintable(this.commonStrings.PLEASE_WAIT, BasicColorFactory.getInstance().WHITE);
            this.paintable = NullPaintable.getInstance();
            this.submitted = false;
        }
    

        public this(HighScoresFactoryInterface highScoresFactoryInterface, HighScoresHelperBaseInterface highScoresHelper, AbeClientInformationInterface abeClientInformation, GameInfo gameInfo, CommandListener cmdListener, String name, HighScore highScore, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor) : base(cmdListener, "New High Score Enter Name:", name, 12, TextField.ANY, Font.getDefaultFont(), backgrounBasicColor, foregroundBasicColor)
        {
            this.jfields_HighScoreTextBox();
        
        this.highScoreUtil = new HighScoreUtil(highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore);
        GenericOperatingSystem operatingSystemInterface = OperatingSystemFactory.getInstance().getOperatingSystemInstance();
        if (operatingSystemInterface.isOverScan())
        {
            String username = InApplicationPurchaseFactory.getInstance().getUserName();
            this.getTextFieldItem().setString(username);
        }
        }
    

        public override void initCommands(CommandListener cmdListener)
        {
        this.removeAllCommands();
        PostGameCommandFactory.getInstance().addCommands(this);
        this.addCommand(HighScoreUtil.SUBMIT_TEXTBOX_COMMAND);
        this.setCommandListener(cmdListener);
        }
    

        public override void open()
        {
        this.virtualKeyboardEventHandler.open();
        this.paintable = NullPaintable.getInstance();
        base.open();
        }
    

        public override void close()
        {
        this.virtualKeyboardEventHandler.close();
        this.paintable = this.pleaseWait;
        this.repaintBehavior.onChangeRepaint(this);
        base.close();
        this.removeCommand(HighScoreUtil.SUBMIT_TEXTBOX_COMMAND);
        this.update();
        if (this.submitted)
        {
            this.highScoreUtil.saveHighScore();
        }
        else
        {
        }
        this.paintable = NullPaintable.getInstance();
        this.repaintBehavior.onChangeRepaint(this);
        }
    

        public override void update()
        {
        String name = this.getTextFieldItem().getString();
        this.highScoreUtil.update(name);
        base.update();
        }
    

        public override void paint(Graphics graphics)
        {
        base.paint(graphics);
        this.paintable.paint(graphics);
        }
    

        public virtual void saveHighScore()
        {
        this.highScoreUtil.saveHighScore();
        }
    

        public override void submit()
        {
        this.highScoreUtil.submit(this);
        }
    }
}

