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

    public class ColorUtil
    {
        public static ColorUtil instance;

        static this()
        {
            ColorUtil.instance = new ColorUtil();
        }

        public this()
        {
        }
    

        public static ColorUtil getInstance()
        {
        return ColorUtil.instance;
        }
    

        public virtual bool isGreyishOrWhiteLike(Color color)
        {
        if (((JMath.abs(color.getRed() - color.getGreen()) > 20) || (JMath.abs(color.getRed() - color.getBlue()) > 20)) || (JMath.abs(color.getGreen() - color.getBlue()) > 20))
        {
            return false;
        }
        return true;
        }
    

        public virtual bool isDark(Color color)
        {
        if (((color.getRed() < 0x77) && (color.getRed() < 0x77)) && (color.getRed() < 0x77))
        {
            return true;
        }
        return false;
        }
    }
}

