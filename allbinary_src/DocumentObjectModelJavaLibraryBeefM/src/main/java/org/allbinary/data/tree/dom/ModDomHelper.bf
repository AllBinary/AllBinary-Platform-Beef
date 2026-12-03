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

    public class ModDomHelper
    {
    

        public this()
        {
        }
    

        public static Node createTextNode(Document document, String name, String text)
        {
        Node newValueNode = document.createElement(name);
        Node newValueTextNode = document.createTextNode(text);
        newValueNode.appendChild(newValueTextNode);
        return newValueNode;
        }
    

        public static Node createValueNode(Document document, String text)
        {
        return ModDomHelper.createTextNode(document, DomData.VALUE, text);
        }
    

        public static Node createNameNode(Document document, String text)
        {
        return ModDomHelper.createTextNode(document, DomData.NAME, text);
        }
    

        public static Node createIndexNode(Document document, int32 index)
        {
        return ModDomHelper.createTextNode(document, DomData.INDEX, JR.toString(JR.boxInteger(index)));
        }
    

        public static Node createNameValueNodes(Document document, String elementName, String nameText, String valueText)
        {
        Node newNode = document.createElement(elementName);
        newNode.appendChild(ModDomHelper.createNameNode(document, nameText));
        newNode.appendChild(ModDomHelper.createValueNode(document, valueText));
        return newNode;
        }
    

        public static Node createNameValueNodes(Document document, String elementNameAndNameText, String valueText)
        {
        Node newNode = ModDomHelper.createNameValueNodes(document, elementNameAndNameText, elementNameAndNameText, valueText);
        return newNode;
        }
    

        public static Node createNameValueIndexNodes(Document document, String elementNameAndNameText, int32 index, String valueText)
        {
        Node newNode = ModDomHelper.createNameValueNodes(document, elementNameAndNameText, valueText);
        newNode.appendChild(ModDomHelper.createIndexNode(document, index));
        return newNode;
        }
    

        public static Node createNameValueNodes(Document document, String rootNode, HashMap hashMap)
        {
        Node node = document.createElement(rootNode);
        return ModDomHelper.createNameValueNodes(document, node, hashMap);
        }
    

        public static Node createNameValueNodes(Document document, Node node, HashMap hashMap)
        {
        StringUtil stringUtil = StringUtil.getInstance();
        Set keySet = hashMap.keySet();
        Object[] keyArray = keySet.toArray();
        int32 size = ((int32)keyArray.Count);
        for (int32 i = 0; i < size; i++)
        {
            Object objectKey = keyArray[i];
            String name = ((String)(Object)(objectKey));
            Object anyType = ((Object)(hashMap.get(objectKey)));
            if (anyType == null)
            {
                String value = stringUtil.EMPTY_STRING;
                node.appendChild(ModDomHelper.createNameValueNodes(document, name, value));
            }
            else if ((anyType is String))
            {
                String value = stringUtil.getNonNull(((String)(Object)(anyType)));
                node.appendChild(ModDomHelper.createNameValueNodes(document, name, value));
            }
            else if ((anyType is HashMap))
            {
                node.appendChild(ModDomHelper.createNameValueNodes(document, name, hashMap));
            }
            else
            {
                { JR.Throw(new JException(JR.cat("HashMap value is the wrong instance and is: ", JR.str(ClassUtil.viewAll(anyType, CommonSeps.getInstance().NEW_LINE))))); return default; }
            }
        }
        return node;
        }
    

        public static Node createNameValueNodes(Document document, String rootNodeName, String duplicateNodeName, BasicArrayList valueVector)
        {
        StringUtil stringUtil = StringUtil.getInstance();
        Node node = document.createElement(rootNodeName);
        int32 size = valueVector.size();
        for (int32 i = 0; i < size; i++)
        {
            String value = stringUtil.getNonNull(((String)(Object)(valueVector.get(i))));
            node.appendChild(ModDomHelper.createNameValueNodes(document, duplicateNodeName, value));
        }
        return node;
        }
    

        public static Node createNameValueIndexNodes(Document document, String rootNodeName, String duplicateNodeName, BasicArrayList valueVector)
        {
        StringUtil stringUtil = StringUtil.getInstance();
        Node node = document.createElement(rootNodeName);
        int32 size = valueVector.size();
        for (int32 index = 0; index < size; index++)
        {
            String value = stringUtil.getNonNull(((String)(Object)(valueVector.get(index))));
            node.appendChild(ModDomHelper.createNameValueIndexNodes(document, duplicateNodeName, index, value));
        }
        return node;
        }
    

        public static Node createNodeWithValueNodes(Document document, String rootNode, HashMap hashMap)
        {
        Node node = document.createElement(rootNode);
        return ModDomHelper.createNodeWithValueNodes(document, node, hashMap);
        }
    

        public static Node createNodeWithValueNodes(Document document, Node node, HashMap hashMap)
        {
        StringUtil stringUtil = StringUtil.getInstance();
        Set keySet = hashMap.keySet();
        Object[] keyArray = keySet.toArray();
        int32 size = ((int32)keyArray.Count);
        for (int32 i = 0; i < size; i++)
        {
            String name = ((String)(Object)(keyArray[i]));
            Object anyType = ((Object)(hashMap.get(name)));
            String value = stringUtil.getNonNull(((String)(Object)(anyType)));
            node.appendChild(ModDomHelper.createTextNode(document, name, value));
        }
        return node;
        }
    }
}

