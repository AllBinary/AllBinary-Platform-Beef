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

    public class TimeIntervalActionScriptCondition : BasicProfileActionScriptCondition, TimeIntervalActionScriptConditionInterface
    {
        public LogUtil logUtil;
        public TimeIntervalActionScriptConditionJPanel timeIntervalActionScriptConditionJPanel;
        public TimeDelayHelper timeHelper;
        public const String NAME = "Time Interval";

        public void jfields_TimeIntervalActionScriptCondition()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(Node node) : base(TimeIntervalActionScriptCondition.NAME, node)
        {
            this.jfields_TimeIntervalActionScriptCondition();
        
        Node actionNode = DomSearchHelper.getNode(TimeIntervalActionScriptConditionData.NAME, node.getChildNodes());
        if (actionNode != null)
        {
            NodeList nodeList = actionNode.getChildNodes();
            for (int32 index = 0; index < nodeList.getLength(); index++)
            {
                Node childNode = nodeList.item(index);
                if (childNode.getNodeName().compareTo(TimeIntervalActionScriptConditionData.TIME) == 0)
                {
                    String interval = DomNodeHelper.getTextNodeValue(childNode);
                    this.setTimeDelayHelper(new TimeDelayHelper(JInteger.valueOf(interval)));
                }
                else
                {
                    { JR.Throw(new JException("Time Interval Action Script Condition Unknown Node")); return; }
                }
            }
        }
        else
        {
            { JR.Throw(new JException("Time Interval Action Script Condition Node Null")); return; }
        }
        this.init();
        }
    

        public this() : base(TimeIntervalActionScriptCondition.NAME)
        {
            this.jfields_TimeIntervalActionScriptCondition();
        
        this.setTimeDelayHelper(new TimeDelayHelper(0));
        this.init();
        }
    

        public void init()
        {
        this.timeIntervalActionScriptConditionJPanel = new TimeIntervalActionScriptConditionJPanel(this);
        }
    

        public override void showDialog()
        {
        this.timeIntervalActionScriptConditionJPanel.getTimeIntervalActionJDialog().setVisible(true);
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(TimeIntervalActionScriptConditionData.TIME, JInteger.toString(this.timeHelper.delay));
        this.logUtil.putF(JR.cat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()");
        return hashMap;
        }
    

        public override Node toXmlNode(Document document)
        {
        Node node = base.toXmlNode(document);
        node.appendChild(ModDomHelper.createNodeWithValueNodes(document, TimeIntervalActionScriptConditionData.NAME, this.toHashMap()));
        return node;
        }
    

        public virtual void log()
        {
        this.logUtil.putF(JR.cat("Time Interval: ", JR.str(this.timeHelper.delay)), this, "log");
        }
    

        public virtual TimeDelayHelper getTimeDelayHelper()
        {
        return this.timeHelper;
        }
    

        public virtual void setTimeDelayHelper(TimeDelayHelper timeHelper)
        {
        this.timeHelper = timeHelper;
        }
    

        public override bool shouldProcess(Object frame)
        {
        TimeDelayHelper timeHelper = this.getTimeDelayHelper();
        if (timeHelper.isTimeTNT())
        {
            timeHelper.setStartTimeTNT();
            return base.shouldProcess(frame);
        }
        return false;
        }
    }
}

