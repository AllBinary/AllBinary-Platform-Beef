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

    public class PositionWidget : BasicHud
    {
        public int32 position;
        public String positionString;

        public void jfields_PositionWidget()
        {
            this.positionString = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this(int32 position, int32 location, int32 direction, BasicColor basicColor) : base(location, direction, 2, basicColor)
        {
            this.jfields_PositionWidget();
        
        this.updateMaxHeight = 10;
        this.updateMaxWidth = 40;
        }
    

        public virtual int32 get()
        {
        return this.position;
        }
    

        public virtual void set(int32 position)
        {
        this.position = position;
        this.positionString = PositionWidget.toString(this.get());
        }
    

        public virtual void paint(Graphics graphics)
        {
        base.paintString(graphics, this.positionString);
        }
    

        public static String toString(int32 position)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(JInteger.toString(position));
        if (position == 1)
        {
            stringBuffer.append_("st");
        }
        else if (position == 2)
        {
            stringBuffer.append_("nd");
        }
        else if (position == 3)
        {
            stringBuffer.append_("rd");
        }
        else
        {
            stringBuffer.append_("th");
        }
        return JR.toString(stringBuffer);
        }
    }
}

