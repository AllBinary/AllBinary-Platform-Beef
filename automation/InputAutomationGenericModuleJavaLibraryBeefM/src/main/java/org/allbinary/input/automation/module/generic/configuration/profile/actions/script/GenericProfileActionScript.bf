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

    public class GenericProfileActionScript : DefaultMutableTreeNode, ProfileActionScriptNodeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public GenericProfileActionJPanel genericProfileActionJPanel;
        public BasicArrayList profileActionConditionInterfaceVector;
        public const String NAME = "Root";

        public void jfields_GenericProfileActionScript()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(GenericProfileActionJPanel genericProfileActionJPanel, Node node) : base(GenericProfileActionScript.NAME)
        {
            this.jfields_GenericProfileActionScript();
        
        this.genericProfileActionJPanel = genericProfileActionJPanel;
        this.setProfileActionConditionInterfaceVector(new BasicArrayListD());
        Node actionScriptNode = DomSearchHelper.getNode(GenericProfileActionData.SCRIPT, node.getChildNodes());
        if (actionScriptNode != null)
        {
            NodeList nodeList = actionScriptNode.getChildNodes();
            for (int32 index = 0; index < nodeList.getLength(); index++)
            {
                Node actionConditionNode = nodeList.item(index);
                if (actionConditionNode.getNodeType() == Node.ELEMENT_NODE)
                {
                    this.addCondition(ProfileActionScriptConditionFactory.getInstance(actionConditionNode));
                }
            }
        }
        else
        {
            { JR.Throw(new JException("Profile Action Script Node Null")); return; }
        }
        }
    

        public this(GenericProfileActionJPanel genericProfileActionJPanel)
        {
            this.jfields_GenericProfileActionScript();
        this.genericProfileActionJPanel = genericProfileActionJPanel;
        this.setProfileActionConditionInterfaceVector(new BasicArrayListD());
        }
    

        public virtual void addCondition(ProfileActionScriptNodeInterface profileActionScriptNodeInterface)
        {
        this.logUtil.putF(this.commonStrings.START, this, "addCondition");
        this.getProfileActionConditionInterfaceVector().add(profileActionScriptNodeInterface);
        this.add(profileActionScriptNodeInterface);
        }
    

        public virtual void removeCondition(ProfileActionScriptNodeInterface profileActionScriptNodeInterface)
        {
        this.logUtil.putF(this.commonStrings.START, this, "removeCondition");
        this.getProfileActionConditionInterfaceVector().remove(profileActionScriptNodeInterface);
        this.remove(profileActionScriptNodeInterface);
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        this.logUtil.putF(JR.cat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()");
        return hashMap;
        }
    

        public virtual BasicArrayList getProfileActionConditionInterfaceVector()
        {
        return this.profileActionConditionInterfaceVector;
        }
    

        public virtual void setProfileActionConditionInterfaceVector(BasicArrayList profileActionConditionInterfaceVector)
        {
        this.profileActionConditionInterfaceVector = profileActionConditionInterfaceVector;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = document.createElement(GenericProfileActionData.SCRIPT);
        BasicArrayList vector = this.getProfileActionConditionInterfaceVector();
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            ProfileActionScriptConditionInterface profileActionConditionInterface = ((ProfileActionScriptConditionInterface)(Object)(vector.get(index)));
            node.appendChild(profileActionConditionInterface.toXmlNode(document));
        }
        return node;
        }
    }
}

