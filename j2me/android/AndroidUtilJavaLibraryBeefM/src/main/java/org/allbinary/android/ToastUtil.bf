// Generated Code Do Not Modify
namespace AllBinary
{

    public class ToastUtil
    {
        public LogUtil logUtil;
        public static ToastUtil instance;

        static this()
        {
            ToastUtil.instance = new ToastUtil();
        }

        public this()
        {
            this.jfields_ToastUtil();
        }

        public void jfields_ToastUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static ToastUtil getInstance()
        {
        return ToastUtil.instance;
        }
    

        public virtual void makeToast(View view, Context context, String message, int32 time)
        {
        view.post(new MakeToast(context, message, time));
        }
    }

    public class MakeToast : Runnable
    {
        public Context context;
        public String string_;
        public int32 time;
        

        public this(Context context, String string_, int32 time)
        {
            this.context = context;
            this.string_ = string_;
            this.time = time;
        }
        

        public virtual void run()
        {
            LogUtil logUtil = LogUtil.getInstance();
            {
                Toast.makeText(this.context, this.string_, this.time).show();
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            }
        }
    }
}

