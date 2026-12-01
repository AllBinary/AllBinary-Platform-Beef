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

    public class HudTimer
    {
        public int64 startTime;
        public int64 hundredthTime;
        public int64 maxTime;
        public int64 modifier;
        public char16[] hundrethsString;
        public int32 totalDigits;
        public PrimitiveLongUtil primitiveLongUtil;
        public char16[] MAX;
        public GameTickTimeDelayHelper gameTickTimeDelayHelper;

        public void jfields_HudTimer()
        {
            this.startTime = -1;
            this.hundrethsString = PrimitiveLongSingleton.getInstance().ZERO;
            this.totalDigits = 1;
            this.MAX = new char16[] (((char16)'L'), ((char16)'O'), ((char16)'L'));
            this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        }
    

        public this(int32 maxTime)
        {
            this.jfields_HudTimer();
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(maxTime);
        this.maxTime = ((int64)(maxTime));
        }
    

        public virtual void start()
        {
        this.hundredthTime = 0;
        this.startTime = this.gameTickTimeDelayHelper.startTime;
        }
    

        public virtual int64 get()
        {
        return this.hundredthTime;
        }
    

        public virtual void update()
        {
        int64 lastLowerTime = this.hundredthTime;
        int64 currentTime = ((this.modifier + this.gameTickTimeDelayHelper.startTime) - this.startTime);
        if (currentTime < 0)
        {
            currentTime = 0;
        }
        this.hundredthTime = currentTime / 100;
        if (this.hundredthTime >= this.maxTime)
        {
            if (this.startTime > 0)
            {
                this.hundrethsString = this.MAX;
            }
        }
        else if (lastLowerTime != this.hundredthTime)
        {
            this.hundrethsString = this.primitiveLongUtil.getCharArray(((int32)(this.hundredthTime)));
            this.totalDigits = this.primitiveLongUtil.getCurrentTotalDigits();
        }
        }
    

        public virtual void reduce(int32 value)
        {
        this.modifier -= value;
        }
    

        public virtual void add(int32 value)
        {
        this.modifier += value;
        }
    

        public virtual char16[] getTimeChars()
        {
        return this.hundrethsString;
        }
    

        public virtual int32 getCurrentTotalDigits()
        {
        return this.totalDigits;
        }
    }
}

