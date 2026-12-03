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

    public class ThreadFactoryUtil
    {
        public LogUtil logUtil;
        public static ThreadFactoryUtil instance;

        static this()
        {
            ThreadFactoryUtil.instance = new ThreadFactoryUtil();
        }

        public this()
        {
            this.jfields_ThreadFactoryUtil();
        }

        public void jfields_ThreadFactoryUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static ThreadFactoryUtil getInstance()
        {
        return ThreadFactoryUtil.instance;
        }
    

        public virtual Thread getInstanceGameCanvasRunnable(GameCanvasRunnableInterface runnable)
        {
        return this.getInstanceType(runnable, runnable.getType());
        }
    

        public virtual Thread getInstanceForRunnable(ABRunnable runnable)
        {
        return this.getInstanceType(runnable, runnable.getType());
        }
    

        public Thread getInstanceType(Runnable runnable, int32 type)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        if (J2MEUtil.isHTML())
        {
            if ((type == DemoCanvas.TYPE) || (type == AllBinaryGameCanvas.TYPE))
            {
                RunnableCanvasSingleThreadStartRunnable demoGameSingleThreadStartRunnable = new RunnableCanvasSingleThreadStartRunnable(((RunnableCanvas)(Object)(runnable)));
                PreLogUtil.put(JR.toString(new StringMaker().append_("Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: ").append_(StringUtil.getInstance().toString(runnable))), this, commonStrings.CONSTRUCTOR);
                ThreadPool primaryThreadPool = PrimaryThreadPool.getInstance();
                primaryThreadPool.runTask(demoGameSingleThreadStartRunnable);
            }
            else
            {
                PreLogUtil.put(JR.toString(new StringMaker().append_("Using Pseudo Thread for Runnable under PlayN/HTML5: ").append_(StringUtil.getInstance().toString(runnable))), this, commonStrings.CONSTRUCTOR);
                ThreadPool primaryThreadPool = PrimaryThreadPool.getInstance();
                primaryThreadPool.runTask(runnable);
            }
        }
        Thread thread = new Thread(runnable, JR.toString(runnable));
        this.logUtil.putF(JR.toString(thread), this, commonStrings.CONSTRUCTOR);
        return thread;
        }
    

        public virtual void start(Thread thread)
        {
        thread.start();
        }
    }
}

