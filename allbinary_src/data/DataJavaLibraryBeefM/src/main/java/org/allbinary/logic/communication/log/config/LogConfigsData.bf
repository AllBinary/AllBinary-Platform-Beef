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

    public class LogConfigsData
    {
        public String NAME;
        public static LogConfigsData instance;

        static this()
        {
            LogConfigsData.instance = new LogConfigsData();
        }

        public this()
        {
            this.jfields_LogConfigsData();
        }

        public void jfields_LogConfigsData()
        {
            this.NAME = "LOG_CONFIGS_NAME";
        }
    

        public static LogConfigsData getInstance()
        {
        return LogConfigsData.instance;
        }
    }
}

