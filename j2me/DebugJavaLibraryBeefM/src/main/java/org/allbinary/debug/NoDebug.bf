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

    public class NoDebug : DebugInterface
    {
        public static DebugInterface SINGLETON;

        static this()
        {
            NoDebug.SINGLETON = new NoDebug();
        }

        public this()
        {
        }
    

        public static DebugInterface getInstance()
        {
        return NoDebug.SINGLETON;
        }
    

        public virtual void start()
        {
        }
    

        public virtual void stop()
        {
        }
    

        public virtual int64 getMaxTime()
        {
        return 10000;
        }
    

        public virtual int64 getStartTime()
        {
        return 0;
        }
    

        public virtual bool isRunning()
        {
        return false;
        }
    }
}

