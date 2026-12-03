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

    public class TextAnimation : IndexedAnimation, UpdateMyFontInterface
    {
        public MyFontProcessor updateMyFontProcessor;
        public MyFontProcessor myFontProcessor;
        public String[] textArrayP;
        public int32 anchor;
        public int32 fontHeight;
        public int32 offsetY;
        public TextChangeListener textChangeListener;

        public void jfields_TextAnimation()
        {
            this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
            this.myFontProcessor = this.updateMyFontProcessor;
            this.textArrayP = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY;
            this.anchor = Anchor.TOP_LEFT;
            this.fontHeight = 0;
            this.offsetY = 0;
            this.textChangeListener = TextChangeListener.getInstance();
        }
    

        public this(String text, AnimationBehavior animationBehavior) : base(animationBehavior)
        {
            this.jfields_TextAnimation();
        
        this.setText(text);
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        int32 adjustedFontHeight = JR.d2i(-(((this.fontHeight * 2.00))));
        this.offsetY = ((SWTJOGLProcessor.getInstance().isJOGL()) ? (adjustedFontHeight) : (0));
        this.textChangeListener.onMeasure();
        this.textChangeListener = TextChangeListener.getInstance();
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public override void nextFrame()
        {
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        this.myFontProcessor.process(graphics);
        this.paintXYNoUpdate(graphics, x, y);
        }
    

        public virtual void paintXYNoUpdate(Graphics graphics, int32 x, int32 y)
        {
        this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
        int32 size = ((int32)this.textArrayP.Count);
        for (int32 index = 0; index < size; index++)
        {
            graphics.drawString(this.textArrayP[index], x, (y + this.offsetY) + (index * this.fontHeight), this.anchor);
        }
        }
    

        public virtual void setTextWithOnMeasure(String text, TextChangeListener textChangeListener)
        {
        this.setText(text);
        this.textChangeListener = textChangeListener;
        }
    

        public virtual void setText(String text)
        {
        BasicArrayList list = new BasicArrayListD();
        if (JString.length(text) > 0)
        {
            int32 index = 0;
            int32 startIndex = 0;
            int32 endIndex = 0;
            while (index >= 0)
            {
                startIndex = index;
                index = JString.indexOf(text, ((char16)'\n'), startIndex);
                endIndex = index;
                if (index < 0)
                {
                    endIndex = JString.length(text);
                }
                list.add(JString.substring(text, startIndex, endIndex));
                if (index < 0)
                {
                    break;
                }
                index++;
            }
        }
        if (list.size() > 0)
        {
            String[] textArray = new String[list.size()];
            int32 size = list.size();
            for (int32 index = 0; index < size; index++)
            {
                textArray[index] = ((String)(Object)(list.get(index)));
            }
            this.textArrayP = textArray;
        }
        else
        {
            this.textArrayP = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY;
        }
        this.myFontProcessor = this.updateMyFontProcessor;
        }
    

        public virtual String[] getTextArray()
        {
        return this.textArrayP;
        }
    

        public virtual int32 getFontHeight()
        {
        return this.fontHeight;
        }
    }
}

