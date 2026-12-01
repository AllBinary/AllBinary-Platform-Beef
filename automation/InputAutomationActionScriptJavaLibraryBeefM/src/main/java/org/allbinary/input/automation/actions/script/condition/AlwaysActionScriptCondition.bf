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

    public class AlwaysActionScriptCondition : BasicProfileActionScriptCondition, AlwaysActionScriptConditionInterface
    {
        public LogUtil logUtil;
        public AlwaysActionScriptConditionJPanel alwaysActionScriptConditionJPanel;
        public bool isOn;
        public const String NAME = "Always On/Off";

        public void jfields_AlwaysActionScriptCondition()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(Node node) : base(AlwaysActionScriptCondition.NAME, node)
        {
            this.jfields_AlwaysActionScriptCondition();
        
        Node actionNode = DomSearchHelper.getNode(AlwaysActionScriptConditionData.NAME, node.getChildNodes());
        if (actionNode != null)
        {
            NodeList nodeList = actionNode.getChildNodes();
            for (int32 index = 0; index < nodeList.getLength(); index++)
            {
                Node childNode = nodeList.item(index);
                if (childNode.getNodeName().compareTo(AlwaysActionScriptConditionData.IS_ON) == 0)
                {
                    String booleanString = DomNodeHelper.getTextNodeValue(childNode);
                    this.setIsOn(JR.booleanValue(JR.boxBoolean(booleanString)));
                }
                else
                {
                    { JR.Throw(new JException("Action Script Condition Unknown Node")); return; }
                }
            }
        }
        else
        {
            { JR.Throw(new JException("Action Script Condition Node Null")); return; }
        }
        this.init();
        }
    

        public this() : base(AlwaysActionScriptCondition.NAME)
        {
            this.jfields_AlwaysActionScriptCondition();
        
        this.init();
        }
    

        public void init()
        {
        this.alwaysActionScriptConditionJPanel = new AlwaysActionScriptConditionJPanel(this);
        }
    

        public virtual bool isIsOn()
        {
        return this.isOn;
        }
    

        public virtual void setIsOn(bool isOn)
        {
        this.isOn = isOn;
        }
    

        public override void showDialog()
        {
        this.alwaysActionScriptConditionJPanel.getAlwaysActionJDialog().setVisible(true);
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(AlwaysActionScriptConditionData.IS_ON, JBoolean.toString(this.isIsOn()));
        this.logUtil.putF(JR.cat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()");
        return hashMap;
        }
    

        public override Node toXmlNode(Document document)
        {
        Node node = base.toXmlNode(document);
        node.appendChild(ModDomHelper.createNodeWithValueNodes(document, AlwaysActionScriptConditionData.NAME, this.toHashMap()));
        return node;
        }
    

        public override bool shouldProcess(Object frame)
        {
        if (this.isIsOn())
        {
            return base.shouldProcess(frame);
        }
        return false;
        }
    

        public virtual void log()
        {
        this.logUtil.putF(JR.cat("Is On: ", JR.str(this.isIsOn())), this, "log");
        }
    }
}

