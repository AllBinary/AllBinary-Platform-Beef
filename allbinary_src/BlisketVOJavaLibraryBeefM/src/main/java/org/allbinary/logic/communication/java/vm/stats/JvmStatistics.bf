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

    public class JvmStatistics
    {
        public Runtime runtime;
    

        public this()
        {
        this.runtime = Runtime.getRuntime();
        }
    

        public virtual int64 getFreeMemoryBytes()
        {
        return this.runtime.freeMemory();
        }
    

        public virtual int64 getFreeMemoryKilobytes()
        {
        return this.getFreeMemoryBytes() / 1024;
        }
    

        public virtual int64 getFreeMemoryMegabytes()
        {
        return this.getFreeMemoryKilobytes() / 1024;
        }
    

        public virtual int64 getMaxMemoryBytes()
        {
        return this.runtime.maxMemory();
        }
    

        public virtual int64 getMaxMemoryKilobytes()
        {
        return this.getMaxMemoryBytes() / 1024;
        }
    

        public virtual int64 getMaxMemoryMegabytes()
        {
        return this.getMaxMemoryKilobytes() / 1024;
        }
    

        public virtual int64 getTotalMemoryBytes()
        {
        return this.runtime.totalMemory();
        }
    

        public virtual int64 getTotalMemoryKilobytes()
        {
        return this.getTotalMemoryBytes() / 1024;
        }
    

        public virtual int64 getTotalMemoryMegabytes()
        {
        return this.getTotalMemoryKilobytes() / 1024;
        }
    

        public virtual Object getFreeMemoryBytesLong()
        {
        return JR.boxLong(this.getFreeMemoryBytes());
        }
    

        public virtual Object getFreeMemoryKilobytesLong()
        {
        return JR.boxLong(this.getFreeMemoryKilobytes());
        }
    

        public virtual Object getFreeMemoryMegabytesLong()
        {
        return JR.boxLong(this.getFreeMemoryMegabytes());
        }
    

        public virtual Object getMaxMemoryBytesLong()
        {
        return JR.boxLong(this.getMaxMemoryBytes());
        }
    

        public virtual Object getMaxMemoryKilobytesLong()
        {
        return JR.boxLong(this.getMaxMemoryKilobytes());
        }
    

        public virtual Object getMaxMemoryMegabytesLong()
        {
        return JR.boxLong(this.getMaxMemoryMegabytes());
        }
    

        public virtual Object getTotalMemoryBytesLong()
        {
        return JR.boxLong(this.getTotalMemoryBytes());
        }
    

        public virtual Object getTotalMemoryKilobytesLong()
        {
        return JR.boxLong(this.getTotalMemoryKilobytes());
        }
    

        public virtual Object getTotalMemoryMegabytesLong()
        {
        return JR.boxLong(this.getTotalMemoryMegabytes());
        }
    

        public virtual String getFreeMemoryBytesString()
        {
        return JR.toString(this.getFreeMemoryBytesLong());
        }
    

        public virtual String getFreeMemoryKilobytesString()
        {
        return JR.toString(this.getFreeMemoryKilobytesLong());
        }
    

        public virtual String getFreeMemoryMegabytesString()
        {
        return JR.toString(this.getFreeMemoryMegabytesLong());
        }
    

        public virtual String getMaxMemoryBytesString()
        {
        return JR.toString(this.getMaxMemoryBytesLong());
        }
    

        public virtual String getMaxMemoryKilobytesString()
        {
        return JR.toString(this.getMaxMemoryKilobytesLong());
        }
    

        public virtual String getMaxMemoryMegabytesString()
        {
        return JR.toString(this.getMaxMemoryMegabytesLong());
        }
    

        public virtual String getTotalMemoryBytesString()
        {
        return JR.toString(this.getTotalMemoryBytesLong());
        }
    

        public virtual String getTotalMemoryKilobytesString()
        {
        return JR.toString(this.getTotalMemoryKilobytesLong());
        }
    

        public virtual String getTotalMemoryMegabytesString()
        {
        return JR.toString(this.getTotalMemoryMegabytesLong());
        }
    

        public virtual int64 getNumberOfThreads()
        {
        return Thread.activeCount();
        }
    

        public virtual Object getNumberOfThreadsLong()
        {
        return JR.boxLong(this.getNumberOfThreads());
        }
    

        public virtual String getNumberOfThreadsString()
        {
        return JR.toString(this.getNumberOfThreadsLong());
        }
    

        public virtual void collectGarbage()
        {
        this.runtime.gc();
        }
    }
}

