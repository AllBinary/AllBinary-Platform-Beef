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

    public class CssElementView : DomNodeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String TITLE;
        public String DESCRIPTION;
        public String value;
        public String title;
        public String description;
        public BasicArrayList cssElementVector;
        public BasicArrayList cssPropertyVector;

        public void jfields_CssElementView()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.TITLE = "title";
            this.DESCRIPTION = "description";
        }
    

        public this()
        {
            this.jfields_CssElementView();
        this.cssPropertyVector = new BasicArrayListD();
        StringUtil stringUtil = StringUtil.getInstance();
        this.title = stringUtil.EMPTY_STRING;
        this.description = stringUtil.EMPTY_STRING;
        this.value = stringUtil.EMPTY_STRING;
        }
    

        public this(Node node)
        {
            this.jfields_CssElementView();
        {
            Node valueNode = DomSearchHelper.getNode(DomData.VALUE, node.getChildNodes());
            this.value = DomNodeHelper.getTextNodeValue(valueNode);
            Node titleValueNode = DomSearchHelper.getNodeNoThrow(this.TITLE, node.getChildNodes());
            if (titleValueNode != null)
            {
                this.title = DomNodeHelper.getTextNodeValue(titleValueNode);
            }
            else
            {
                StringUtil stringUtil = StringUtil.getInstance();
                this.title = stringUtil.EMPTY_STRING;
            }
            Node descriptionValueNode = DomSearchHelper.getNodeNoThrow(this.DESCRIPTION, node.getChildNodes());
            if (descriptionValueNode != null)
            {
                this.description = DomNodeHelper.getTextNodeValue(descriptionValueNode);
            }
            else
            {
                this.description = StringUtil.getInstance().EMPTY_STRING;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.toString(new StringMaker().append_("Value: ").append_(this.value).append_("\nTitle: ").append_(this.title).append_("\nDescription: ").append_(this.description)), this, this.commonStrings.CONSTRUCTOR);
            }
            BasicArrayList cssElementStyleNodeVector = DomSearchHelper.getAllNodes(CssElementData.getInstance().NAME, node.getChildNodes());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Child Css Elements: ", JR.str(cssElementStyleNodeVector.size())), this, "CssElementView()");
            }
            this.cssElementVector = CssElementsValidationFactory.getInstance(cssElementStyleNodeVector);
            NodeList nodeList = node.getChildNodes();
            this.cssPropertyVector = CssPropertiesValidationFactory.getInstance(nodeList);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(JR.toString(new StringMaker().append_("Value: ").append_(this.value).append_("\nTitle: ").append_(this.title).append_("\nDescription: ").append_(this.description)), this, this.commonStrings.CONSTRUCTOR, e);
            }
            { JR.Throw(new JException("CssElementView")); return; }
        }
        }
    

        public virtual String getValue()
        {
        return this.value;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(DomData.VALUE, this.value);
        hashMap.put(this.TITLE, this.title);
        hashMap.put(this.DESCRIPTION, this.description);
        return hashMap;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        HashMap hashMap = this.toHashMap();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("CssView HashMap: ", JR.str(JR.toString(hashMap))), this, "toXmlNode");
        }
        Node node = ModDomHelper.createNodeWithValueNodes(document, CssElementData.getInstance().NAME, hashMap);
        int32 size = this.cssPropertyVector.size();
        for (int32 index = 0; index < size; index++)
        {
            DomNodeInterface cssPropertyDomNodeInterface = ((DomNodeInterface)(Object)(this.cssPropertyVector.get(index)));
            node.appendChild(cssPropertyDomNodeInterface.toXmlNode(document));
        }
        int32 size2 = this.cssElementVector.size();
        for (int32 index = 0; index < size2; index++)
        {
            DomNodeInterface cssElementDomNodeInterface = ((DomNodeInterface)(Object)(this.cssElementVector.get(index)));
            node.appendChild(cssElementDomNodeInterface.toXmlNode(document));
        }
        return node;
        }
    }
}

