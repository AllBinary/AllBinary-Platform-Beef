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

    public class GameRunnable : Runnable
    {
        public int32 WAIT;
        public int32 FAST;
        public int64 waitInMillis;

        public void jfields_GameRunnable()
        {
            this.WAIT = 240;
            this.FAST = 60;
            this.waitInMillis = ((int64)(this.WAIT));
        }
    

        public this()
        {
            this.jfields_GameRunnable();
        }
    

        public virtual void run()
        {
        DisplayInfoSingleton.getInstance().process();
        }
    

        public virtual void processLoopSleep()
        {
        Thread.sleep(this.waitInMillis);
        }
    }
}

