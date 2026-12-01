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

    public class CustomUriTransformView : TransformInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public AbeClientInformationInterface abeClientInformation;
        public TransformInfoInterface transformInfoInterface;
        public TransformDocumentInterface transformDocumentInterface;
        public int32 NO_TYPE;

        public void jfields_CustomUriTransformView()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
            this.NO_TYPE = 0;
        }
    

        public this(TransformInfoInterface transformInfoInterface)
        {
            this.jfields_CustomUriTransformView();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(transformInfoInterface.getName())), this, this.commonStrings.CONSTRUCTOR);
        }
        this.setTransformInfoInterface(transformInfoInterface);
        this.setTransformDocumentInterface(TransformDocumentFactory.getInstance());
        }
    

        public virtual int32 getTypeId()
        {
        return this.NO_TYPE;
        }
    

        public virtual TransformInfoInterface getTransformInfoInterface()
        {
        return this.transformInfoInterface;
        }
    

        public virtual void setTransformInfoInterface(TransformInfoInterface transformInfoInterface)
        {
        this.transformInfoInterface = transformInfoInterface;
        }
    

        public virtual TransformDocumentInterface getTransformDocumentInterface()
        {
        return this.transformDocumentInterface;
        }
    

        public virtual void setTransformDocumentInterface(TransformDocumentInterface transformDocumentInterface)
        {
        this.transformDocumentInterface = transformDocumentInterface;
        }
    

        public virtual Document toXmlDoc()
        {
        return this.transformDocumentInterface.getDoc();
        }
    

        public virtual Document getDoc()
        {
        Document document = this.getTransformInfoInterface().getDataDocument();
        Node dataNode = this.getTransformDocumentInterface().getDoc().importNode(document.getFirstChild(), true);
        if (dataNode != null)
        {
            this.getTransformDocumentInterface().getBaseNode().appendChild(dataNode);
        }
        return this.getTransformDocumentInterface().getDoc();
        }
    

        public virtual String view()
        {
        {
            String success = XmlDocumentHelper.toString(this.getDoc());
            String result = new TransformInfoCustomUriTransformer(this.abeClientInformation, this.getTransformInfoInterface()).translate(success);
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

