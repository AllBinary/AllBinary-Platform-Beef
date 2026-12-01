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

    public class CustomTextBox : GameCommandCanvas, RawKeyEventListener
    {
        public ABTextFieldItem textFieldItem;
        public InputFactory inputFactory;

        public void jfields_CustomTextBox()
        {
            this.inputFactory = InputFactory.getInstance();
        }
    

        public this(CommandListener cmdListener, String label, String text, int32 maxSize, int32 constraints, Font font, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(cmdListener, label, backgroundBasicColor, foregroundBasicColor)
        {
            this.jfields_CustomTextBox();
        
        StringUtil stringUtil = StringUtil.getInstance();
        ABTextFieldItem textFieldItem = new ABTextFieldItem(this, new TextItemVisitor(), stringUtil.EMPTY_STRING, stringUtil.EMPTY_STRING, maxSize, 0, stringUtil.EMPTY_STRING, font, backgroundBasicColor, foregroundBasicColor);
        textFieldItem.setString(text);
        this.textFieldItem = textFieldItem;
        this.setTitle(label);
        }
    

        public virtual void submit()
        {
        }
    

        public virtual void onEventRaw(int32 keyCode, int32 deviceId, bool repeated)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(this.commonStrings.START).appendint(keyCode)), this, "onEvent");
        this.keyPressedByDevice(keyCode, deviceId);
        }
    

        public override void keyPressed(int32 keyCode)
        {
        this.keyPressedByDevice(keyCode, 0);
        }
    

        public override void keyReleased(int32 keyCode)
        {
        this.keyReleasedByDevice(keyCode, 0);
        }
    

        public override void keyRepeated(int32 keyCode)
        {
        this.keyRepeatedByDevice(keyCode, 0);
        }
    

        public override void keyPressedByDevice(int32 keyCode, int32 deviceId)
        {
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_(CommonSeps.getInstance().SPACE).appendint(keyCode)), this, this.gameInputStrings.KEY_PRESSED);
            PlatformKeyFactory platformKeyFactory = PlatformKeyFactory.getInstance();
            Input input = this.inputFactory.getInstanceById(keyCode);
            if (platformKeyFactory.isSubmission(input))
            {
                this.submit();
            }
            else
            {
                this.textFieldItem.keyPressed(keyCode);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.KEY_PRESSED, e);
        }
        }
    

        public override void keyReleasedByDevice(int32 keyCode, int32 deviceId)
        {
        }
    

        public override void paint(Graphics graphics)
        {
        graphics.setColor(this.backgroundColor);
        graphics.fillRect(0, 0, this.displayInfo.getLastWidth(), this.displayInfo.getLastHeight());
        graphics.setColor(this.foregroundColor);
        if (!(J2MEUtil.isJ2ME()))
        {
            graphics.drawString(this.getTitle(), 8, 1, 0);
        }
        this.paintXY(graphics, 8, graphics.getFont().getHeight() + 2);
        base.paint(graphics);
        }
    

        public virtual void paintXY(Graphics graphics, int32 x, int32 y)
        {
        this.textFieldItem.paintXY(graphics, x, y);
        }
    

        public virtual ABTextFieldItem getTextFieldItem()
        {
        return this.textFieldItem;
        }
    }
}

