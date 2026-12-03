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

    public class TransformInfoPropertiesDocument
    {
        public LogUtil logUtil;
        public Document document;

        public void jfields_TransformInfoPropertiesDocument()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(String filePath)
        {
            this.jfields_TransformInfoPropertiesDocument();
        AbFile xmlFile = AbFile.createAbFile(filePath);
        this.document = DomDocumentFileHelper.createDocument(xmlFile);
        }
    

        public virtual HashMap toTransformInfoPropertiesHashMap()
        {
        {
            HashMap transformInfoPropertiesHashMap = StdUtil.getInstance().createHashMap();
            Node transformInfosNode = this.document.getElementsByTagName(TransformInfosData.getInstance().NAME).item(0);
            NodeList transformInfosChildNodeList = transformInfosNode.getChildNodes();
            BasicArrayList transformInfoNodeVector = DomSearchHelper.getAllNodes(TransformInfoData.getInstance().NAME, transformInfosChildNodeList);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Size: ", JR.str(transformInfoNodeVector.size())), this, "toTransformInfoPropertiesHashMap()");
            }
            int32 size = transformInfoNodeVector.size();
            Node node = null;
            TransformInfoProperties transformInfoProperties = null;
            for (int32 index = 0; index < size; index++)
            {
                node = ((Node)(Object)(transformInfoNodeVector.get(index)));
                transformInfoProperties = TransformInfoPropertiesFactory.getInstance().getInstance(node);
                transformInfoPropertiesHashMap.put(transformInfoProperties.getName(), transformInfoProperties);
            }
            return transformInfoPropertiesHashMap;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, "toTransformInfoPropertiesHashMap()", e);
            }
            return null;
        }
        }
    }
}

