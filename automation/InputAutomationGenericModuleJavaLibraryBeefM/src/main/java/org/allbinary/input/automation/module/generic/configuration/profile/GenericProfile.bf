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

    public class GenericProfile
    {
        public LogUtil logUtil;
        public String name;
        public BasicArrayList vector;
        public GenericProfileActions genericProfileActions;

        public void jfields_GenericProfile()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(Node node)
        {
            this.jfields_GenericProfile();
        this.setName(DomNodeHelper.getTextNodeValue(node));
        this.vector = new BasicArrayListD();
        NodeList nodeList = node.getChildNodes();
        this.logUtil.putF(JR.cat(JR.cat(JR.cat("Name: ", JR.str(this.getName())), " Child Nodes: "), JR.str(nodeList.getLength())), this, "Contructor");
        for (int32 index = 0; index < nodeList.getLength(); index++)
        {
            Node profileNode = nodeList.item(index);
            if (profileNode.getNodeName().compareTo(GenericProfileDataWorkerData.NAME) == 0)
            {
                GenericProfileDataWorkerType genericProfileDataWorkerType = GenericProfileDataWorkerType.getInstance(profileNode);
                this.logUtil.putF(JR.cat("Adding GenericProfileDataWorkerType: ", JR.str(JR.toString(genericProfileDataWorkerType))), this, "Contructor");
                this.vector.add(genericProfileDataWorkerType);
            }
        }
        }
    

        public this(String name)
        {
            this.jfields_GenericProfile();
        this.setName(name);
        this.vector = new BasicArrayListD();
        }
    

        public virtual BasicArrayList getGenericProfileDataWorkerTypeVector()
        {
        return this.vector;
        }
    

        public virtual void add(GenericProfileDataWorkerType genericProfileDataWorkerType)
        {
        if (!(this.vector.contains(genericProfileDataWorkerType)))
        {
            this.vector.add(genericProfileDataWorkerType);
        }
        }
    

        public virtual void remove(GenericProfileDataWorkerType genericProfileDataWorkerType)
        {
        this.vector.remove(genericProfileDataWorkerType);
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = ModDomHelper.createTextNode(document, GenericProfileData.NAME, this.name);
        int32 size = this.vector.size();
        for (int32 index = 0; index < size; index++)
        {
            GenericProfileDataWorkerType genericProfileDataWorkerType = ((GenericProfileDataWorkerType)(Object)(this.vector.get(index)));
            node.appendChild(genericProfileDataWorkerType.toXmlNode(document));
        }
        return node;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        }
    

        public virtual GenericProfileActions getGenericProfileActions()
        {
        return this.genericProfileActions;
        }
    

        public virtual void setGenericProfileActions(GenericProfileActions genericProfileActions)
        {
        this.genericProfileActions = genericProfileActions;
        }
    }
}

