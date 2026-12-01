// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class GameTickTimeDelayHelper
    {
        public int64 timeDelta;
        public int64 startTime;
        public int64 lastStartTime;
    

        public this(int64 startTime)
        {
        this.startTime = startTime;
        this.lastStartTime = 0;
        }
    

        public virtual int64 setStartTime()
        {
        this.startTime = JSystem.currentTimeMillis();
        return this.startTime;
        }
    

        public virtual void loop()
        {
        if (this.lastStartTime == JLong.MIN_VALUE)
        {
            this.timeDelta = 0;
        }
        else
        {
            this.timeDelta = JSystem.currentTimeMillis() - this.lastStartTime;
        }
        }
    

        public virtual int64 getTimeFromStart()
        {
        return this.startTime - this.lastStartTime;
        }
    }
}

