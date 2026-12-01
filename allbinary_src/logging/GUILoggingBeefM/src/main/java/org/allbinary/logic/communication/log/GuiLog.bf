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

    public class GuiLog
    {
        public LogFormatUtil logFormatUtil;
        public CommonStrings commonStrings;
        public static GuiLog instance;

        static this()
        {
            GuiLog.instance = new GuiLog();
        }

        public void jfields_GuiLog()
        {
            this.logFormatUtil = LogFormatUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public static GuiLog getInstance()
        {
        return GuiLog.instance;
        }
    

        public this()
        {
            this.jfields_GuiLog();
        }
    

        public virtual void showDialog(String msg)
        {
        JDialog error = new JDialog();
        int32 size = JString.length(msg) * 9;
        int32 x = size;
        if (x > 550)
        {
            x = 550;
        }
        error.getContentPane().setLayout(new GridLayout(1, 1));
        if (size > 255)
        {
            int32 y = 550;
            error.setSize(x, y);
            error.getContentPane().add(new JScrollPane(new JTextArea(msg)));
        }
        else if (size > 0)
        {
            int32 y = 50;
            error.setSize(x, y);
            error.getContentPane().add(new JScrollPane(new JLabel(msg)));
        }
        error.show();
        }
    

        public virtual String put(String specialMessage, Object anyType, String functionName)
        {
        return this.put(specialMessage, anyType, functionName, null);
        }
    

        public virtual String put(String specialMessage, Object anyType, String functionName, JException exception)
        {
        {
            String data = this.logFormatUtil.get(specialMessage, JR.getClass(anyType), functionName, exception);
            this.showDialog(data);
            JSystem.out_.println(data);
            return data;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, "put", e);
            return "Logging Error";
        }
        }
    

        public virtual String put(String specialMessage, String className, String functionName)
        {
        return this.put(specialMessage, className, functionName, null);
        }
    

        public virtual String put(String specialMessage, String className, String functionName, JException exception)
        {
        {
            String data = this.logFormatUtil.get(specialMessage, className, functionName, exception);
            this.showDialog(data);
            JSystem.out_.println(data);
            return data;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, "put", e);
            return "Logging Error";
        }
        }
    }
}

