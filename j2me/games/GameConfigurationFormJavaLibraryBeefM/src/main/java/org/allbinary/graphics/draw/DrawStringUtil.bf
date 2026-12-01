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

    public class DrawStringUtil
    {
        public String EMPTY_STRING;
        public int32 anchor;
        public static DrawStringUtil instance;

        static this()
        {
            DrawStringUtil.instance = new DrawStringUtil();
        }

        public this()
        {
            this.jfields_DrawStringUtil();
        }

        public void jfields_DrawStringUtil()
        {
            this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public static DrawStringUtil getInstance()
        {
        return DrawStringUtil.instance;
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
    

        public virtual void drawCenterStrings(Graphics graphics, String[] stringArray, int32 maxWidth, int32 charHeight, int32 x, int32 y)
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
                    this.drawCenterString(graphics, string_, offset, currentLength, x, y + ((index + (extraLines++)) * charHeight));
                    offset = offset + currentLength;
                    currentLength = linePortion;
                }
                extraLines--;
            }
        }
        }
    }
}

