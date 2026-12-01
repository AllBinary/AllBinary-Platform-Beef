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

    public class HtmlMetaAttributeDataFactory
    {
        public HtmlMetaAttributeData NAME;
        public HtmlMetaAttributeData HTTP_EQUIV;
        public HtmlMetaAttributeData CONTENT;
        public static HtmlMetaAttributeDataFactory instance;

        static this()
        {
            HtmlMetaAttributeDataFactory.instance = new HtmlMetaAttributeDataFactory();
        }

        public void jfields_HtmlMetaAttributeDataFactory()
        {
            this.NAME = new HtmlMetaAttributeData(0, "HTMLMETA_ATTRIBUTE_NAME");
            this.HTTP_EQUIV = new HtmlMetaAttributeData(1, "HTMLMETA_ATTRIBUTE_HTTPEQUIV");
            this.CONTENT = new HtmlMetaAttributeData(2, "HTMLMETA_ATTRIBUTE_CONTENT");
        }
    

        public static HtmlMetaAttributeDataFactory getInstance()
        {
        return HtmlMetaAttributeDataFactory.instance;
        }
    

        public this()
        {
            this.jfields_HtmlMetaAttributeDataFactory();
        }
    }
}

