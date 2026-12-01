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

    public class AndroidGameStatistics : BaseGameStatistics
    {
        public BaseViewWrapper view;
        public int64 totalOnDraws;
        public String[] ANDROID_STRING_ARRAY;
        public String TOTAL_ONDRAWS;
        public String ONDRAWS_RATE;

        public void jfields_AndroidGameStatistics()
        {
            this.view = BaseViewWrapper.NULL_VIEW_WRAPPER;
            this.ANDROID_STRING_ARRAY = new String[14];
            this.TOTAL_ONDRAWS = " Total onDraws: ";
            this.ONDRAWS_RATE = " onDraws(/10) Sec: ";
        }
    

        public this()
        {
            this.jfields_AndroidGameStatistics();
        StringUtil stringUtil = StringUtil.getInstance();
        for (int32 index = 0; index < ((int32)this.ANDROID_STRING_ARRAY.Count); index++)
        {
            this.ANDROID_STRING_ARRAY[index] = stringUtil.EMPTY_STRING;
        }
        }
    

        public virtual void initView(View view)
        {
        base.init();
        this.view = new ViewWrapper(view);
        this.totalOnDraws = 0;
        }
    

        public override void process()
        {
        this.view.postInvalidate();
        }
    

        public virtual void nextOnDraw()
        {
        this.totalOnDraws++;
        }
    

        public override String[] toStringArray()
        {
        String[] stringArray = base.toStringArray();
        for (int32 index = 0; index < ((int32)stringArray.Count); index++)
        {
            this.ANDROID_STRING_ARRAY[index] = stringArray[index];
        }
        int64 totalTime = this.getTimeDelayHelper().getElapsed(this.gameTickTimeDelayHelper.startTime);
        totalTime = (totalTime / 10000);
        this.ANDROID_STRING_ARRAY[10] = this.TOTAL_ONDRAWS;
        this.ANDROID_STRING_ARRAY[11] = JLong.toString(this.totalOnDraws);
        this.ANDROID_STRING_ARRAY[12] = this.ONDRAWS_RATE;
        this.ANDROID_STRING_ARRAY[13] = JLong.toString(this.totalOnDraws / totalTime);
        return this.ANDROID_STRING_ARRAY;
        }
    

        public override String toString()
        {
        int64 totalTime = this.getTimeDelayHelper().getElapsed(this.gameTickTimeDelayHelper.startTime);
        totalTime = (totalTime / 1000);
        if (totalTime > 0)
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(base.toStringAt(totalTime));
            if (this.totalOnDraws > 0)
            {
                stringBuffer.append_(this.TOTAL_ONDRAWS);
                stringBuffer.append_(JLong.toString(this.totalOnDraws));
                stringBuffer.append_(this.ONDRAWS_RATE);
                String drawsOverTime = JLong.toString(this.totalOnDraws / totalTime);
                stringBuffer.append_(drawsOverTime);
            }
            return JR.toString(stringBuffer);
        }
        else
        {
            return this.NOT;
        }
        }
    }
}

