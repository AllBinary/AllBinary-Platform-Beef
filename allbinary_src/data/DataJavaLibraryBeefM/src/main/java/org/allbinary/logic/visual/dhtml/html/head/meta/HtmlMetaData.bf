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

    public class HtmlMetaData
    {
        public String NAME;
        public String LABEL;
        public String VALUE;
        public static HtmlMetaData instance;

        static this()
        {
            HtmlMetaData.instance = new HtmlMetaData();
        }

        public void jfields_HtmlMetaData()
        {
            this.NAME = "HTMLMETA_NAME";
            this.LABEL = "HTMLMETA_LABEL";
            this.VALUE = "meta";
        }
    

        public this()
        {
            this.jfields_HtmlMetaData();
        }
    

        public static HtmlMetaData getInstance()
        {
        return HtmlMetaData.instance;
        }
    }
}

