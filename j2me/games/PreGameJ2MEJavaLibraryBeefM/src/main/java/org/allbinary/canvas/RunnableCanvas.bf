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

    public class RunnableCanvas : MyCanvas, RunnableInterface
    {
        public NullUtil nullUtil;
        public StdUtil stdUtil;
        public ABSystemWrapper systemWrapper;
        public TsUtil tsUtil;
        public Thread thread;
        public Thread currentThread;
        public bool running;
        public TimeDelayHelper loopTimeHelper;
        public Processor runnableCanvasRefreshHelper;
        public CommonLabels commonLabels;
        public ThreadObjectUtil threadObjectUtil;
        public String SET_RUNNING;
        public String IS_RUNNING;
        public String THREAD;
        public String NOT_EQUAL;
        public String PAUSE_SLEEP;
        public String START_PAUSE;
        public String END_PAUSE;
        public String PROCESS_LOOP_SLEEP;
        public int64 pauseWait;
        public bool notified;

        public void jfields_RunnableCanvas()
        {
            this.nullUtil = NullUtil.getInstance();
            this.stdUtil = StdUtil.getInstance();
            this.systemWrapper = ABSystemWrapper.getInstance();
            this.tsUtil = TsUtil.getInstance();
            this.thread = NullThread.NULL_THREAD;
            this.currentThread = NullThread.NULL_THREAD;
            this.loopTimeHelper = new TimeDelayHelper(NullWaitGameRunnable.getInstance().WAIT);
            this.runnableCanvasRefreshHelper = Processor.getInstance();
            this.commonLabels = CommonLabels.getInstance();
            this.threadObjectUtil = ThreadObjectUtil.getInstance();
            this.SET_RUNNING = "setRunning";
            this.IS_RUNNING = "isRunning";
            this.THREAD = "Thread: ";
            this.NOT_EQUAL = " != ";
            this.PAUSE_SLEEP = "pause sleep";
            this.START_PAUSE = "start pause - game thread sleep at: ";
            this.END_PAUSE = "end pause - game thread sleep at: ";
            this.PROCESS_LOOP_SLEEP = "processLoopSleep";
            this.pauseWait = 0;
            this.notified = false;
        }
    

        public this(CommandListener commandListener, BasicArrayList childNameList, bool hasParam) : base(CommonStrings.getInstance().UNKNOWN, childNameList)
        {
            this.jfields_RunnableCanvas();
        
        this.logUtil.putF(JR.toString(new StringMaker().append_("RunnableCanvas delay: ").appendint(this.loopTimeHelper.delay)), this, this.commonStrings.CONSTRUCTOR);
        this.runnableCanvasRefreshHelper = new RunnableCanvasRefreshHelper(this);
        if (commandListener != null)
        {
            this.initCommands(commandListener);
        }
        else if (hasParam)
        {
            this.logUtil.putF("commandListener was null", this, "initCommands");
        }
        }
    

        public virtual void initCommands(CommandListener cmdListener)
        {
        this.logUtil.putF(this.commonStrings.NOT_IMPLEMENTED, this, "initCommands");
        }
    

        public virtual bool isMainCanvas()
        {
        if (this.getCustomCommandListener() != null)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual void setThread(Thread thread)
        {
        this.thread = thread;
        }
    

        public virtual void setRunning(bool running)
        {
        this.running = running;
        if (!(this.running))
        {
            this.thread = NullThread.NULL_THREAD;
            {
                this.threadObjectUtil.notifyObject(this);
            }
        }
        this.logUtil.putF(JR.toString(new StringMaker().append_(this.IS_RUNNING).appendboolean(this.running)), this, this.SET_RUNNING);
        }
    

        public virtual bool isRunning()
        {
        if (JR.same(this.thread, this.currentThread))
        {
            return this.running;
        }
        else
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(this.THREAD);
            if (this.thread != null)
            {
                stringBuffer.append_(JR.toString(this.thread));
            }
            stringBuffer.append_(this.NOT_EQUAL);
            if (this.currentThread != null)
            {
                stringBuffer.append_(StringUtil.getInstance().toString(this.currentThread));
            }
            this.logUtil.putF(JR.toString(stringBuffer), this, this.IS_RUNNING);
            return false;
        }
        }
    

        public virtual TimeDelayHelper getLoopTimeHelperP()
        {
        return this.loopTimeHelper;
        }
    

        public virtual void setWait(int32 wait)
        {
        this.loopTimeHelper.delay = wait;
        this.pauseWait = (((int64)(wait))) * 3;
        this.logUtil.putF(JR.toString(new StringMaker().append_("setWait - delay: ").appendint(this.loopTimeHelper.delay)), this, this.commonStrings.CONSTRUCTOR);
        }
    

        public virtual int32 getWait()
        {
        return this.loopTimeHelper.delay;
        }
    

        public virtual void setCurrentThread()
        {
        this.currentThread = Thread.currentThread();
        }
    

        public virtual void setCurrentThreadFake()
        {
        this.currentThread = this.thread;
        }
    

        public override void showNotify()
        {
        {
            this.stopWaiting();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "showNotify", e);
        }
        }
    

        public void stopWaiting()
        {
        this.notified = true;
        {
            this.threadObjectUtil.notifyObject(this);
        }
        this.repaint();
        }
    

        public override void waitOnNotify(int64 wait)
        {
        if (!(this.notified))
        {
            if (wait > 0)
            {
                this.threadObjectUtil.waitObjectFor(this, wait);
            }
            else
            {
                this.threadObjectUtil.waitObject(this);
            }
        }
        }
    

        public virtual void processSleep()
        {
        Thread.sleep(this.pauseWait);
        }
    

        public virtual bool isPausable()
        {
        return false;
        }
    

        public virtual void processGameSleep(int64 sleep)
        {
        Thread.sleep(sleep);
        }
    

        public virtual void processLoopSleep()
        {
        this.runnableCanvasRefreshHelper.process();
        if (this.isPaused())
        {
            StringMaker stringMaker = new StringMaker();
            if (this.isRunning() && (!(this.isSingleThread())))
            {
                stringMaker.delete_(0, stringMaker.length());
                int64 currentTimeMillis = this.systemWrapper.currentTimeMillis();
                this.logUtil.putF(JR.toString(stringMaker.append_(this.START_PAUSE).appendlong(currentTimeMillis).append_(this.PAUSE_SLEEP).appendlong(this.pauseWait)), this, this.PROCESS_LOOP_SLEEP);
                while ((this.isPaused() && this.isRunning()) && (!(this.isSingleThread())))
                {
                    this.processSleep();
                    if (!(this.isPausable()))
                    {
                        stringMaker.delete_(0, stringMaker.length());
                        this.logUtil.putF(JR.toString(stringMaker.append_(this.END_PAUSE).appendlong(currentTimeMillis)), this, this.PROCESS_LOOP_SLEEP);
                        return;
                    }
                }
            }
        }
        int64 elapsedTime = this.loopTimeHelper.getElapsedTNT();
        int64 wait = ((int64)(this.loopTimeHelper.delay));
        if (elapsedTime > wait)
        {
            elapsedTime = wait;
        }
        else
        {
            this.processGameSleep(wait - elapsedTime);
        }
        }
    

        public virtual bool isSingleThread()
        {
        return false;
        }
    

        public virtual void run()
        {
        this.setCurrentThread();
        }
    

        public virtual void end2()
        {
        }
    

        public virtual int32 getType()
        {
        return -1;
        }
    }
}

