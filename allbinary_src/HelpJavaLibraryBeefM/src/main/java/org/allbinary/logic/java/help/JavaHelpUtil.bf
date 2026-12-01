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

    public class JavaHelpUtil
    {
        public LogUtil logUtil;
        public Point point;
        public Dimension dimension;
        public ActionEvent contextSensitiveHelpActionEvent;
        public CommonStrings commonStrings;
        public static JavaHelpUtil instance;

        static this()
        {
            JavaHelpUtil.instance = new JavaHelpUtil();
        }

        public void jfields_JavaHelpUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.point = new Point(0, 0);
            this.dimension = new Dimension(640, 480);
            this.contextSensitiveHelpActionEvent = new ActionEvent(new JLabel(), ActionEvent.ACTION_FIRST, null);
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public static JavaHelpUtil getInstance()
        {
        return JavaHelpUtil.instance;
        }
    

        public this()
        {
            this.jfields_JavaHelpUtil();
        }
    

        public virtual HelpSet getHelpSet(String filePath)
        {
        {
            URI helpSetURI = new File(filePath).toURI();
            URL helpSetURL = helpSetURI.toURL();
            return this.getHelpSet(helpSetURL);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, JavaHelpUtil.getInstance(), "set", e);
            return null;
        }
        }
    

        public virtual HelpSet getHelpSet(URL url)
        {
        {
            return new HelpSet(null, url);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, JavaHelpUtil.getInstance(), "set", e);
            return null;
        }
        }
    

        public virtual void show(HelpSet helpSet)
        {
        {
            HelpBroker helpBroker = helpSet.createHelpBroker();
            helpBroker.setLocation(this.point);
            helpBroker.setSize(this.dimension);
            new DisplayHelpFromSource(helpBroker).actionPerformed(this.contextSensitiveHelpActionEvent);
            this.logUtil.putF("CSH Action", JavaHelpUtil.getInstance(), "show");
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, JavaHelpUtil.getInstance(), "show", e);
        }
        }
    

        public static void main(String[] args)
        {
        {
            JavaHelpUtil javaHelpUtil = JavaHelpUtil.getInstance();
            javaHelpUtil.show(javaHelpUtil.getHelpSet("G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
        }
        }
    }
}

