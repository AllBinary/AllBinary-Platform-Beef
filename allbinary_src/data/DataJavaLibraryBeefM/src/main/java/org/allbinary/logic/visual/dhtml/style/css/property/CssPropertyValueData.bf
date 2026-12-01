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

    public class CssPropertyValueData
    {
        public String NAME;
        public static CssPropertyValueData instance;

        static this()
        {
            CssPropertyValueData.instance = new CssPropertyValueData();
        }

        public void jfields_CssPropertyValueData()
        {
            this.NAME = "CSS_PROPERTY_VALUE";
        }
    

        public static CssPropertyValueData getInstance()
        {
        return CssPropertyValueData.instance;
        }
    

        public this()
        {
            this.jfields_CssPropertyValueData();
        }
    }
}

