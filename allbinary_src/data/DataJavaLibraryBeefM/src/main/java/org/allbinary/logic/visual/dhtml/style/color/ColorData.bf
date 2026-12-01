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

    public class ColorData
    {
        public String NAME;
        public static ColorData instance;

        static this()
        {
            ColorData.instance = new ColorData();
        }

        public void jfields_ColorData()
        {
            this.NAME = "COLOR_NAME";
        }
    

        public static ColorData getInstance()
        {
        return ColorData.instance;
        }
    

        public this()
        {
            this.jfields_ColorData();
        }
    }
}

