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

    public class KeyValueDrawString : UpdateMyFontInterface
    {
        public MyFontProcessor myFontProcessor;
        public String LABEL;
        public int32 labelX;
        public int32 valueX;
        public String value;

        public void jfields_KeyValueDrawString()
        {
            this.myFontProcessor = new UpdateMyFontProcessor(this);
            this.value = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this(String label, int32 x)
        {
            this.jfields_KeyValueDrawString();
        this.LABEL = label;
        this.labelX = x;
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        int32 labelWidth = graphics.getFont().stringWidth(this.LABEL) - JString.length(this.LABEL);
        this.valueX = labelWidth + this.labelX;
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public virtual void paint(Graphics graphics, int32 y)
        {
        this.myFontProcessor.process(graphics);
        graphics.drawString(this.LABEL, this.labelX, y, 0);
        graphics.drawString(this.value, this.valueX, y, 0);
        }
    

        public virtual void update(String value)
        {
        this.value = value;
        }
    }
}

