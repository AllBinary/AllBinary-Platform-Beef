// Generated Code Do Not Modify
namespace AllBinary
{

    public class TimeTypeUtil
    {
        public String NIGHT;
        public String DAY;
        public static TimeTypeUtil instance;

        static this()
        {
            TimeTypeUtil.instance = new TimeTypeUtil();
        }

        public this()
        {
            this.jfields_TimeTypeUtil();
        }

        public void jfields_TimeTypeUtil()
        {
            this.NIGHT = "Night";
            this.DAY = "Day";
        }
    

        public static TimeTypeUtil getInstance()
        {
        return TimeTypeUtil.instance;
        }
    

        public virtual bool isNight()
        {
        int32 hoursOfDay = this.getHourOfDay();
        return (hoursOfDay < 6) || (hoursOfDay > 18);
        }
    

        public virtual int32 getHourOfDay()
        {
        Calendar calendar = Calendar.getInstance();
        return calendar.get(Calendar.HOUR_OF_DAY);
        }
    

        public virtual String getNightOrDay()
        {
        return ((this.isNight()) ? (this.NIGHT) : (this.DAY));
        }
    

        public virtual int32 getHourOfDay(int64 timeInMillis)
        {
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(timeInMillis);
        return calendar.get(Calendar.HOUR_OF_DAY);
        }
    

        public virtual bool isNight(int64 timeInMillis)
        {
        int32 hoursOfDay = this.getHourOfDay(timeInMillis);
        return (hoursOfDay < 6) || (hoursOfDay > 18);
        }
    

        public virtual String getNightOrDay(int64 timeInMillis)
        {
        return ((this.isNight(timeInMillis)) ? (this.NIGHT) : (this.DAY));
        }
    }
}

