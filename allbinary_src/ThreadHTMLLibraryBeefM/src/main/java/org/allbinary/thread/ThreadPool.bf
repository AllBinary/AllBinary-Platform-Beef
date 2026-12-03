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

    public class ThreadPool
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public NullRunnable NULL_RUNNABLE;
        public ThreadPoolStrings threadPoolStrings;
        public ThreadObjectUtil threadObjectUtil;
        public bool isAlive;
        public BasicArrayList taskQueue;
        public int32 numThreads;
        public bool runningTask;
        public PriorityRunnable currentPriorityRunnable;
        public const int32 NORMAL_PRIORITY = 5;

        public void jfields_ThreadPool()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.NULL_RUNNABLE = NullRunnable.getInstance();
            this.threadPoolStrings = ThreadPoolStrings.getInstance();
            this.threadObjectUtil = ThreadObjectUtil.getInstance();
            this.taskQueue = new BasicArrayListD();
            this.currentPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
        }
    

        public this(String poolName, int32 numThreads, int32 priority)
        {
            this.jfields_ThreadPool();
        }
    

        public virtual void runAPriorityTask()
        {
        if (!(this.currentPriorityRunnable.isDone()))
        {
            this.currentPriorityRunnable.run();
        }
        else
        {
            Runnable runnable = this.getTask();
            if (JR.same(runnable, this.NULL_RUNNABLE))
            {
                return;
            }
            this.currentPriorityRunnable = ((PriorityRunnable)(Object)(runnable));
            if (!((JR.same(this.currentPriorityRunnable, this.threadObjectUtil.NULL_PRIORITY_RUNNABLE))))
            {
                this.currentPriorityRunnable.reset();
                this.currentPriorityRunnable.run();
            }
        }
        }
    

        public virtual void runATask()
        {
        Runnable runnable = this.getTask();
        if (runnable != null)
        {
            runnable.run();
        }
        }
    

        public virtual void init()
        {
        if (!(this.isAlive))
        {
            this.isAlive = true;
            this.taskQueue = new BasicArrayListD();
        }
        }
    

        public virtual void runTaskWithPriority(PriorityRunnable task)
        {
        if (!(this.isAlive))
        {
            this.init();
        }
        if (task != null)
        {
            int32 size = this.taskQueue.size();
            PriorityRunnable runnable = null;
            PriorityRunnable lowerPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
            for (int32 index = 0; index < size; index++)
            {
                runnable = ((PriorityRunnable)(Object)(this.taskQueue.get(index)));
                if (runnable.getPriority() > task.getPriority())
                {
                    lowerPriorityRunnable = runnable;
                    break;
                }
            }
            if (JR.same(lowerPriorityRunnable, this.threadObjectUtil.NULL_PRIORITY_RUNNABLE))
            {
                this.taskQueue.add(task);
            }
            else
            {
                int32 index = this.taskQueue.indexOf(lowerPriorityRunnable);
                this.taskQueue.addAt(index, task);
            }
        }
        }
    

        public virtual void runTask(Runnable task)
        {
        if (!(this.isAlive))
        {
            this.init();
        }
        if (task != null)
        {
            this.taskQueue.add(task);
        }
        }
    

        public virtual Runnable getTask()
        {
        if (this.taskQueue.isEmpty())
        {
            return this.NULL_RUNNABLE;
        }
        return ((Runnable)(Object)(this.taskQueue.removeAt(0)));
        }
    

        public virtual void clear()
        {
        this.taskQueue.clear();
        }
    

        public virtual void close()
        {
        if (this.isAlive)
        {
            this.isAlive = false;
            this.taskQueue.clear();
            this.currentPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
        }
        }
    

        public virtual void join()
        {
        this.isAlive = false;
        this.taskQueue.clear();
        this.currentPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
        }
    

        public virtual bool isBusy()
        {
        if (!(this.isAlive))
        {
            return false;
        }
        if (this.taskQueue.size() > 0)
        {
            return true;
        }
        if (this.runningTask)
        {
            return true;
        }
        return false;
        }
    

        public virtual void threadStarted()
        {
        }
    

        public virtual void threadStopped()
        {
        if (this.numThreads == 1)
        {
            this.isAlive = false;
            this.taskQueue.clear();
            this.currentPriorityRunnable = this.threadObjectUtil.NULL_PRIORITY_RUNNABLE;
        }
        }
    

        public virtual void startTask(Runnable task)
        {
        }
    

        public virtual void completedTask(Runnable task)
        {
        }
    }
}

