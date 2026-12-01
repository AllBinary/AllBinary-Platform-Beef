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
        public static TimeStampUtil instance;

        static this()
        {
            TimeStampUtil.instance = new TimeStampUtil();
        }
    

        public static TimeStampUtil getInstance()
        {
        return TimeStampUtil.instance;
        }
    

        public this()
        {
        }
    

        public virtual String getAsString()
        {
        DateTimeFormat simpleDataFormat = DateTimeFormat.getFormat("yyyy-MM-dd HH:mm:ss.SSS");
        Date date = new Date();
        return simpleDataFormat.format(date);
        }
    }
}

