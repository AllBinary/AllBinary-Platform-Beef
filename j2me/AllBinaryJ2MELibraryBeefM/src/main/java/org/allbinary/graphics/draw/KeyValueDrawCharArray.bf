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

    public class KeyValueDrawCharArray : UpdateMyFontInterface
    {
        public MyFontProcessor myFontProcessor;
        public String LABEL;
        public int32 labelX;
        public int32 valueX;
        public char16[] value;
        public int32 len;

        public void jfields_KeyValueDrawCharArray()
        {
            this.myFontProcessor = new UpdateMyFontProcessor(this);
            this.value = CharArrayFactory.getInstance().getZeroCharArray();
        }
    

        public this(String label, int32 x)
        {
            this.jfields_KeyValueDrawCharArray();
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
        graphics.drawChars(this.value, 0, this.len, this.valueX, y, 0);
        }
    

        public virtual void update(char16[] value, int32 len)
        {
        this.value = value;
        this.len = len;
        }
    }
}

