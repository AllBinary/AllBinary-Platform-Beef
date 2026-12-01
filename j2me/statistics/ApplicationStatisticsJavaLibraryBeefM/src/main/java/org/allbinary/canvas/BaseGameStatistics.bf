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

    public class BaseGameStatistics
    {
        public TimeDelayHelper timeDelayHelper;
        public TimeDelayHelper updateDelayHelper;
        public int64 totalRefreshes;
        public int64 totalFrames;
        public GameTickTimeDelayHelper gameTickTimeDelayHelper;
        public int32 DEFAULT_SCALE_FACTOR;
        public String NOT;
        public String EMPTY_STRING;
        public String[] STRING_ARRAY;
        public char16 SPACE_CHAR;
        public char16 PLUS_CHAR;
        public char16 X_CHAR;
        public char16[][] CHAR_ARRAY;
        public PrimitiveLongSingleton primitiveLongSingleton;

        public void jfields_BaseGameStatistics()
        {
            this.timeDelayHelper = new TimeDelayHelper(JInteger.MAX_VALUE);
            this.updateDelayHelper = new TimeDelayHelper(2000);
            this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
            this.DEFAULT_SCALE_FACTOR = ScaleFactorFactory.getInstance().DEFAULT_SCALE_FACTOR;
            this.NOT = "Not enough Time to Calculate";
            this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
            this.STRING_ARRAY = new String[] (" Total Time: ", this.EMPTY_STRING, " Total Frames: ", this.EMPTY_STRING, " Frames/10 Sec: ", this.EMPTY_STRING, " Total Paints: ", this.EMPTY_STRING, " Paints/10 Sec: ", this.EMPTY_STRING);
            this.SPACE_CHAR = ((char16)' ');
            this.PLUS_CHAR = ((char16)'+');
            this.X_CHAR = ((char16)'X');
            this.CHAR_ARRAY = new char16[][] (new char16[] (((char16)'F'), ((char16)'r'), ((char16)'a'), ((char16)'m'), ((char16)'e'), ((char16)'s'), ((char16)'/'), ((char16)'1'), ((char16)'0'), ((char16)' '), ((char16)'S'), ((char16)'e'), ((char16)'c'), ((char16)':')), new char16[] (((char16)'X'), ((char16)'X')), new char16[] (((char16)'P'), ((char16)'a'), ((char16)'i'), ((char16)'n'), ((char16)'t'), ((char16)'s'), ((char16)'/'), ((char16)'1'), ((char16)'0'), ((char16)' '), ((char16)'S'), ((char16)'e'), ((char16)'c'), ((char16)':')), new char16[] (((char16)'X'), ((char16)'X')));
            this.primitiveLongSingleton = PrimitiveLongSingleton.getInstance();
        }
    

        public this()
        {
            this.jfields_BaseGameStatistics();
        }
    

        public virtual void init()
        {
        this.timeDelayHelper.setStartTimeTNT();
        this.totalRefreshes = 0;
        this.totalFrames = 0;
        }
    

        public virtual void add(String string_)
        {
        }
    

        public virtual void process()
        {
        }
    

        public virtual void nextFrame()
        {
        this.totalFrames++;
        }
    

        public virtual void nextRefresh()
        {
        this.totalRefreshes++;
        }
    

        public virtual int16 getRefreshRate()
        {
        int64 elapsed = this.timeDelayHelper.getElapsed(this.gameTickTimeDelayHelper.startTime);
        if (elapsed > 1)
        {
            int16 time = ((int16)((this.totalRefreshes / (elapsed >> this.DEFAULT_SCALE_FACTOR))));
            return time;
        }
        else
        {
            return 0;
        }
        }
    

        public virtual TimeDelayHelper getTimeDelayHelper()
        {
        return this.timeDelayHelper;
        }
    

        public virtual char16[][] to2DCharArray()
        {
        int64 totalTime = this.timeDelayHelper.getElapsed(this.gameTickTimeDelayHelper.startTime);
        totalTime = (totalTime >> this.DEFAULT_SCALE_FACTOR);
        if ((totalTime > 0) && this.updateDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime))
        {
            int32 framesPerSec = ((int32)((this.totalFrames / totalTime)));
            if (framesPerSec < 10)
            {
                this.CHAR_ARRAY[1][0] = this.SPACE_CHAR;
                this.CHAR_ARRAY[1][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[framesPerSec];
            }
            else if (framesPerSec < 100)
            {
                int32 tens = framesPerSec / 10;
                int32 removeTens = tens * 10;
                this.CHAR_ARRAY[1][0] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[tens];
                this.CHAR_ARRAY[1][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[framesPerSec - removeTens];
            }
            else
            {
                this.CHAR_ARRAY[1][0] = this.PLUS_CHAR;
                this.CHAR_ARRAY[1][1] = this.PLUS_CHAR;
            }
            int32 refreshesPerSec = ((int32)((this.totalRefreshes / totalTime)));
            if (refreshesPerSec < 10)
            {
                this.CHAR_ARRAY[3][0] = this.X_CHAR;
                this.CHAR_ARRAY[3][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[refreshesPerSec];
            }
            else if (refreshesPerSec < 100)
            {
                int32 tens = refreshesPerSec / 10;
                int32 removeTens = tens * 10;
                this.CHAR_ARRAY[3][0] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[refreshesPerSec / 10];
                this.CHAR_ARRAY[3][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[refreshesPerSec - removeTens];
            }
            else
            {
                this.CHAR_ARRAY[3][0] = this.PLUS_CHAR;
                this.CHAR_ARRAY[3][1] = this.PLUS_CHAR;
            }
        }
        return this.CHAR_ARRAY;
        }
    

        public virtual String[] toStringArray()
        {
        int64 totalTime = this.timeDelayHelper.getElapsed(this.gameTickTimeDelayHelper.startTime);
        totalTime = (totalTime / 10000);
        if (totalTime > 0)
        {
            this.STRING_ARRAY[1] = JLong.toString(totalTime);
            this.STRING_ARRAY[3] = JLong.toString(this.totalFrames);
            this.STRING_ARRAY[5] = JLong.toString(this.totalFrames / totalTime);
            this.STRING_ARRAY[7] = JLong.toString(this.totalRefreshes);
            this.STRING_ARRAY[9] = JLong.toString(this.totalRefreshes / totalTime);
        }
        else
        {
            String string_ = this.EMPTY_STRING;
            this.STRING_ARRAY[1] = string_;
            this.STRING_ARRAY[3] = string_;
            this.STRING_ARRAY[5] = string_;
            this.STRING_ARRAY[7] = string_;
            this.STRING_ARRAY[9] = string_;
        }
        return this.STRING_ARRAY;
        }
    

        public virtual String toStringAt(int64 totalTime)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.STRING_ARRAY[0]);
        stringBuffer.appendlong(totalTime);
        stringBuffer.append_(this.STRING_ARRAY[2]);
        stringBuffer.appendlong(this.totalFrames);
        stringBuffer.append_(this.STRING_ARRAY[4]);
        stringBuffer.appendlong(this.totalFrames / totalTime);
        if (this.totalRefreshes > 0)
        {
            stringBuffer.append_(this.STRING_ARRAY[6]);
            stringBuffer.appendlong(this.totalRefreshes);
            stringBuffer.append_(this.STRING_ARRAY[8]);
            stringBuffer.appendlong(this.totalRefreshes / totalTime);
            stringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        }
        return JR.toString(stringBuffer);
        }
    

        public override String toString()
        {
        int64 totalTime = this.timeDelayHelper.getElapsed(this.gameTickTimeDelayHelper.startTime);
        totalTime = (totalTime / 1000);
        if (totalTime > 0)
        {
            return this.toStringAt(totalTime);
        }
        else
        {
            return this.NOT;
        }
        }
    }
}

