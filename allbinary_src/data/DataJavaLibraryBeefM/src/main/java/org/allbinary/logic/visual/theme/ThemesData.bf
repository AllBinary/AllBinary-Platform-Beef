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

    public class ThemesData
    {
        public String NAME;
        public static ThemesData instance;

        static this()
        {
            ThemesData.instance = new ThemesData();
        }

        public void jfields_ThemesData()
        {
            this.NAME = "THEMES_NAME";
        }
    

        public static ThemesData getInstance()
        {
        return ThemesData.instance;
        }
    

        public this()
        {
            this.jfields_ThemesData();
        }
    }
}

