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
            this.list = new BasicArrayListD();
        }
    

        public static WebCommandProcessor getInstance()
        {
        return WebCommandProcessor.instance;
        }
    

        public virtual void process(CommandListener midletCommandListener, Command command, Canvas canvas)
        {
        {
            if (Desktop.isDesktopSupported() && Desktop.getDesktop().isSupported(Desktop.Action.BROWSE))
            {
                Desktop.getDesktop().browse(new URI(((String)(Object)(this.list.removeAt(0)))));
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
        }
        }
    }
}

