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

    public class FontFamilyData
    {
        public String NAME;
        public String VALUE;
        public static FontFamilyData instance;

        static this()
        {
            FontFamilyData.instance = new FontFamilyData();
        }

        public void jfields_FontFamilyData()
        {
            this.NAME = "FONT_FAMILY_NAME";
            this.VALUE = "font-family";
        }
    

        public static FontFamilyData getInstance()
        {
        return FontFamilyData.instance;
        }
    

        public this()
        {
            this.jfields_FontFamilyData();
        }
    }
}

