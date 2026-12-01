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

    public class TimeUtil
    {
        public static TimeUtil instance;
        public static Calendar calendar;

        static this()
        {
            TimeUtil.instance = new TimeUtil();
            TimeUtil.calendar = Calendar.getInstance();
        }

        public this()
        {
        }
    

        public static TimeUtil getInstance()
        {
        return TimeUtil.instance;
        }
    

        public virtual void setCalendar(Calendar calendar, String yearString, String monthString, String dayString, String hourString)
        {
        int32 year = JR.intValue(JR.boxInteger(yearString));
        int32 month = JR.intValue(JR.boxInteger(monthString));
        int32 day = JR.intValue(JR.boxInteger(dayString));
        int32 hour = JR.intValue(JR.boxInteger(hourString));
        calendar.set(year, month, day, hour, 0);
        }
    

        public virtual void setCalendarWithTime(Calendar calendar, String yearString, String monthString, String dayString, String hourString, String minuteString, String secondString)
        {
        int32 year = JR.intValue(JR.boxInteger(yearString));
        int32 month = JR.intValue(JR.boxInteger(monthString));
        int32 day = JR.intValue(JR.boxInteger(dayString));
        int32 hour = JR.intValue(JR.boxInteger(hourString));
        int32 minute = JR.intValue(JR.boxInteger(minuteString));
        int32 second = JR.intValue(JR.boxInteger(secondString));
        calendar.set(year, month, day, hour, minute, second);
        }
    

        public virtual void setExpirationCalendar(Calendar calendar, String yearsString, String monthsString, String daysString, String hoursString, String minutesString, String secondsString)
        {
        int32 year = calendar.get(Calendar.YEAR) + JR.intValue(JR.boxInteger(yearsString));
        int32 month = calendar.get(Calendar.MONTH) + JR.intValue(JR.boxInteger(monthsString));
        int32 day = calendar.get(Calendar.DAY_OF_MONTH) + JR.intValue(JR.boxInteger(daysString));
        int32 hour = calendar.get(Calendar.HOUR) + JR.intValue(JR.boxInteger(hoursString));
        int32 minute = calendar.get(Calendar.MINUTE) + JR.intValue(JR.boxInteger(minutesString));
        int32 second = calendar.get(Calendar.SECOND) + JR.intValue(JR.boxInteger(secondsString));
        calendar.set(year, month, day, hour, minute, second);
        }
    

        public virtual int64 getTotalTime(String yearString, String monthString, String dayString, String hourString, String minuteString, String secondString)
        {
        int64 time = TimeUtil.calendar.getTimeInMillis();
        this.setExpirationCalendar(TimeUtil.calendar, yearString, monthString, dayString, hourString, minuteString, secondString);
        int64 timeDelta = TimeUtil.calendar.getTimeInMillis();
        return timeDelta - time;
        }
    }
}

