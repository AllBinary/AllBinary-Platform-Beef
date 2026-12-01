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

    public class ImageTool
    {
        public LogUtil logUtil;

        public void jfields_ImageTool()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_ImageTool();
        }
    

        public static void main(String[] args)
        {
        EventQueue.invokeLater(new ImageTool_jAnon1());
        }
    }

    public class ImageTool_jAnon1 : ARunnable
    {

        public this() : base()
        {
        }

        public override void run()
        {
                LogUtil logUtil = LogUtil.getInstance();
                CommonStrings commonStrings = CommonStrings.getInstance();
                {
                    logUtil.putF(commonStrings.START, this, commonStrings.RUN);
                    new ImageToolJFrame().setVisible(true);
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                }
        }
    }
}

