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

    public class TransformInfoPropertiesFactory
    {
        public LogUtil logUtil;
        public static TransformInfoPropertiesFactory instance;

        static this()
        {
            TransformInfoPropertiesFactory.instance = new TransformInfoPropertiesFactory();
        }

        public void jfields_TransformInfoPropertiesFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static TransformInfoPropertiesFactory getInstance()
        {
        return TransformInfoPropertiesFactory.instance;
        }
    

        public this()
        {
            this.jfields_TransformInfoPropertiesFactory();
        }
    

        public virtual TransformInfoProperties getInstance(Node node)
        {
        NodeList transformInfoChildNodeList = node.getChildNodes();
        TransformInfoData transformInfoData = TransformInfoData.getInstance();
        NamedNodeMap attributes = node.getAttributes();
        Attr attrNode = ((Attr)(Object)(attributes.getNamedItem(transformInfoData.NAME)));
        String name = attrNode.getValue();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat(JR.cat(JR.str(CommonLabels.getInstance().NEXT), " View Name: "), JR.str(name)), this, "toTransformInfoPropertiesHashMap()");
        }
        Node labelNode = DomSearchHelper.getNodeNoThrow(transformInfoData.LABEL, transformInfoChildNodeList);
        String label = DomNodeHelper.getTextNodesValue(labelNode);
        if (label == null)
        {
            label = name;
        }
        Node descriptionNode = DomSearchHelper.getNode(transformInfoData.DESCRIPTION, transformInfoChildNodeList);
        String description = DomNodeHelper.getTextNodesValue(descriptionNode);
        Node objectFileNode = DomSearchHelper.getNode(transformInfoData.OBJECTFILENAME, transformInfoChildNodeList);
        String objectFileName = DomNodeHelper.getTextNodeValue(objectFileNode);
        Node objectConfigFileNode = DomSearchHelper.getNode(transformInfoData.OBJECTCONFIGFILENAME, transformInfoChildNodeList);
        String objectConfigFileName = DomNodeHelper.getTextNodeValue(objectConfigFileNode);
        Node templateFileNode = DomSearchHelper.getNode(transformInfoData.TEMPLATEFILENAME, transformInfoChildNodeList);
        String templateFileName = DomNodeHelper.getTextNodeValue(templateFileNode);
        TransformInfoProperties transformInfoProperties = new TransformInfoProperties(name, label, description, objectFileName, objectConfigFileName, templateFileName);
        return transformInfoProperties;
        }
    }
}

