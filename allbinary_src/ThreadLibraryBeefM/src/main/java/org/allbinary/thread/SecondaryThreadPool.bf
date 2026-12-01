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

    public class SecondaryThreadPool : ThreadPool
    {
        public static ThreadPool instance;

        static this()
        {
            SecondaryThreadPool.instance = new SecondaryThreadPool("Secondary", 1, ThreadPool.NORMAL_PRIORITY);
        }
    

        public static ThreadPool getInstance()
        {
        return SecondaryThreadPool.instance;
        }
    

        public this(String poolName, int32 numThreads, int32 priority) : base(poolName, numThreads, priority)
        {
        
        }
    

        public override void runTask(Runnable task)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(StringUtil.getInstance().toString(task)).appendlong(JSystem.currentTimeMillis())), this, this.threadPoolStrings.ADD_TASK);
        base.runTask(task);
        }
    

        public override void startTask(Runnable task)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(this.threadPoolStrings.START_TASK).append_(StringUtil.getInstance().toString(task)).appendlong(JSystem.currentTimeMillis())), this, this.commonStrings.RUN);
        }
    

        public override void completedTask(Runnable task)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(this.threadPoolStrings.COMPLETE_TASK).append_(StringUtil.getInstance().toString(task)).appendlong(JSystem.currentTimeMillis())), this, this.commonStrings.RUN);
        }
    }
}

