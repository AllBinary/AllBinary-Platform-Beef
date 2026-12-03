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
        public String poolName;
        public int32 priority;
        public bool isAlive;
        public BasicArrayList taskQueue;
        public int32 threadID;
        public int32 numThreads;
        public bool runningTask;
        public const String ROOT_NAME = "-PooledThread-";
        public static int32 NORMAL_PRIORITY;

        static this()
        {
            ThreadPool.NORMAL_PRIORITY = Thread.NORM_PRIORITY;
        }

        public void jfields_ThreadPool()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.NULL_RUNNABLE = NullRunnable.getInstance();
            this.threadPoolStrings = ThreadPoolStrings.getInstance();
            this.threadObjectUtil = ThreadObjectUtil.getInstance();
            this.isAlive = false;
            this.taskQueue = BasicArrayListUtil.getInstance().getImmutableInstance();
        }
    

        public this(String poolName, int32 numThreads, int32 priority)
        {
            this.jfields_ThreadPool();
        this.poolName = poolName;
        this.priority = priority;
        this.numThreads = numThreads;
        }
    

        public virtual void init()
        {
        if (!(this.isAlive))
        {
            this.isAlive = true;
            this.taskQueue = new BasicArrayListD();
            PooledThread pooledThread = null;
            for (int32 i = 0; i < this.numThreads; i++)
            {
                pooledThread = new PooledThread(this);
                pooledThread.setPriority(this.priority);
                pooledThread.start();
            }
        }
        }
    

        public virtual void runAPriorityTask()
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void runTaskWithPriority(PriorityRunnable task)
        {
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
                JR.notify(this);
            }
        }
        }
    

        public virtual void runTask(Runnable task)
        {
        {
            if (!(this.isAlive))
            {
                this.init();
            }
            if (task != null)
            {
                this.taskQueue.add(task);
                JR.notify(this);
            }
        }
        }
    

        public virtual Runnable getTask()
        {
        {
            while (this.taskQueue.size() == 0)
            {
                if (!(this.isAlive))
                {
                    return this.NULL_RUNNABLE;
                }
                JR.wait(this);
            }
            Runnable runnable = ((Runnable)(Object)(this.taskQueue.removeAt(0)));
            return runnable;
        }
        }
    

        public virtual void clear()
        {
        {
            if (this.isAlive)
            {
                this.taskQueue.clear();
            }
        }
        }
    

        public virtual void close()
        {
        {
            if (this.isAlive)
            {
                this.isAlive = false;
                this.taskQueue.clear();
            }
        }
        }
    

        public virtual void join()
        {
        {
            this.isAlive = false;
            this.taskQueue.clear();
            JR.notifyAll(this);
        }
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
        }
        }
    

        public virtual void startTask(Runnable task)
        {
        }
    

        public virtual void completedTask(Runnable task)
        {
        }
    

        public virtual String createName()
        {
        return JR.toString(new StringMaker().append_(this.poolName).append_(ThreadPool.ROOT_NAME).appendint(this.threadID++));
        }
    }
}

