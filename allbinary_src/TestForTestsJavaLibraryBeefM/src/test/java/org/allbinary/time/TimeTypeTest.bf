// Generated Code Do Not Modify
namespace AllBinary
{

    public class TimeTypeTest
    {

        public this()
        {
        }
    

        public static int64 millisForHourLocal(int32 hour)
        {
        Calendar cal = Calendar.getInstance();
        cal.set(Calendar.HOUR_OF_DAY, hour);
        cal.set(Calendar.MINUTE, 0);
        cal.set(Calendar.SECOND, 0);
        cal.set(Calendar.MILLISECOND, 0);
        return cal.getTimeInMillis();
        }
    

        public virtual void isNight_returnsTrue_for_hours_less_than_6()
        {
        for (Object jfe1 in JR.toArray(new int32[] (0, 1, 2, 3, 4, 5)))
        {
            int32 h = (int32)(jfe1);
            
        {
            TimeTypeUtil util = new TestableTimeTypeUtil(h);
            Assertions.assertTrue(util.isNight(), JR.cat("Expected night for hour=", JR.str(h)));
        }
        }
        }
    

        public virtual void isNight_returnsTrue_for_hours_greater_than_18()
        {
        for (Object jfe2 in JR.toArray(new int32[] (19, 20, 21, 22, 23)))
        {
            int32 h = (int32)(jfe2);
            
        {
            TimeTypeUtil util = new TestableTimeTypeUtil(h);
            Assertions.assertTrue(util.isNight(), JR.cat("Expected night for hour=", JR.str(h)));
        }
        }
        }
    

        public virtual void isNight_returnsFalse_for_boundary_hours_6_and_18()
        {
        for (Object jfe3 in JR.toArray(new int32[] (6, 18)))
        {
            int32 h = (int32)(jfe3);
            
        {
            TimeTypeUtil util = new TestableTimeTypeUtil(h);
            Assertions.assertFalse(util.isNight(), JR.cat("Expected day for boundary hour=", JR.str(h)));
        }
        }
        }
    

        public virtual void getNightOrDay_returns_expected_label()
        {
        TimeTypeUtil nightUtil = new TestableTimeTypeUtil(0);
        Assertions.assertEquals(nightUtil.NIGHT, nightUtil.getNightOrDay());
        TimeTypeUtil dayUtil = new TestableTimeTypeUtil(12);
        Assertions.assertEquals(dayUtil.DAY, dayUtil.getNightOrDay());
        }
    

        public virtual void getHourOfDay_long_converts_epoch_to_local_hour()
        {
        TimeTypeUtil util = new TimeTypeUtil();
        for (Object jfe4 in JR.toArray(new int32[] (0, 6, 12, 18, 23)))
        {
            int32 h = (int32)(jfe4);
            
        {
            int64 millis = TimeTypeTest.millisForHourLocal(h);
            Assertions.assertEquals(h, util.getHourOfDay(millis), JR.cat("Hour mismatch for h=", JR.str(h)));
        }
        }
        }
    

        public virtual void isNight_long_expected_ranges()
        {
        TimeTypeUtil util = new TimeTypeUtil();
        for (Object jfe5 in JR.toArray(new int32[] (0, 1, 2, 3, 4, 5, 19, 20, 21, 22, 23)))
        {
            int32 h = (int32)(jfe5);
            
        {
            int64 millis = TimeTypeTest.millisForHourLocal(h);
            Assertions.assertTrue(util.isNight(millis), JR.cat("Expected night for hour=", JR.str(h)));
        }
        }
        for (Object jfe6 in JR.toArray(new int32[] (6, 7, 12, 18)))
        {
            int32 h = (int32)(jfe6);
            
        {
            int64 millis = TimeTypeTest.millisForHourLocal(h);
            Assertions.assertFalse(util.isNight(millis), JR.cat("Expected day for hour=", JR.str(h)));
        }
        }
        }
    

        public virtual void getNightOrDay_long_consistency()
        {
        TimeTypeUtil util = new TimeTypeUtil();
        int64 nightMillis = TimeTypeTest.millisForHourLocal(0);
        int64 dayMillis = TimeTypeTest.millisForHourLocal(12);
        Assertions.assertEquals(util.NIGHT, util.getNightOrDay(nightMillis));
        Assertions.assertEquals(util.DAY, util.getNightOrDay(dayMillis));
        }
    

        public virtual void boundaries_day_for_long_based_api()
        {
        TimeTypeUtil util = new TimeTypeUtil();
        for (Object jfe7 in JR.toArray(new int32[] (6, 18)))
        {
            int32 h = (int32)(jfe7);
            
        {
            int64 millis = TimeTypeTest.millisForHourLocal(h);
            Assertions.assertFalse(util.isNight(millis));
            Assertions.assertEquals(util.DAY, util.getNightOrDay(millis));
        }
        }
        }
    

        public virtual void constants_accessible_and_stable()
        {
        TimeTypeUtil util = new TimeTypeUtil();
        Assertions.assertEquals("Night", util.NIGHT);
        Assertions.assertEquals("Day", util.DAY);
        }
    

        public virtual void getInstance_returns_same_singleton()
        {
        TimeTypeUtil a = TimeTypeUtil.getInstance();
        TimeTypeUtil b = TimeTypeUtil.getInstance();
        Assertions.assertSame(a, b);
        }
    }

    public class TestableTimeTypeUtil : TimeTypeUtil
    {
        public int32 hour;
        

        public this(int32 hour)
        {
            this.hour = hour;
        }
        

        public virtual int32 getHourOfDay()
        {
            return this.hour;
        }
    }
}

