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

    public class GenericProfileAction : DomNodeInterface
    {
        public LogUtil logUtil;
        public String name;
        public GenericProfileActionScript genericProfileActionScript;
        public GenericProfileActionJPanel genericProfileActionJPanel;

        public void jfields_GenericProfileAction()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(GenericProfileActionJPanel genericProfileActionJPanel, Node node)
        {
            this.jfields_GenericProfileAction();
        Node actionNameNode = DomSearchHelper.getNode(GenericProfileActionData.NAME, node.getChildNodes());
        if (actionNameNode != null)
        {
            this.name = DomNodeHelper.getTextNodeValue(actionNameNode);
        }
        else
        {
            { JR.Throw(new JException("Profile Action Name Node Null")); return; }
        }
        this.setGenericProfileActionScript(new GenericProfileActionScript(this.genericProfileActionJPanel, node));
        }
    

        public this(String name)
        {
            this.jfields_GenericProfileAction();
        this.name = name;
        this.setGenericProfileActionScript(new GenericProfileActionScript(this.genericProfileActionJPanel));
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(GenericProfileActionData.NAME, this.name);
        this.logUtil.putF(JR.cat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()");
        return hashMap;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = ModDomHelper.createNodeWithValueNodes(document, GenericProfileActionData.NAME, this.toHashMap());
        node.appendChild(this.getGenericProfileActionScript().toXmlNode(document));
        return node;
        }
    

        public virtual GenericProfileActionScript getGenericProfileActionScript()
        {
        return this.genericProfileActionScript;
        }
    

        public virtual void setGenericProfileActionScript(GenericProfileActionScript genericProfileActionScript)
        {
        this.genericProfileActionScript = genericProfileActionScript;
        }
    }
}

