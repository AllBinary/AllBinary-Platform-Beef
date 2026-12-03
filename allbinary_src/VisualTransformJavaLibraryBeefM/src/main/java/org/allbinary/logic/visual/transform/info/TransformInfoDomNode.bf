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

    public class TransformInfoDomNode
    {
        public LogUtil logUtil;
        public TransformInfoInterface transformInfoInterface;
        public String mappedName;

        public void jfields_TransformInfoDomNode()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(Node node)
        {
            this.jfields_TransformInfoDomNode();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Constructing TransformInfo From TransformInfoDomNode: ", JR.str(node.getNodeName())), this, "TransformInfoDomNode(Node node)");
        }
        TransformInfoData transformInfoData = TransformInfoData.getInstance();
        NamedNodeMap attributes = node.getAttributes();
        Attr attrNode = ((Attr)(Object)(attributes.getNamedItem(transformInfoData.NAME)));
        String name = attrNode.getValue();
        NodeList nodeList = node.getChildNodes();
        if (nodeList.getLength() > 1)
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Constructing Complete TransformInfo Node For: ");
                stringBuffer.append_(name);
                stringBuffer.append_(" with ");
                stringBuffer.appendint(((int32)(nodeList.getLength())));
                stringBuffer.append_(" children");
                this.logUtil.putF(JR.toString(stringBuffer), this, "TransformInfoObjectConfigComponent(Node node)");
            }
            Node objectFileNameNode = DomSearchHelper.getNode(transformInfoData.OBJECTFILENAME, nodeList);
            String objectFileName = DomNodeHelper.getTextNodeValue(objectFileNameNode);
            Node objectConfigFileNameNode = DomSearchHelper.getNode(transformInfoData.OBJECTCONFIGFILENAME, nodeList);
            String objectConfigFileName = DomNodeHelper.getTextNodeValue(objectConfigFileNameNode);
            Node templateFileNameNode = DomSearchHelper.getNode(transformInfoData.TEMPLATEFILENAME, nodeList);
            String templateFileName = DomNodeHelper.getTextNodeValue(templateFileNameNode);
            Node dataFileNameNode = DomSearchHelper.getNode(transformInfoData.DATAFILENAME, nodeList);
            String dataFileName = DomNodeHelper.getTextNodeValue(dataFileNameNode);
            this.transformInfoInterface = ((TransformInfoInterface)(Object)(new TransformInfo(name, objectFileName, objectConfigFileName, templateFileName, dataFileName)));
        }
        else
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Constructing Partial TransformInfo Node For: ");
                stringBuffer.append_(name);
                stringBuffer.append_(" with ");
                stringBuffer.appendint(((int32)(nodeList.getLength())));
                stringBuffer.append_(" children");
                this.logUtil.putF(JR.toString(stringBuffer), this, "TransformInfoObjectConfigComponent(Node node)");
            }
            this.transformInfoInterface = ((TransformInfoInterface)(Object)(new TransformInfo(name)));
        }
        Attr templateAttrNode = ((Attr)(Object)(attributes.getNamedItem(transformInfoData.MAPPED)));
        if (templateAttrNode != null)
        {
            this.mappedName = templateAttrNode.getValue();
        }
        else
        {
            this.mappedName = this.getTransformInfoInterface().getName();
        }
        }
    

        public this(TransformInfoInterface transformInfoInterface)
        {
            this.jfields_TransformInfoDomNode();
        this.transformInfoInterface = transformInfoInterface;
        this.mappedName = transformInfoInterface.getName();
        }
    

        public this(TransformInfoInterface transformInfoInterface, String mappedName)
        {
            this.jfields_TransformInfoDomNode();
        this.transformInfoInterface = transformInfoInterface;
        this.mappedName = mappedName;
        }
    

        public this(String name, String mappedName)
        {
            this.jfields_TransformInfoDomNode();
        this.transformInfoInterface = new TransformInfo(name);
        this.mappedName = mappedName;
        }
    

        public virtual TransformInfoInterface getTransformInfoInterface()
        {
        return this.transformInfoInterface;
        }
    

        public virtual String getMappedName()
        {
        return this.mappedName;
        }
    

        public virtual String getReplaceKey()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("<transform:component name=\"");
        stringBuffer.append_("body");
        stringBuffer.append_("\"/>");
        String key = JR.toString(stringBuffer);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Component Key: ", JR.str(key)), this, "getReplaceKey()");
        }
        return key;
        }
    }
}

