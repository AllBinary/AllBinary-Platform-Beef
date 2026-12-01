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

    public class DomNodeHelper
    {
    

        public this()
        {
        }
    

        public static Node getFirstChildElement(Node parentNode)
        {
        Node node = parentNode.getFirstChild();
        if ((node != null) && (node.getNodeType() != Node.ELEMENT_NODE))
        {
            NodeList nodeList = parentNode.getChildNodes();
            for (int32 index = 0; index < nodeList.getLength(); index++)
            {
                node = nodeList.item(index);
                if (node.getNodeType() == 1)
                {
                    break;
                }
            }
        }
        return node;
        }
    

        public static String getTextNodeValue(Node node)
        {
        Node nodeTextNode = node.getFirstChild();
        if (nodeTextNode != null)
        {
            return nodeTextNode.getNodeValue();
        }
        else
        {
            return StringUtil.getInstance().EMPTY_STRING;
        }
        }
    

        public static String getTextNodeValue(String nodeName, NodeList nodeList)
        {
        Node node = DomSearchHelper.getNode(nodeName, nodeList);
        return DomNodeHelper.getTextNodeValue(node);
        }
    

        public static String getTextNodesValue(Node node)
        {
        StringMaker stringBuffer = new StringMaker();
        NodeList nodeList = node.getChildNodes();
        for (int32 index = 0; index < nodeList.getLength(); index++)
        {
            Node nodeTextNode = nodeList.item(index);
            if (nodeTextNode.getNodeType() == Node.TEXT_NODE)
            {
                if (nodeTextNode != null)
                {
                    stringBuffer.append_(nodeTextNode.getNodeValue());
                }
            }
        }
        return JR.toString(stringBuffer);
        }
    }
}

