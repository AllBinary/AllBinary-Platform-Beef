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

    public class StyleData
    {
        public String NAME;
        public int32 NAMEMAXLEN;
        public static StyleData instance;

        static this()
        {
            StyleData.instance = new StyleData();
        }

        public void jfields_StyleData()
        {
            this.NAME = "STYLE_NAME";
            this.NAMEMAXLEN = 255;
        }
    

        public static StyleData getInstance()
        {
        return StyleData.instance;
        }
    

        public this()
        {
            this.jfields_StyleData();
        }
    }
}

