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

    public class LapWidget : BasicHud
    {
        public String LAP_STR;
        public String OF_STR;
        public String string_;

        public void jfields_LapWidget()
        {
            this.LAP_STR = "Lap ";
            this.OF_STR = " of ";
            this.string_ = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this(int32 location, int32 direction, BasicColor basicColor) : base(location, direction, 2, basicColor)
        {
            this.jfields_LapWidget();
        
        this.updateMaxHeight = 15;
        this.updateMaxWidth = 40;
        }
    

        public virtual void update(LapInfo lapInfo)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(this.LAP_STR);
        stringBuffer.appendint(lapInfo.getCurrentLap());
        stringBuffer.append_(this.OF_STR);
        stringBuffer.appendint(lapInfo.getTotalLaps());
        this.string_ = JR.toString(stringBuffer);
        }
    

        public virtual void paint(Graphics graphics)
        {
        base.paintString(graphics, this.string_);
        }
    }
}

