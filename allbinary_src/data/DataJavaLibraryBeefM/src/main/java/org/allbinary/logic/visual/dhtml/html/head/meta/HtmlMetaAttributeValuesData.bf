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

    public class HtmlMetaAttributeValuesData
    {
        public String ABSTRACT;
        public String DESCRIPTION;
        public String KEYWORDS;
        public static HtmlMetaAttributeValuesData instance;

        static this()
        {
            HtmlMetaAttributeValuesData.instance = new HtmlMetaAttributeValuesData();
        }

        public void jfields_HtmlMetaAttributeValuesData()
        {
            this.ABSTRACT = "abstract";
            this.DESCRIPTION = "description";
            this.KEYWORDS = "keywords";
        }
    

        public static HtmlMetaAttributeValuesData getInstance()
        {
        return HtmlMetaAttributeValuesData.instance;
        }
    

        public this()
        {
            this.jfields_HtmlMetaAttributeValuesData();
        }
    }
}

