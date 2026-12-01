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

    public class CustomLoaderTag : CustomTagSupport
    {
        public LogUtil logUtil;
        public String command;
        public String webappPath;
        public HashMap propertiesHashMap;

        public void jfields_CustomLoaderTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_CustomLoaderTag();
        }
    

        public virtual void setCommand(String command)
        {
        this.command = command;
        }
    

        public virtual void setWebappPath(String value)
        {
        this.webappPath = value;
        }
    

        public void setCustomLoaderWebappPath()
        {
        {
            Object anyType = new CustomLoaderHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            String helperClass = JR.getClass(anyType);
            String[] methodParams = new String[] (JR.getClass(this.webappPath));
            Object[] methodArgs = new Object[] (this.webappPath);
            Method setMethod = helperClass.getMethod("setWebappPath", methodParams);
            setMethod.invoke(anyType, methodArgs);
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setCustomLoaderWebappPath()", e);
            }
        }
        }
    

        public virtual int32 doStartTag()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
            {
                this.logUtil.putF(this.commonStrings.START, this, this.tagStrings.DO_START_TAG);
            }
            if (this.command != null)
            {
                this.propertiesHashMap = StdUtil.getInstance().createHashMap();
                if (JString.compareTo(this.command, GLOBALS2.SET) == 0)
                {
                    this.setCustomLoaderWebappPath();
                }
            }
            return CustomLoaderTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return CustomLoaderTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return CustomLoaderTag.SKIP_BODY;
        }
        }
    }
}

