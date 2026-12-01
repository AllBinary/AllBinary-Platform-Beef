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

    public class CssProperty : DomNodeInterface
    {
        public LogUtil logUtil;
        public String propertyName;
        public CssPropertyValues cssPropertyValues;

        public void jfields_CssProperty()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(String name)
        {
            this.jfields_CssProperty();
        this.propertyName = name;
        this.cssPropertyValues = new CssPropertyValues();
        }
    

        public this(Node node)
        {
            this.jfields_CssProperty();
        Node propertyNode = DomSearchHelper.getNode(DomData.VALUE, node.getChildNodes());
        this.propertyName = DomNodeHelper.getTextNodeValue(propertyNode);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().STYLE))
        {
            this.logUtil.putF(JR.cat("Name: ", JR.str(this.getName())), this, "CssProperty()");
        }
        Node propertyValuesNode = DomSearchHelper.getNode(CssPropertyData.getInstance().VALUES, node.getChildNodes());
        this.cssPropertyValues = new CssPropertyValues(propertyValuesNode);
        }
    

        public virtual String getName()
        {
        return this.propertyName;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(CssPropertyData.getInstance().NAME, this.propertyName);
        return hashMap;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        HashMap hashMap = this.toHashMap();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("CssView HashMap: ", JR.str(JR.toString(hashMap))), this, "toXmlNode()");
        }
        Node node = ModDomHelper.createNameValueNodes(document, CssPropertyData.getInstance().NAME, this.propertyName);
        node.appendChild(this.cssPropertyValues.toXmlNode(document));
        return node;
        }
    }
}

