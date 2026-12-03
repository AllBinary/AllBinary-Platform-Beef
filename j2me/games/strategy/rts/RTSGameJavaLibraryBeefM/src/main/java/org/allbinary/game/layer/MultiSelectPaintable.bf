// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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

    public class MultiSelectPaintable : SelectionHudPaintable
    {
        public BasicArrayList rootNameList;
        public char16[] totalCharArray;
        public String rootNamesString;
        public String TOTAL;
        public int32 backgroundColor;
        public int32 totalWidth;
        public int32 textLine2Y;

        public void jfields_MultiSelectPaintable()
        {
            this.rootNameList = new BasicArrayListD();
            this.totalCharArray = NullUtil.getInstance().NULL_CHAR_ARRAY;
            this.rootNamesString = StringUtil.getInstance().EMPTY_STRING;
            this.TOTAL = "Total Selected: ";
            this.backgroundColor = BasicColorFactory.getInstance().GREY.intValue();
        }
    

        public this()
        {
            this.jfields_MultiSelectPaintable();
        }
    

        public override void updateMeasurement(Graphics graphics)
        {
        base.updateMeasurement(graphics);
        Font font = graphics.getFont();
        this.totalWidth = font.stringWidth(this.TOTAL);
        this.textLine2Y = (this.y + font.getHeight());
        }
    

        public virtual void update(BasicArrayList list)
        {
        this.clear();
        int32 size = list.size();
        this.totalCharArray = this.getPrimitiveLongUtil().getCharArray(size);
        for (int32 index = list.size() - 1; index >= 0; index--)
        {
            RTSLayer rtsLayer = ((RTSLayer)(Object)(list.get(index)));
            if (!(this.rootNameList.contains(rtsLayer.getRootName())))
            {
                this.rootNameList.add(rtsLayer.getRootName());
            }
        }
        String COMMA_SEP = CommonSeps.getInstance().COMMA_SEP;
        StringMaker stringBuffer = new StringMaker();
        for (int32 index = this.rootNameList.size() - 1; index >= 0; index--)
        {
            String rootName = ((String)(Object)(this.rootNameList.get(index)));
            stringBuffer.append_(rootName);
            if (index != 0)
            {
                stringBuffer.append_(COMMA_SEP);
            }
        }
        this.rootNamesString = JR.toString(stringBuffer);
        }
    

        public void clear()
        {
        this.rootNameList.clear();
        }
    

        public override void paint(Graphics graphics)
        {
        graphics.setColor(this.backgroundColor);
        graphics.drawRect(this.getX(), this.y, this.getWidth(), this.getHeight());
        graphics.setColor(this.getColor());
        graphics.drawString(this.TOTAL, this.textX, this.y, 0);
        graphics.drawChars(this.totalCharArray, 0, this.getPrimitiveLongUtil().getCurrentTotalDigits(), this.textX + this.totalWidth, this.y, 0);
        graphics.drawString(this.rootNamesString, this.textX, this.textLine2Y, 0);
        }
    }
}

