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

    public class HtmlMetasData
    {
        public String NAME;
        public static HtmlMetasData instance;

        static this()
        {
            HtmlMetasData.instance = new HtmlMetasData();
        }

        public void jfields_HtmlMetasData()
        {
            this.NAME = "HTMLMETAS_NAME";
        }
    

        public this()
        {
            this.jfields_HtmlMetasData();
        }
    

        public static HtmlMetasData getInstance()
        {
        return HtmlMetasData.instance;
        }
    }
}

