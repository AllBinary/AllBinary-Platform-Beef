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

    public class ExceptionUtil
    {
        public JException PRETEND_EXCEPTION;
        public String NONE;
        public static ExceptionUtil instance;

        static this()
        {
            ExceptionUtil.instance = new ExceptionUtil();
        }

        public void jfields_ExceptionUtil()
        {
            this.PRETEND_EXCEPTION = new JException("Not Really An Exception");
            this.NONE = "No Stack Trace";
        }
    

        public static ExceptionUtil getInstance()
        {
        return ExceptionUtil.instance;
        }
    

        public this()
        {
            this.jfields_ExceptionUtil();
        }
    

        public virtual String getStackTrace(JThrowable e)
        {
        ByteArrayOutputStream bs = new ByteArrayOutputStream();
        e.printStackTrace();
        String output = JR.toString(bs);
        if (output != null)
        {
            return JString.newString(output);
        }
        return this.NONE;
        }
    }
}

