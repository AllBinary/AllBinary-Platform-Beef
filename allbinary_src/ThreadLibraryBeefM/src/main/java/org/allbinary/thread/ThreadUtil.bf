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

    public class ThreadUtil
    {
        public LogUtil logUtil;
        public String JOIN;
        public static ThreadUtil instance;

        static this()
        {
            ThreadUtil.instance = new ThreadUtil();
        }

        public this()
        {
            this.jfields_ThreadUtil();
        }

        public void jfields_ThreadUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.JOIN = "join";
        }
    

        public static ThreadUtil getInstance()
        {
        return ThreadUtil.instance;
        }
    

        public virtual bool isRunning(Thread thread)
        {
        if ((thread != null) && thread.isAlive())
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual void join(Thread thread)
        {
        if (ThreadUtil.getInstance().isRunning(thread))
        {
            this.logUtil.putF("Waiting for Thread To Join/End", this, this.JOIN);
            thread.join();
        }
        }
    }
}

