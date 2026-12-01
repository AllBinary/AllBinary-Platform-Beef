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

    public class ImageThreadPool : ThreadPool
    {
        public LogUtil logUtil;
        public static ThreadPool instance;

        static this()
        {
            ImageThreadPool.instance = new ImageThreadPool("ImageLoader", 1, ThreadPool.NORMAL_PRIORITY);
        }

        public void jfields_ImageThreadPool()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static ThreadPool getInstance()
        {
        return ImageThreadPool.instance;
        }
    

        public this(String poolName, int32 numThreads, int32 priority) : base(poolName, numThreads, priority)
        {
            this.jfields_ImageThreadPool();
        
        }
    

        public override void runTask(Runnable task)
        {
        base.runTask(task);
        }
    

        public override void startTask(Runnable task)
        {
        }
    

        public override void completedTask(Runnable task)
        {
        }
    }
}

