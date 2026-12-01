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

    public class ViewHelper : TransformInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public AbeClientInformationInterface abeClientInformation;
        public TransformInterface componentInterface;
        public int32 NO_TYPE;

        public void jfields_ViewHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
            this.NO_TYPE = 0;
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_ViewHelper();
        this.componentInterface = TransformFactory.getInstance().getInstance(this.abeClientInformation, hashMap, pageContext);
        }
    

        public virtual int32 getTypeId()
        {
        return this.NO_TYPE;
        }
    

        public virtual String view()
        {
        {
            return this.componentInterface.view();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to View: ";
            if (this.componentInterface != null)
            {
                error = JR.cat(JR.str(error), JR.str(JR.getClass(this.componentInterface)));
            }
            else
            {
                error = JR.cat(JR.str(error), "Unknown");
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual Document toXmlDoc()
        {
        {
            { JR.Throw(new JException(JR.cat("Hmm: ", JR.str(this.componentInterface.getTransformDocumentInterface().getDoc())))); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to View: ";
            if (this.componentInterface != null)
            {
                error = JR.cat(JR.str(error), JR.str(JR.getClass(this.componentInterface)));
            }
            else
            {
                error = JR.cat(JR.str(error), "Unknown");
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual TransformInterface getViewObject()
        {
        return this.componentInterface;
        }
    

        public virtual TransformInfoInterface getTransformInfoInterface()
        {
        return this.componentInterface.getTransformInfoInterface();
        }
    

        public virtual TransformDocumentInterface getTransformDocumentInterface()
        {
        return null;
        }
    

        public virtual void setTransformDocumentInterface(TransformDocumentInterface viewDocumentInterface)
        {
        return;
        }
    }
}

