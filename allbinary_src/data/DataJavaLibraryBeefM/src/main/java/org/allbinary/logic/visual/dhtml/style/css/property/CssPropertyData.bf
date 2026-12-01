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

    public class CssPropertyData
    {
        public String NAME;
        public String VALUES;
        public static CssPropertyData instance;

        static this()
        {
            CssPropertyData.instance = new CssPropertyData();
        }

        public void jfields_CssPropertyData()
        {
            this.NAME = "CSS_PROPERTY_NAME";
            this.VALUES = "CSS_PROPERTY_VALUES";
        }
    

        public static CssPropertyData getInstance()
        {
        return CssPropertyData.instance;
        }
    

        public this()
        {
            this.jfields_CssPropertyData();
        }
    }
}

