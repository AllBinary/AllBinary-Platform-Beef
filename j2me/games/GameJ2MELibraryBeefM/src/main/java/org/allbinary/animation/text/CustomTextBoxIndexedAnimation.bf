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

    public class CustomTextBoxIndexedAnimation : IndexedAnimation, RawKeyEventListener, UpdateMyFontInterface, TextInterface
    {
        public CustomTextBox customTextBox;
        public String lastText;
        public bool hasChanged;
        public TextChangeListener textChangeListener;

        public void jfields_CustomTextBoxIndexedAnimation()
        {
            this.lastText = StringUtil.getInstance().INIT_STRING;
            this.hasChanged = true;
            this.textChangeListener = TextChangeListener.getInstance();
        }
    

        public this(CustomTextBox customTextBox) : base(AnimationBehavior.getInstance())
        {
            this.jfields_CustomTextBoxIndexedAnimation();
        
        this.customTextBox = customTextBox;
        }
    

        public override void setBasicColorP(BasicColor basicColor)
        {
        this.customTextBox.getTextFieldItem().setForegroundBasicColorP(basicColor);
        }
    

        public override void setBackgroundBasicColorP(BasicColor basicColor)
        {
        this.customTextBox.getTextFieldItem().setBackgroundBasicColorP(basicColor);
        }
    

        public virtual void setTextWithOnMeasure(String text, TextChangeListener textChangeListener)
        {
        this.setText(text);
        this.textChangeListener = textChangeListener;
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.textChangeListener.onMeasure();
        this.textChangeListener = TextChangeListener.getInstance();
        }
    

        public virtual void setText(String text)
        {
        if (!JR.sameString(this.lastText, text))
        {
            this.hasChanged = true;
            this.lastText = text;
            this.customTextBox.getTextFieldItem().setString(text);
        }
        }
    

        public virtual String getText()
        {
        return this.customTextBox.getTextFieldItem().getString();
        }
    

        public virtual void onEventRaw(int32 keyCode, int32 deviceId, bool repeated)
        {
        this.customTextBox.onEventRaw(keyCode, deviceId, repeated);
        }
    

        public virtual int32 getFontHeight()
        {
        return this.customTextBox.getTextFieldItem().getFontHeight();
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        this.customTextBox.paintXY(graphics, x, y);
        }
    

        public override void paintThreedXYZ(Graphics graphics, int32 x, int32 y, int32 z)
        {
        }
    

        public override int32 getWidth()
        {
        return base.getWidth();
        }
    }
}

