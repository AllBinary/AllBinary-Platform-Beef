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

    public class TimeStampUtil
    {
        public SimpleDateFormat simpleDataFormat;
        public static TimeStampUtil instance;

        static this()
        {
            TimeStampUtil.instance = new TimeStampUtil();
        }

        public void jfields_TimeStampUtil()
        {
            this.simpleDataFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS");
        }
    

        public static TimeStampUtil getInstance()
        {
        return TimeStampUtil.instance;
        }
    

        public this()
        {
            this.jfields_TimeStampUtil();
        }
    

        public virtual String getAsString()
        {
        Calendar calendar = Calendar.getInstance();
        Date date = calendar.getTime();
        return this.simpleDataFormat.format(date);
        }
    }
}

