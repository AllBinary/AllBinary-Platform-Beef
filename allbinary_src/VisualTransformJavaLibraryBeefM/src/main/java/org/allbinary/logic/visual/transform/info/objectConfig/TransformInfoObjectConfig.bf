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

    public class TransformInfoObjectConfig : TransformInfoObjectConfigInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public TransformInfoInterface ownerTransformInfoInterface;
        public Document document;
        public String outputTypeName;

        public void jfields_TransformInfoObjectConfig()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface)
        {
            this.jfields_TransformInfoObjectConfig();
        this.ownerTransformInfoInterface = transformInfoInterface;
        this.createDocument();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("TransformInfo: ");
            if (this.ownerTransformInfoInterface != null)
            {
                stringBuffer.append_(this.ownerTransformInfoInterface.getName());
            }
            else
            {
                stringBuffer.append_("No Owner!?#@");
            }
            stringBuffer.append_("\nConstructed with document: ");
            stringBuffer.append_(JR.toString(this));
            this.logUtil.putF(JR.toString(stringBuffer), this, "Constructor(TransformInfoInterface)");
        }
        }
    

        public this(TransformInfoInterface transformInfoInterface, Document document)
        {
            this.jfields_TransformInfoObjectConfig();
        this.ownerTransformInfoInterface = transformInfoInterface;
        this.document = document;
        Node node = DomSearchHelper.getNodeNoThrow(OutputTypeData.getInstance().NAME, this.getRootNode().getChildNodes());
        if (node != null)
        {
            this.setOutputTypeName(DomNodeHelper.getTextNodeValue(node));
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("TransformInfo: ");
            if (this.ownerTransformInfoInterface != null)
            {
                stringBuffer.append_(this.ownerTransformInfoInterface.getName());
            }
            else
            {
                stringBuffer.append_("No Owner!?#@");
            }
            stringBuffer.append_("\nConstructed with document: ");
            stringBuffer.append_(JR.toString(this));
            this.logUtil.putF(JR.toString(stringBuffer), this, "Constructor(TransformInfoInterface, Document)");
        }
        }
    

        public this(TransformInfoInterface transformInfoInterface, String name, String type)
        {
            this.jfields_TransformInfoObjectConfig();
        this.ownerTransformInfoInterface = transformInfoInterface;
        this.createDocument();
        Attr configNameAttr = this.document.createAttribute(TransformInfoObjectConfigData.getInstance().NAME);
        configNameAttr.setValue(name);
        Node objectConfigNode = this.document.getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME).item(0);
        objectConfigNode.appendChild(configNameAttr);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("TransformInfo: ");
            if (this.ownerTransformInfoInterface != null)
            {
                stringBuffer.append_(this.ownerTransformInfoInterface.getName());
            }
            else
            {
                stringBuffer.append_("No Owner!?#@");
            }
            stringBuffer.append_("\nConstructed with document: ");
            stringBuffer.append_(JR.toString(this));
            this.logUtil.putF(JR.toString(stringBuffer), this, "Constructor(TransformInfoInterface, name, type)");
        }
        }
    

        public void createDocument()
        {
        this.document = DomDocumentHelper.create();
        Node objectConfigNode = this.document.createElement(TransformInfoObjectConfigData.getInstance().NAME);
        this.document.appendChild(objectConfigNode);
        }
    

        public virtual TransformInfoInterface getTransformInfoInterface()
        {
        return this.ownerTransformInfoInterface;
        }
    

        public virtual Document toXmlDoc()
        {
        return this.document;
        }
    

        public virtual void setDocument(Document document)
        {
        this.document = document;
        }
    

        public virtual bool containsView(TransformInfoInterface transformInfoInterface)
        {
        Node objectConfigNode = this.document.getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME).item(0);
        NodeList viewNodeList = objectConfigNode.getChildNodes();
        int32 numberOfViews = viewNodeList.getLength();
        for (int32 index = 0; index < numberOfViews; index++)
        {
            Node viewNode = viewNodeList.item(index);
            NamedNodeMap viewAttributes = viewNode.getAttributes();
            Attr attrNode = ((Attr)(Object)(viewAttributes.getNamedItem(TransformInfoData.getInstance().NAME)));
            if (JString.compareTo(transformInfoInterface.getName(), attrNode.getValue()) == 0)
            {
                return true;
            }
        }
        return false;
        }
    

        public NamedNodeMap getTemplateAttributes()
        {
        Node componentNode = this.document.getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME).item(0);
        return componentNode.getAttributes();
        }
    

        public virtual String getName()
        {
        Attr attrNode = ((Attr)(Object)(this.getTemplateAttributes().getNamedItem(TransformInfoObjectConfigData.getInstance().NAME)));
        return attrNode.getValue();
        }
    

        public virtual void setName(String name)
        {
        Attr attrNode = ((Attr)(Object)(this.getTemplateAttributes().getNamedItem(TransformInfoObjectConfigData.getInstance().NAME)));
        attrNode.setValue(name);
        }
    

        public BasicArrayList getNodeVector(String nodeName)
        {
        NodeList componentsNodeList = this.document.getElementsByTagName(nodeName);
        if ((componentsNodeList != null) && (componentsNodeList.getLength() > 0))
        {
            BasicArrayList viewNodeVector = DomSearchHelper.getAllNodes(TransformInfoData.getInstance().NAME, componentsNodeList.item(0).getChildNodes());
            int32 numberOfViews = viewNodeVector.size();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Number Of ");
                stringBuffer.append_(nodeName);
                stringBuffer.append_(" Nodes: ");
                stringBuffer.appendint(numberOfViews);
                this.logUtil.putF(JR.toString(stringBuffer), this, "getNodeVector(nodename)");
            }
            return viewNodeVector;
        }
        return new BasicArrayListD();
        }
    

        public BasicArrayList getTransformDomNodes(String nodeName)
        {
        BasicArrayList viewVector = new BasicArrayListD();
        BasicArrayList viewNodeVector = this.getNodeVector(nodeName);
        int32 size = viewNodeVector.size();
        for (int32 index = 0; index < size; index++)
        {
            Node viewNode = ((Node)(Object)(viewNodeVector.get(index)));
            viewVector.add(new TransformInfoDomNode(viewNode));
        }
        return viewVector;
        }
    

        public virtual BasicArrayList getTransforms(String nodeName)
        {
        BasicArrayList viewVector = new BasicArrayListD();
        BasicArrayList viewNodeVector = this.getNodeVector(nodeName);
        int32 size = viewNodeVector.size();
        for (int32 index = 0; index < size; index++)
        {
            Node viewNode = ((Node)(Object)(viewNodeVector.get(index)));
            viewVector.add(new TransformInfoDomNode(viewNode).getTransformInfoInterface());
        }
        return viewVector;
        }
    

        public virtual BasicArrayList getTransformsGroup(String group)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Started: ", JR.str(group)), this, "getTransformsGroup()");
        }
        BasicArrayList viewVector = new BasicArrayListD();
        String GROUP = TransformInfosData.getInstance().GROUP;
        NodeList componentsNodeList = this.document.getElementsByTagName(GROUP);
        if ((componentsNodeList != null) && (componentsNodeList.getLength() > 0))
        {
            Node componentsNode = componentsNodeList.item(0);
            int32 length = componentsNodeList.getLength();
            for (int32 index = 0; index < length; index++)
            {
                Node node = componentsNodeList.item(index);
                NamedNodeMap attributes = node.getAttributes();
                Attr attrNode = ((Attr)(Object)(attributes.getNamedItem(GROUP)));
                String value = attrNode.getValue();
                if (JString.compareTo(value, group) == 0)
                {
                    componentsNode = node;
                    break;
                }
            }
            BasicArrayList viewNodeVector = DomSearchHelper.getAllNodes(TransformInfoData.getInstance().NAME, componentsNode.getChildNodes());
            int32 numberOfViews = viewNodeVector.size();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Number Of Nodes: ", JR.str(numberOfViews)), this, "getTransformsGroup()");
            }
            int32 size = viewNodeVector.size();
            for (int32 index = 0; index < size; index++)
            {
                Node viewNode = ((Node)(Object)(viewNodeVector.get(index)));
                viewVector.add(new TransformInfoDomNode(viewNode));
            }
        }
        else
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                if (componentsNodeList == null)
                {
                    this.logUtil.putF("Number Of Nodes: NULL", this, "getTransformsGroup()");
                }
                else
                {
                    this.logUtil.putF("Number Of Nodes: 0", this, "getTransformsGroup()");
                }
            }
        }
        return viewVector;
        }
    

        public virtual BasicArrayList getTransformDomNodes()
        {
        return this.getTransformDomNodes(TransformInfosData.getInstance().GROUP);
        }
    

        public virtual BasicArrayList getTransforms()
        {
        return this.getTransforms(TransformInfosData.getInstance().NAME);
        }
    

        public virtual BasicArrayList getGroupTransforms()
        {
        return this.getTransforms(TransformInfosData.getInstance().GROUP);
        }
    

        public virtual BasicArrayList getParentTransforms()
        {
        return this.getTransforms(TransformInfoData.getInstance().PARENT);
        }
    

        public Node getRootNode()
        {
        return this.document.getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME).item(0);
        }
    

        public virtual void setOutputTypeName(String outputTypeName)
        {
        this.outputTypeName = outputTypeName;
        }
    

        public virtual String getOutputTypeName()
        {
        return this.outputTypeName;
        }
    

        public virtual String getInputOutputTypeName()
        {
        Node node = DomSearchHelper.getNode(InputOutputTypeData.getInstance().NAME, this.getRootNode().getChildNodes());
        return DomNodeHelper.getTextNodeValue(node);
        }
    

        public virtual String getInputOutputTypeFile()
        {
        Node node = DomSearchHelper.getNode(InputOutputTypeData.getInstance().FILE, this.getRootNode().getChildNodes());
        return DomNodeHelper.getTextNodeValue(node);
        }
    

        public virtual String getImportUriPath()
        {
        Node node = DomSearchHelper.getNode(XslData.getInstance().ROOT_IMPORT_URI, this.getRootNode().getChildNodes());
        return DomNodeHelper.getTextNodeValue(node);
        }
    

        public override String toString()
        {
        {
            if (this.document != null)
            {
                return XmlDocumentHelper.toString(this.document);
            }
            else
            {
                return null;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.putF("DOM Document error", this, this.commonStrings.TOSTRING);
            }
            return null;
        }
        }
    }
}

