// Generated Code Do Not Modify
namespace AllBinary
{

    public class StupidTimer
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public NullUtil nullUtil;
        public ThreadObjectUtil threadObjectUtil;

        public this()
        {
            this.jfields_StupidTimer();
        }

        public void jfields_StupidTimer()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.nullUtil = NullUtil.getInstance();
            this.threadObjectUtil = ThreadObjectUtil.getInstance();
        }
    

        public bool visitBool(Visitor visitorInterface)
        {
        Object result = ((Object)(visitorInterface.visit(this.nullUtil.NULL_OBJECT)));
        bool result2 = JR.booleanValue(result);
        return result2;
        }
    

        public void visit(Visitor visitorInterface, TimeDelayHelper timeDelayHelper)
        {
        bool tookTooLong = false;
        String WAITING_FOR = "Waiting for: ";
        PreLogUtil.put(JR.toString(new StringMaker().append_(WAITING_FOR).append_(StringUtil.getInstance().toString(visitorInterface))), this, this.commonStrings.VISIT);
        int32 index = 0;
        while (this.visitBool(visitorInterface))
        {
            if ((index % 10) == 0)
            {
                PreLogUtil.put(JR.toString(new StringMaker().append_(WAITING_FOR).appendint(index)), this, this.commonStrings.VISIT);
            }
            index++;
            {
                this.threadObjectUtil.waitObjectFor(this, 1800);
            }
            if (timeDelayHelper.isTimeTNT())
            {
                tookTooLong = true;
                break;
            }
        }
        if (tookTooLong)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.VISIT, new JException(JR.toString(new StringMaker().append_("Took Too Long: ").append_(StringUtil.getInstance().toString(visitorInterface)))));
        }
        else
        {
            PreLogUtil.put(JR.toString(timeDelayHelper), this, this.commonStrings.VISIT);
        }
        }
    

        public virtual void stopWaiting()
        {
        {
            this.threadObjectUtil.notifyObject(this);
        }
        }
    }
}

