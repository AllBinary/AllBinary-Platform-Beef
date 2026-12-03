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

    public class HttpComponentView : TransformInfoHttpComposite, TransformInterface
    {
        public LogUtil logUtil;
        public AbeClientInformationInterface abeClientInformation;
        public BasicArrayList domNodeInterfaceVector;
        public TransformDocumentInterface transformDocumentInterface;
        public int32 NO_TYPE;

        public void jfields_HttpComponentView()
        {
            this.logUtil = LogUtil.getInstance();
            this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
            this.NO_TYPE = 0;
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_HttpComponentView();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(transformInfoInterface.getName())), this, this.commonStrings.CONSTRUCTOR);
        }
        this.domNodeInterfaceVector = new BasicArrayListD();
        this.setTransformDocumentInterface(TransformHttpRequestDocumentFactory.getInstance(this.getPageContext(), this.getWeblisketSession()));
        }
    

        public virtual int32 getTypeId()
        {
        return this.NO_TYPE;
        }
    

        public virtual TransformDocumentInterface getTransformDocumentInterface()
        {
        return this.transformDocumentInterface;
        }
    

        public virtual void setTransformDocumentInterface(TransformDocumentInterface transformDocumentInterface)
        {
        this.transformDocumentInterface = transformDocumentInterface;
        }
    

        public virtual void addDomNodeInterface(DomNodeInterface domNodeInterface)
        {
        this.domNodeInterfaceVector.add(domNodeInterface);
        }
    

        public virtual Document toXmlDoc()
        {
        {
            int32 size = this.domNodeInterfaceVector.size();
            for (int32 index = 0; index < size; index++)
            {
                DomNodeInterface domNodeInterface = ((DomNodeInterface)(Object)(this.domNodeInterfaceVector.get(index)));
                this.transformDocumentInterface.getBaseNode().appendChild(domNodeInterface.toXmlNode(this.transformDocumentInterface.getDoc()));
            }
            return this.getTransformDocumentInterface().getDoc();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "toXmlDoc()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual Document getDoc()
        {
        Document document = this.getTransformInfoInterface().getDataDocument();
        Node node = DomNodeHelper.getFirstChildElement(document);
        if (node != null)
        {
            Node dataNode = this.getTransformDocumentInterface().getDoc().importNode(node, true);
            if (dataNode != null)
            {
                this.getTransformDocumentInterface().getBaseNode().appendChild(dataNode);
            }
        }
        return this.getTransformDocumentInterface().getDoc();
        }
    

        public virtual String view()
        {
        {
            this.toXmlDoc();
            String success = XmlDocumentHelper.toString(this.getDoc());
            String result = new BasicTransformer(this.abeClientInformation, this.getTransformInfoInterface()).translate(success);
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

