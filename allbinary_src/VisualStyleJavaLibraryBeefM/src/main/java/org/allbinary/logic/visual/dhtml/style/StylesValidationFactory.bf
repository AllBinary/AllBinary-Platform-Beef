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

    public class StylesValidationFactory
    {
        public LogUtil logUtil;
        public static StylesValidationFactory instance;

        static this()
        {
            StylesValidationFactory.instance = new StylesValidationFactory();
        }

        public void jfields_StylesValidationFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static StylesValidationFactory getInstance()
        {
        return StylesValidationFactory.instance;
        }
    

        public this()
        {
            this.jfields_StylesValidationFactory();
        }
    

        public virtual BasicArrayList getInstance(Document document)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        NodeList nodeList = document.getElementsByTagName(StylesData.getInstance().NAME);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Style Present: ", JR.str(XmlDocumentHelper.toString(document))), this, commonStrings.GET_INSTANCE);
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Styles Present: ", JR.str(nodeList.getLength())), this, commonStrings.GET_INSTANCE);
        }
        for (int32 index = 0; index < nodeList.getLength(); index++)
        {
            Node stylesNode = nodeList.item(index);
            BasicArrayList styleNodeList = DomSearchHelper.getAllNodes(StyleData.getInstance().NAME, stylesNode.getChildNodes());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Number Of Style Nodes Present: ", JR.str(styleNodeList.size())), this, commonStrings.GET_INSTANCE);
            }
            for (int32 styleNodesIndex = 0; styleNodesIndex < styleNodeList.size(); styleNodesIndex++)
            {
                Node styleNode = ((Node)(Object)(styleNodeList.get(styleNodesIndex)));
                BasicArrayList cssElementStyleNodeList = DomSearchHelper.getAllNodes(CssElementData.getInstance().NAME, styleNode.getChildNodes());
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF(JR.cat("Number Of Element Nodes Present: ", JR.str(cssElementStyleNodeList.size())), this, commonStrings.GET_INSTANCE);
                }
                return CssElementsValidationFactory.getInstance(cssElementStyleNodeList);
            }
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF("No Style Present", this, commonStrings.GET_INSTANCE);
        }
        return new BasicArrayListD();
        }
    

        public static BasicArrayList getInstance(HashMap hashMap)
        {
        Document stylesDocument = ((Document)(Object)(hashMap.get(NameSpaceRequestParamData.DOCUMENT)));
        return StylesValidationFactory.getInstance().getInstance(stylesDocument);
        }
    }
}

