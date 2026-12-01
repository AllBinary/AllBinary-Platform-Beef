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

    public class TimeData
    {
        public String NAME;
        public String START;
        public String END;
        public static TimeData instance;

        static this()
        {
            TimeData.instance = new TimeData();
        }

        public void jfields_TimeData()
        {
            this.NAME = "TIME_NAME";
            this.START = "TIME_START";
            this.END = "TIME_END";
        }
    

        public static TimeData getInstance()
        {
        return TimeData.instance;
        }
    

        public this()
        {
            this.jfields_TimeData();
        }
    }
}

