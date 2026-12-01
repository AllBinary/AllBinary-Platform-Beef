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

    public class ColorTemperatureUtil
    {
        public BasicColorFactory basicColorFactory;
        public static ColorTemperatureUtil instance;

        static this()
        {
            ColorTemperatureUtil.instance = new ColorTemperatureUtil();
        }

        public this()
        {
            this.jfields_ColorTemperatureUtil();
        }

        public void jfields_ColorTemperatureUtil()
        {
            this.basicColorFactory = BasicColorFactory.getInstance();
        }
    

        public static ColorTemperatureUtil getInstance()
        {
        return ColorTemperatureUtil.instance;
        }
    

        public virtual BasicColor getBasicColor(int32 thirdTemp)
        {
        BasicColor basicColor = this.basicColorFactory.RED;
        if (thirdTemp > 3700)
        {
            basicColor = this.basicColorFactory.PURPLE;
        }
        else if (thirdTemp > 3200)
        {
            basicColor = this.basicColorFactory.BLUE;
        }
        else if (thirdTemp > 2700)
        {
            basicColor = this.basicColorFactory.PUCE;
        }
        else if (thirdTemp > 2200)
        {
            basicColor = this.basicColorFactory.WHITE;
        }
        else if (thirdTemp > 1700)
        {
            basicColor = this.basicColorFactory.GREEN;
        }
        else if (thirdTemp > 1200)
        {
            basicColor = this.basicColorFactory.YELLOW;
        }
        else if (thirdTemp > 700)
        {
            basicColor = this.basicColorFactory.ORANGE;
        }
        return basicColor;
        }
    }
}

