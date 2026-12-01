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

    public class LogoData
    {
        public String NAME;
        public String IMAGEPATH;
        public String IMAGEFILENAME;
        public String IMAGE;
        public static LogoData instance;

        static this()
        {
            LogoData.instance = new LogoData();
        }

        public void jfields_LogoData()
        {
            this.NAME = "LOGO_NAME";
            this.IMAGEPATH = "LOGO_IMAGE_PATH";
            this.IMAGEFILENAME = "LOGO_IMAGE_FILE_NAME";
            this.IMAGE = "LOGO_IMAGE";
        }
    

        public static LogoData getInstance()
        {
        return LogoData.instance;
        }
    

        public this()
        {
            this.jfields_LogoData();
        }
    }
}

