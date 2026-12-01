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

    public class LogData
    {
        public int64 MAX;
        public String extension_;
        public String backupFileExt;
        public String ALLBINARY;
        public String NAME;
        public String DESCRIPTION;

        public this()
        {
            this.jfields_LogData();
        }

        public void jfields_LogData()
        {
            this.MAX = 5000000;
            this.extension_ = "log";
            this.backupFileExt = JR.cat(JR.cat(JR.cat(JR.str(AbPathData.getInstance().EXTENSION_SEP), "bak"), JR.str(AbPathData.getInstance().EXTENSION_SEP)), "txt");
            this.ALLBINARY = "allbinary";
            this.NAME = "LOG_NAME";
            this.DESCRIPTION = "LOG_DESCRIPTION";
        }
    }
}

