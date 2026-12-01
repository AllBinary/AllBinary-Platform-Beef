// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class PooledThread : Thread
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ThreadObjectUtil threadObjectUtil;
        public ThreadPool threadPool;
        public String INTERRUPT_EXCEPTION;

        public void jfields_PooledThread()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.threadObjectUtil = ThreadObjectUtil.getInstance();
            this.INTERRUPT_EXCEPTION = "Exit InterruptedException";
        }
    

        public this(ThreadPool threadPool) : base(threadPool.createName())
        {
            this.jfields_PooledThread();
        
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        this.threadPool = threadPool;
        }
    

        public override void run()
        {
        this.threadPool.threadStarted();
        while (true)
        {
            Runnable task2 = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
            {
                task2 = this.threadPool.getTask();
                this.threadPool.runningTask = true;
                this.threadPool.startTask(task2);
            }
            if (JR.jcatching)
            {
                JInterruptedException ex = (JInterruptedException)(JR.jcaught);
                LogUtil logUtil = LogUtil.getInstance();
                logUtil.putF(this.INTERRUPT_EXCEPTION, this, this.commonStrings.RUN);
                break;
            }
            if (JR.same(task2, this.threadObjectUtil.NULL_PRIORITY_RUNNABLE))
            {
                break;
            }
            {
                task2.run();
                this.threadPool.completedTask(task2);
                this.threadPool.runningTask = false;
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                LogUtil logUtil = LogUtil.getInstance();
                logUtil.put(JR.toString(new StringMaker().append_(this.commonStrings.EXCEPTION_LABEL).append_(StringUtil.getInstance().toString(task2))), this, this.commonStrings.RUN, e);
            }
        }
        this.threadPool.threadStopped();
        }
    }
}

