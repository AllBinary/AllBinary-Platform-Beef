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

    public class TitleData
    {
        public String NAME;
        public String TEXT;
        public String VIEWNAMEKEY;
        public int32 MAXLEN;
        public static TitleData instance;

        static this()
        {
            TitleData.instance = new TitleData();
        }

        public void jfields_TitleData()
        {
            this.NAME = "TITLE_NAME";
            this.TEXT = "TITLE_TEXT";
            this.VIEWNAMEKEY = "Title";
            this.MAXLEN = 255;
        }
    

        public static TitleData getInstance()
        {
        return TitleData.instance;
        }
    

        public this()
        {
            this.jfields_TitleData();
        }
    }
}

