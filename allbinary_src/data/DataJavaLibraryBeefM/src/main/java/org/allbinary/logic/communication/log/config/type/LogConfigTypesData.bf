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

    public class LogConfigTypesData
    {
        public String NAME;
        public String DESCRIPTION;
        public static LogConfigTypesData instance;

        static this()
        {
            LogConfigTypesData.instance = new LogConfigTypesData();
        }

        public this()
        {
            this.jfields_LogConfigTypesData();
        }

        public void jfields_LogConfigTypesData()
        {
            this.NAME = "LOG_CONFIG_TYPES_NAME";
            this.DESCRIPTION = "LOG_CONFIG_TYPES_DESCRIPTION";
        }
    

        public static LogConfigTypesData getInstance()
        {
        return LogConfigTypesData.instance;
        }
    }
}

