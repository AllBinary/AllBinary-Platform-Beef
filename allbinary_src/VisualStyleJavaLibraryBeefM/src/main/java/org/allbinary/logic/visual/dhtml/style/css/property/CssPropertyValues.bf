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

    public class CssPropertyValues : DomNodeInterface
    {
        public LogUtil logUtil;
        public BasicArrayList propertyValueVector;

        public void jfields_CssPropertyValues()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_CssPropertyValues();
        this.propertyValueVector = new BasicArrayListD();
        }
    

        public this(Node node)
        {
            this.jfields_CssPropertyValues();
        HashMap indexPropertyValueHashMap = StdUtil.getInstance().createHashMap();
        this.propertyValueVector = new BasicArrayListD();
        BasicArrayList cssPropertyNodeVector = DomSearchHelper.getAllNodes(CssPropertyValueData.getInstance().NAME, node.getChildNodes());
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().STYLE))
        {
            this.logUtil.putF(JR.cat("Number Of Properties: ", JR.str(cssPropertyNodeVector.size())), this, "CssProperties()");
        }
        int32 size = cssPropertyNodeVector.size();
        for (int32 index = 0; index < size; index++)
        {
            Node cssPropertyValueNode = ((Node)(Object)(cssPropertyNodeVector.get(index)));
            Node valueNode = DomSearchHelper.getNode(DomData.VALUE, cssPropertyValueNode.getChildNodes());
            String propertyValue = DomNodeHelper.getTextNodeValue(valueNode);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().STYLE))
            {
                this.logUtil.putF(JR.cat("Property Value: ", JR.str(propertyValue)), this, "CssProperties()");
            }
            Node indexNode = DomSearchHelper.getNode(DomData.INDEX, cssPropertyValueNode.getChildNodes());
            String indexValue = DomNodeHelper.getTextNodeValue(indexNode);
            indexPropertyValueHashMap.put(indexValue, propertyValue);
        }
        int32 size2 = indexPropertyValueHashMap.keySet().size();
        for (int32 index = 0; index < size2; index++)
        {
            Object indexInt = JR.boxInteger(index);
            String propertyValue = ((String)(Object)(indexPropertyValueHashMap.get(JR.toString(indexInt))));
            this.propertyValueVector.add(propertyValue);
        }
        }
    

        public virtual HashMap toHashMap()
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        CssPropertyValueData cssPropertyValueData = CssPropertyValueData.getInstance();
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        StringMaker stringBuffer = new StringMaker();
        int32 size = this.propertyValueVector.size();
        for (int32 index = 0; index < size; index++)
        {
            String value = ((String)(Object)(this.propertyValueVector.get(index)));
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_(cssPropertyValueData.NAME);
            stringBuffer.append_(commonSeps.BRACKET_OPEN);
            stringBuffer.appendint(index);
            stringBuffer.append_(commonSeps.BRACKET_CLOSE);
            hashMap.put(JR.toString(stringBuffer), value);
            index++;
        }
        return hashMap;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            HashMap hashMap = this.toHashMap();
            this.logUtil.putF(JR.cat("CssPropertyValues HashMap: ", JR.str(JR.toString(hashMap))), this, "toXmlNode()");
        }
        return ModDomHelper.createNameValueIndexNodes(document, CssPropertyData.getInstance().VALUES, CssPropertyValueData.getInstance().NAME, this.propertyValueVector);
        }
    }
}

