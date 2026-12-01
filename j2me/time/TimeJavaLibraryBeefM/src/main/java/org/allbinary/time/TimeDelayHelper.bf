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

    public class TimeDelayHelper
    {
        public int64 startTime;
        public int64 elapsedTimeAtPause;
        public int32 delay;

        public void jfields_TimeDelayHelper()
        {
            this.startTime = -1;
            this.elapsedTimeAtPause = JLong.MIN_VALUE;
        }
    

        public this(int32 delay)
        {
            this.jfields_TimeDelayHelper();
        this.delay = delay;
        this.setStartTimeTNT();
        }
    

        public virtual bool isTimeTNT()
        {
        int64 currentTime = JSystem.currentTimeMillis();
        if ((currentTime - this.startTime) > this.delay)
        {
            this.startTime = currentTime;
            return true;
        }
        return false;
        }
    

        public virtual bool isTimeSinceTNT(int32 delay)
        {
        int64 currentTime = JSystem.currentTimeMillis();
        if ((currentTime - this.startTime) > delay)
        {
            this.startTime = currentTime;
            return true;
        }
        return false;
        }
    

        public virtual bool isTime(int64 currentTime)
        {
        if ((currentTime - this.startTime) > this.delay)
        {
            this.startTime = currentTime;
            return true;
        }
        return false;
        }
    

        public virtual bool isTimeWithoutReset(int64 currentTime)
        {
        if ((currentTime - this.startTime) > this.delay)
        {
            return true;
        }
        return false;
        }
    

        public virtual bool isTimeSince(int32 delay, int64 currentTime)
        {
        if ((currentTime - this.startTime) > this.delay)
        {
            this.startTime = currentTime;
            return true;
        }
        return false;
        }
    

        public virtual int64 getElapsedTNT()
        {
        return JSystem.currentTimeMillis() - this.startTime;
        }
    

        public virtual int64 getElapsed(int64 currentTime)
        {
        return currentTime - this.startTime;
        }
    

        public virtual bool isElapsed(int64 currentTime, int64 time)
        {
        if (this.getElapsed(currentTime) > time)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual bool isElapsedTNT(int64 time)
        {
        if (this.getElapsedTNT() > time)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual void setStartTime(int64 startTime)
        {
        this.startTime = startTime;
        }
    

        public virtual int64 getStartTime()
        {
        return this.startTime;
        }
    

        public virtual void setStartTimeTNT()
        {
        this.startTime = JSystem.currentTimeMillis();
        }
    

        public virtual void pause()
        {
        this.elapsedTimeAtPause = this.getElapsedTNT();
        this.startTime = JLong.MAX_VALUE;
        }
    

        public virtual bool resume()
        {
        if (this.elapsedTimeAtPause != JLong.MIN_VALUE)
        {
            this.startTime = JSystem.currentTimeMillis() + this.elapsedTimeAtPause;
            this.elapsedTimeAtPause = JLong.MIN_VALUE;
            this.setStartTimeTNT();
            return true;
        }
        return false;
        }
    

        public virtual String toStringAt(int64 currentTime)
        {
        int64 elapsed = this.getElapsed(currentTime);
        if (elapsed > 0)
        {
            CommonLabels commonLabels = CommonLabels.getInstance();
            String elapsedAsString = JLong.toString(elapsed);
            return JR.toString(new StringMaker().append_(commonLabels.START).appendlong(this.startTime).append_(commonLabels.CURRENT).appendlong(currentTime).append_(commonLabels.ELAPSED).append_(elapsedAsString));
        }
        else
        {
            return StringUtil.getInstance().EMPTY_STRING;
        }
        }
    

        public override String toString()
        {
        int64 currentTime = JSystem.currentTimeMillis();
        int64 elapsed = this.getElapsed(currentTime);
        if (elapsed > 0)
        {
            CommonLabels commonLabels = CommonLabels.getInstance();
            String elapsedAsString = JLong.toString(elapsed);
            return JR.toString(new StringMaker().append_(commonLabels.START).appendlong(this.startTime).append_(commonLabels.CURRENT).appendlong(currentTime).append_(commonLabels.ELAPSED).append_(elapsedAsString));
        }
        else
        {
            return StringUtil.getInstance().EMPTY_STRING;
        }
        }
    }
}

