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

    public class DomHelper
    {
        public LogUtil logUtil;
        public static DomHelper instance;

        static this()
        {
            DomHelper.instance = new DomHelper();
        }

        public void jfields_DomHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static DomHelper getInstance()
        {
        return DomHelper.instance;
        }
    

        public this()
        {
            this.jfields_DomHelper();
        }
    

        public virtual Document createDocument()
        {
        {
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document document = builder.newDocument();
            return document;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return null;
        }
        }
    

        public virtual Document createDocument(File xmlFile)
        {
        {
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document document = builder.parse(xmlFile);
            return document;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual String toString(Document document)
        {
        {
            DOMSource domSource = new DOMSource(document);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            StreamResult streamResult = new StreamResult(byteArrayOutputStream);
            TransformerFactory copyTransformerFactory = TransformerFactory.newInstance();
            Transformer copyTransformer = copyTransformerFactory.newTransformer();
            copyTransformer.transform(domSource, streamResult);
            return JR.toString(byteArrayOutputStream);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual void save(File file, Document document)
        {
        {
            TransformerFactory copyTransformerFactory = TransformerFactory.newInstance();
            Transformer copyTransformer = copyTransformerFactory.newTransformer();
            DOMSource domSource = new DOMSource(document);
            file.createNewFile();
            StreamResult streamResult = new StreamResult(file);
            copyTransformer.transform(domSource, streamResult);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    

        public virtual NodeList getChildNodeList(String nodeName, NodeList nodeList)
        {
        int32 numberOfNodes = nodeList.getLength();
        for (int32 index = 0; index < numberOfNodes; index++)
        {
            Node node = nodeList.item(index);
            if (node.getNodeName().compareTo(nodeName) == 0)
            {
                return node.getChildNodes();
            }
        }
        { JR.Throw(new JException(JR.cat(JR.str(nodeName), " Node Not Found"))); return default; }
        }
    

        public virtual BasicArrayList getChildrenWithoutTextNodes(String nodeName, NodeList nodeList)
        {
        BasicArrayList list = new BasicArrayListD();
        NodeList childNodeList = this.getChildNodeList(nodeName, nodeList);
        int32 numberOfChildren = childNodeList.getLength();
        for (int32 index = 0; index < numberOfChildren; index++)
        {
            Node node = childNodeList.item(index);
            if (node.getNodeType() != Node.TEXT_NODE)
            {
                list.add(node);
            }
        }
        return list;
        }
    

        public virtual BasicArrayList getWithoutTextNodes(NodeList nodeList)
        {
        BasicArrayList list = new BasicArrayListD();
        int32 numberOfChildren = nodeList.getLength();
        for (int32 index = 0; index < numberOfChildren; index++)
        {
            Node node = nodeList.item(index);
            if (node.getNodeType() != Node.TEXT_NODE)
            {
                list.add(node);
            }
        }
        return list;
        }
    

        public virtual Node searchNodeList(String nodeName, NodeList nodeList)
        {
        int32 numberOfNodes = nodeList.getLength();
        for (int32 index = 0; index < numberOfNodes; index++)
        {
            Node node = nodeList.item(index);
            this.logUtil.putF(JR.cat("NodeName: ", JR.str(node.getNodeName())), this, "searchNodeList");
            if (node.getNodeName().compareTo(nodeName) == 0)
            {
                return node;
            }
        }
        { JR.Throw(new JException(JR.cat(JR.str(nodeName), " Node Not Found in search"))); return default; }
        }
    

        public virtual Node searchNodeList(String nodeName, BasicArrayList nodeList)
        {
        int32 numberOfNodes = nodeList.size();
        for (int32 index = 0; index < numberOfNodes; index++)
        {
            Node node = ((Node)(Object)(nodeList.get(index)));
            this.logUtil.putF(JR.cat("NodeName: ", JR.str(node.getNodeName())), this, "searchNodeList");
            if (node.getNodeName().compareTo(nodeName) == 0)
            {
                return node;
            }
        }
        { JR.Throw(new JException(JR.cat(JR.str(nodeName), " Node Not Found in search"))); return default; }
        }
    }
}

