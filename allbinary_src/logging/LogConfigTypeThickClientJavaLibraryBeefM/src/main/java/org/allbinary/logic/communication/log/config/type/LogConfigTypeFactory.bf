// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class LogConfigTypeFactory
    {
        public String NO_DESCRIPTION;
        public LogConfigType OS;
        public LogConfigType FACTORYERROR;
        public LogConfigType FILE;
        public LogConfigType FILEERROR;
        public LogConfigType IDLOGGING;
        public LogConfigType REPLACE;
        public LogConfigType REPLACE_INFO;
        public LogConfigType REPLACEERROR;
        public static LogConfigTypeFactory instance;

        static this()
        {
            LogConfigTypeFactory.instance = new LogConfigTypeFactory();
        }

        public void jfields_LogConfigTypeFactory()
        {
            this.NO_DESCRIPTION = "No Description";
            this.OS = new LogConfigType("Operating System", this.NO_DESCRIPTION);
            this.FACTORYERROR = new LogConfigType("Factory Error", this.NO_DESCRIPTION);
            this.FILE = new LogConfigType("File", this.NO_DESCRIPTION);
            this.FILEERROR = new LogConfigType("File Error", this.NO_DESCRIPTION);
            this.IDLOGGING = new LogConfigType("ID Logging", this.NO_DESCRIPTION);
            this.REPLACE = new LogConfigType("Replace", this.NO_DESCRIPTION);
            this.REPLACE_INFO = new LogConfigType("Replace Info", this.NO_DESCRIPTION);
            this.REPLACEERROR = new LogConfigType("Replace Error", this.NO_DESCRIPTION);
        }
    

        public static LogConfigTypeFactory getInstance()
        {
        return LogConfigTypeFactory.instance;
        }
    

        public this()
        {
            this.jfields_LogConfigTypeFactory();
        LogConfigTypes.LOGGING.add(this.OS);
        LogConfigTypes.LOGGING.add(this.FACTORYERROR);
        }
    }
}

