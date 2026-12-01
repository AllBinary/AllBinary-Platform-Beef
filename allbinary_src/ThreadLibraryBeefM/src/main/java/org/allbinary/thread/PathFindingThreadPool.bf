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

    public class PathFindingThreadPool : ThreadPool
    {
        public static ThreadPool instance;

        static this()
        {
            PathFindingThreadPool.instance = new PathFindingThreadPool("PathFinding", 1, 1);
        }
    

        public static ThreadPool getInstance()
        {
        return PathFindingThreadPool.instance;
        }
    

        public this(String poolName, int32 numThreads, int32 priority) : base(poolName, numThreads, ThreadPool.NORMAL_PRIORITY)
        {
        
        }
    

        public override void runTaskWithPriority(PriorityRunnable task)
        {
        base.runTaskWithPriority(task);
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

