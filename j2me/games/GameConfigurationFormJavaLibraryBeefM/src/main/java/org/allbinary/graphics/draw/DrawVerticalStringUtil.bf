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

    public class DrawVerticalStringUtil
    {
        public String EMPTY_STRING;
        public int32 anchor;
        public int32 charHeight;
        public int32 offsetY;
        public int32[] offsetXArray;
        public static DrawVerticalStringUtil instance;

        static this()
        {
            DrawVerticalStringUtil.instance = new DrawVerticalStringUtil();
        }

        public this()
        {
            this.jfields_DrawVerticalStringUtil();
        }

        public void jfields_DrawVerticalStringUtil()
        {
            this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
            this.anchor = Anchor.TOP_LEFT;
            this.offsetXArray = NullUtil.getInstance().NULL_INT_ARRAY;
        }
    

        public static DrawVerticalStringUtil getInstance()
        {
        return DrawVerticalStringUtil.instance;
        }
    

        public virtual void updateMeasurement(Graphics graphics, String string_)
        {
        OpenGLFeatureUtil openGLFeatureUtil = OpenGLFeatureUtil.getInstance();
        Font font = graphics.getFont();
        this.charHeight = font.getHeight();
        this.offsetY = 0;
        if (J2MEUtil.isHTML())
        {
            this.charHeight += 1;
        }
        else if (openGLFeatureUtil.isAnyThreed())
        {
            this.charHeight += 2;
            if (AndroidUtil.isAndroid())
            {
            }
            else
            {
                this.offsetY = 2 + ((this.charHeight * 2) / 3);
            }
        }
        int32 size = JString.length(string_);
        char16 aChar = (char16)0;
        int32[] offsetXArray = new int32[size];
        for (int32 index = size - 1; index >= 0; index--)
        {
            aChar = JString.charAt(string_, index);
            if (openGLFeatureUtil.isAnyThreed())
            {
                offsetXArray[index] = font.charWidth(aChar) / 2;
            }
        }
        this.offsetXArray = offsetXArray;
        }
    

        public virtual void paintVerticle(Graphics graphics, String string_, int32 x, int32 y, int32 anchor)
        {
        int32 size = JString.length(string_);
        char16 aChar = (char16)0;
        for (int32 index = size - 1; index >= 0; index--)
        {
            aChar = JString.charAt(string_, index);
            graphics.drawChar(aChar, x + this.offsetXArray[index], (y + (this.charHeight * index)) + this.offsetY, anchor);
        }
        }
    

        public virtual void drawCenterString(Graphics graphics, String string_, int32 offset, int32 length, int32 x, int32 y)
        {
        int32 width = (graphics.getFont().substringWidth(string_, offset, length) >> 1);
        {
            graphics.drawSubstring(string_, offset, length, x - width, y, this.anchor);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.put(JR.toString(new StringMaker().append_("Exception: stringLength: ").appendint(JString.length(string_)).append_(" offset: ").appendint(offset).append_(" currentLength: ").appendint(length)), this, "drawCenterString");
        }
        }
    

        public virtual void drawCenterStrings(Graphics graphics, String[] stringArray, int32 maxWidth, int32 x, int32 y)
        {
        int32 extraLines = 0;
        for (int32 index = 0; index < ((int32)stringArray.Count); index++)
        {
            String string_ = stringArray[index];
            if (!JR.sameString(string_, this.EMPTY_STRING))
            {
                int32 width = graphics.getFont().stringWidth(string_);
                int32 minTotalLines = 1;
                if (width > maxWidth)
                {
                    minTotalLines = (width / maxWidth) + 1;
                }
                int32 linePortion = JString.length(string_) / minTotalLines;
                int32 offset = 0;
                int32 currentLength = linePortion;
                int32 size = JString.length(string_);
                while (offset < size)
                {
                    if ((offset + currentLength) > size)
                    {
                        currentLength = size - offset;
                    }
                    if ((offset + currentLength) != size)
                    {
                        while ((currentLength > 0) && (JString.charAt(stringArray[index], offset + currentLength) != ((char16)' ')))
                        {
                            currentLength--;
                        }
                        if (currentLength <= 4)
                        {
                            currentLength = linePortion;
                        }
                    }
                    this.drawCenterString(graphics, string_, offset, currentLength, x, y + ((index + (extraLines++)) * this.charHeight));
                    offset = offset + currentLength;
                    currentLength = linePortion;
                }
                extraLines--;
            }
        }
        }
    }
}

