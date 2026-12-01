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

    public class LogConfigData
    {
        public String NAME;
        public String DESCRIPTION;
        public String FILE;
        public static LogConfigData instance;

        static this()
        {
            LogConfigData.instance = new LogConfigData();
        }

        public void jfields_LogConfigData()
        {
            this.NAME = "LOG_CONFIG_NAME";
            this.DESCRIPTION = "LOG_CONFIG_DESCRIPTION";
            this.FILE = "LOG_CONFIG_FILE";
        }
    

        public static LogConfigData getInstance()
        {
        return LogConfigData.instance;
        }
    

        public this()
        {
            this.jfields_LogConfigData();
        }
    }
}

