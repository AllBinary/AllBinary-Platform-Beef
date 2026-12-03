// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2022 AllBinary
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

    public class WebCommandProcessor
    {
        public LogUtil logUtil;
        public AboutCommandProcessor aboutCommandProcessor;
        public String WEB_VIEW_ACTIVITY;
        public BasicArrayList list;
        public static WebCommandProcessor instance;

        static this()
        {
            WebCommandProcessor.instance = new WebCommandProcessor();
        }

        public this()
        {
            this.jfields_WebCommandProcessor();
        }

        public void jfields_WebCommandProcessor()
        {
            this.logUtil = LogUtil.getInstance();
            this.aboutCommandProcessor = AboutCommandProcessor.getInstance();
            this.WEB_VIEW_ACTIVITY = "org.allbinary.android.activity.WebViewActivity";
            this.list = new BasicArrayListD();
        }
    

        public static WebCommandProcessor getInstance()
        {
        return WebCommandProcessor.instance;
        }
    

        public virtual void process(CommandListener midletCommandListener, Command command, Canvas canvas)
        {
        {
            Context context = ((Context)(Object)(this.aboutCommandProcessor.getContext()));
            Intent intent = new Intent(context, TsUtil.getInstance().getClassClassLoader(this).loadClass(this.WEB_VIEW_ACTIVITY));
            intent.putExtra(this.aboutCommandProcessor.URL, ((String)(Object)(this.list.removeAt(0))));
            intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(intent);
        }
        if (JR.jcatching)
        {
            JClassNotFoundException e = (JClassNotFoundException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "process", e);
        }
        }
    }
}

