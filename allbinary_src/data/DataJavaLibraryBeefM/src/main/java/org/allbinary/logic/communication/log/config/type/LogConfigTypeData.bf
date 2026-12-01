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

    public class LogConfigTypeData
    {
        public String NAME;
        public String DESCRIPTION;
        public static LogConfigTypeData instance;

        static this()
        {
            LogConfigTypeData.instance = new LogConfigTypeData();
        }

        public void jfields_LogConfigTypeData()
        {
            this.NAME = "LOG_CONFIG_TYPE_NAME";
            this.DESCRIPTION = "LOG_CONFIG_TYPE_DESCRIPTION";
        }
    

        public static LogConfigTypeData getInstance()
        {
        return LogConfigTypeData.instance;
        }
    

        public this()
        {
            this.jfields_LogConfigTypeData();
        }
    }
}

