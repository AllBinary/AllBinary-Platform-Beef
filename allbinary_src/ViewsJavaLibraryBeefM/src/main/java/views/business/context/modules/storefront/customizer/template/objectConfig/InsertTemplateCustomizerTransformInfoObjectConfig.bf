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

    public class InsertTemplateCustomizerTransformInfoObjectConfig : NoTemplateTransformInfoObjectConfig
    {
        public LogUtil logUtil;

        public void jfields_InsertTemplateCustomizerTransformInfoObjectConfig()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_InsertTemplateCustomizerTransformInfoObjectConfig();
        
        }
    

        public this(TransformInfoInterface transformInfoInterface, Document document) : base(transformInfoInterface, document)
        {
            this.jfields_InsertTemplateCustomizerTransformInfoObjectConfig();
        
        this.setDocument(this.generate(this.toXmlDoc()));
        }
    

        public this(TransformInfoInterface transformInfoInterface, String name, String type) : base(transformInfoInterface, name, type)
        {
            this.jfields_InsertTemplateCustomizerTransformInfoObjectConfig();
        
        this.setDocument(this.generate(this.toXmlDoc()));
        }
    

        public virtual void set(String aParentViewName)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Setting: ", JR.str(aParentViewName)), this, "set()");
        }
        Document document = this.toXmlDoc();
        NodeList parentComponentsNodeList = document.getElementsByTagName(TransformInfosData.getInstance().NAME);
        if ((parentComponentsNodeList != null) && (parentComponentsNodeList.getLength() > 0))
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF("Replacing", this, "set()");
            }
            Node componentNode = parentComponentsNodeList.item(0).getChildNodes().item(0);
            if (componentNode != null)
            {
                document.removeChild(componentNode);
            }
            parentComponentsNodeList.item(0).appendChild(new TransformInfoDomNodeView(aParentViewName).toXmlNode(document));
        }
        else
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF("Setting", this, "set()");
            }
            Node objectConfigNode = document.getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME).item(0);
            Node parentComponentsNode = document.createElement(TransformInfosData.getInstance().NAME);
            objectConfigNode.appendChild(parentComponentsNode);
            TransformInfoDomNodeView transformInfoDomNodeView = new TransformInfoDomNodeView(aParentViewName);
            parentComponentsNode.appendChild(transformInfoDomNodeView.toXmlNode(document));
        }
        }
    }
}

