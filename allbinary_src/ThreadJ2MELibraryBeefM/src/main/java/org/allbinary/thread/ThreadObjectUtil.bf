// Generated Code Do Not Modify
namespace AllBinary
{

    public class ThreadObjectUtil
    {
        public PriorityRunnable NULL_PRIORITY_RUNNABLE;
        public static ThreadObjectUtil instance;

        static this()
        {
            ThreadObjectUtil.instance = new ThreadObjectUtil();
        }

        public this()
        {
            this.jfields_ThreadObjectUtil();
        }

        public void jfields_ThreadObjectUtil()
        {
            this.NULL_PRIORITY_RUNNABLE = new NullPriorityRunnable();
        }
    

        public static ThreadObjectUtil getInstance()
        {
        return ThreadObjectUtil.instance;
        }
    

        public virtual void notifyObject(Object anyType)
        {
        JR.notify(anyType);
        }
    

        public virtual void waitObject(Object anyType)
        {
        JR.wait(anyType);
        }
    

        public virtual void waitObjectFor(Object anyType, int64 delay)
        {
        TsUtil.getInstance().waitFor(anyType, delay);
        }
    

        public virtual void processThread(Runnable runnable)
        {
        Thread thread = new Thread(runnable);
        thread.start();
        }
    }
}

