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

    public class DomSearchHelper
    {
    

        public this()
        {
        }
    

        public static Node getNodeNoThrow(String nodeName, NodeList nodeList)
        {
        int32 numberOfNodes = nodeList.getLength();
        for (int32 index = 0; index < numberOfNodes; index++)
        {
            Node node = nodeList.item(index);
            if (node.getNodeName().compareTo(nodeName) == 0)
            {
                return node;
            }
        }
        return null;
        }
    

        public static Node getNode(String nodeName, NodeList nodeList)
        {
        Node node = DomSearchHelper.getNodeNoThrow(nodeName, nodeList);
        if (node != null)
        {
            return node;
        }
        else
        {
            { JR.Throw(new JException(JR.cat(JR.str(nodeName), " Node Not Found in search"))); return default; }
        }
        }
    

        public static NodeList getChildNodeList(String nodeName, NodeList nodeList)
        {
        Node node = DomSearchHelper.getNode(nodeName, nodeList);
        return node.getChildNodes();
        }
    

        public static BasicArrayList getAllNodes(String nodeName, NodeList nodeList)
        {
        BasicArrayList vector = DomSearchHelper.getAllNodesNoThrow(nodeName, nodeList);
        if (vector == null)
        {
            { JR.Throw(new JException(JR.cat(JR.str(nodeName), " Node Not Found in search"))); return default; }
        }
        else
        {
            return vector;
        }
        }
    

        public static BasicArrayList getAllNodesNoThrow(String nodeName, NodeList nodeList)
        {
        BasicArrayList nodeVector = new BasicArrayListD();
        int32 numberOfNodes = nodeList.getLength();
        for (int32 index = 0; index < numberOfNodes; index++)
        {
            Node node = nodeList.item(index);
            if (node.getNodeName().compareTo(nodeName) == 0)
            {
                nodeVector.add(node);
            }
        }
        return nodeVector;
        }
    }
}

