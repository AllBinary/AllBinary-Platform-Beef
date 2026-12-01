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

    public class AndroidDebug : DebugInterface
    {
        public int64 startTime;
        public bool running;
        public int32 bufferSize;

        public this()
        {
            this.jfields_AndroidDebug();
        }

        public void jfields_AndroidDebug()
        {
            this.startTime = JLong.MAX_VALUE;
            this.running = false;
            this.bufferSize = (32 * 1024) * 1024;
        }
    

        public virtual void start()
        {
        this.setStartTime(JSystem.currentTimeMillis());
        Debug.startMethodTracing("trace", this.bufferSize);
        this.setRunning(true);
        }
    

        public virtual void stop()
        {
        this.startTime = JLong.MAX_VALUE;
        Debug.stopMethodTracing();
        this.setRunning(false);
        }
    

        public virtual int64 getMaxTime()
        {
        return 120000;
        }
    

        public void setStartTime(int64 startTime)
        {
        this.startTime = startTime;
        }
    

        public virtual int64 getStartTime()
        {
        return this.startTime;
        }
    

        public void setRunning(bool running)
        {
        this.running = running;
        }
    

        public virtual bool isRunning()
        {
        return this.running;
        }
    }
}

