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

    public class HtmlMetaAttributesData
    {
        public String NAME_VALUE;
        public String HTTP_EQUIV_VALUE;
        public static HtmlMetaAttributesData instance;

        static this()
        {
            HtmlMetaAttributesData.instance = new HtmlMetaAttributesData();
        }

        public void jfields_HtmlMetaAttributesData()
        {
            this.NAME_VALUE = "name";
            this.HTTP_EQUIV_VALUE = "http-equiv";
        }
    

        public static HtmlMetaAttributesData getInstance()
        {
        return HtmlMetaAttributesData.instance;
        }
    

        public this()
        {
            this.jfields_HtmlMetaAttributesData();
        }
    }
}

