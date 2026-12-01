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

    public class BasicColorSetUtil
    {
        public static BasicColorSetUtil instance;

        static this()
        {
            BasicColorSetUtil.instance = new BasicColorSetUtil();
        }
    

        public static BasicColorSetUtil getInstance()
        {
        return BasicColorSetUtil.instance;
        }
    

        public this()
        {
        }
    

        public virtual void setBasicColorP(Graphics graphics, BasicColor basicColor)
        {
        graphics.setColor(basicColor.intValue());
        }
    

        public virtual void setBasicColorP3(Graphics graphics, BasicColor basicColor, int32 value)
        {
        graphics.setColor(value);
        }
    }
}

