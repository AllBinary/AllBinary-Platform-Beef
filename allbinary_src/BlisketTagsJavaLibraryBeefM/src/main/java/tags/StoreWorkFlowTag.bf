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

    public class StoreWorkFlowTag : HelperTag
    {
        public LogUtil logUtil;
        public String viewName;
        public String viewFile;

        public void jfields_StoreWorkFlowTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this() : base(new StoreTagWorkFlowHelperFactory())
        {
            this.jfields_StoreWorkFlowTag();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public virtual void setName(String value)
        {
        this.viewName = value;
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().NAME, this.viewName);
        }
    

        public int32 process()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
            {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
            }
            String helperClass = JR.getClass(this.getHelper());
            Method method = helperClass.getMethod(this.commonStrings.PROCESS, null);
            Object result = ((Object)(method.invoke(this.getHelper(), null)));
            return JR.intValue(result);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual int32 doStartTag()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
            {
                this.logUtil.putF(this.commonStrings.START, this, this.tagStrings.DO_START_TAG);
            }
            this.setHelper();
            return this.process();
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return StoreWorkFlowTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return StoreWorkFlowTag.SKIP_BODY;
        }
        }
    }
}

