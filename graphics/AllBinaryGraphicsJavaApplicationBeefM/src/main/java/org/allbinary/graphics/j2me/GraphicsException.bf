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

    public class GraphicsException : JException
    {
        public LogUtil logUtil;
        public GuiLog guiLog;

        public void jfields_GraphicsException()
        {
            this.logUtil = LogUtil.getInstance();
            this.guiLog = GuiLog.getInstance();
        }
    

        public this(String msg, Object obj, String method) : base(msg)
        {
            this.jfields_GraphicsException();
        
        {
            this.guiLog.showDialog(msg);
            this.logUtil.put(msg, obj, method, this);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
        }
        }
    

        public this(String msg, String className, String method) : base(msg)
        {
            this.jfields_GraphicsException();
        
        {
            this.guiLog.showDialog(msg);
            this.logUtil.put(msg, className, method, this);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
        }
        }
    }
}

