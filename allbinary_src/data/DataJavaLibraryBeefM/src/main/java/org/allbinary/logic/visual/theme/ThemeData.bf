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

    public class ThemeData
    {
        public String NAME;
        public String PATH;
        public String PREVIEW_IMAGE_NAME;
        public String PREVIEW_IMAGE_PATH;
        public static ThemeData instance;

        static this()
        {
            ThemeData.instance = new ThemeData();
        }

        public void jfields_ThemeData()
        {
            this.NAME = "THEME_NAME";
            this.PATH = "THEME_PATH";
            this.PREVIEW_IMAGE_NAME = "THEME_PREVIEW_IMAGE_NAME";
            this.PREVIEW_IMAGE_PATH = "THEME_PREVIEW_IMAGE_PATH";
        }
    

        public static ThemeData getInstance()
        {
        return ThemeData.instance;
        }
    

        public this()
        {
            this.jfields_ThemeData();
        }
    }
}

