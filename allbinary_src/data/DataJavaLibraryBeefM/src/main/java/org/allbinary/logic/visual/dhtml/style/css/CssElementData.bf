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

    public class CssElementData
    {
        public String NAME;
        public static CssElementData instance;

        static this()
        {
            CssElementData.instance = new CssElementData();
        }

        public void jfields_CssElementData()
        {
            this.NAME = "CSS_ELEMENT_NAME";
        }
    

        public static CssElementData getInstance()
        {
        return CssElementData.instance;
        }
    

        public this()
        {
            this.jfields_CssElementData();
        }
    }
}

