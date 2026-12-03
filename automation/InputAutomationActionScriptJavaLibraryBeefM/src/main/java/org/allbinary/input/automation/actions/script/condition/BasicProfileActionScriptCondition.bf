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

    public class BasicProfileActionScriptCondition : ProfileActionScriptItem, ProfileActionScriptConditionInterface
    {
        public LogUtil logUtil;
        public BasicArrayList profileActionProcessorInterfaceVector;
        public BasicArrayList profileActionConditionInterfaceVector;

        public void jfields_BasicProfileActionScriptCondition()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(String label, Node node) : base(label, node)
        {
            this.jfields_BasicProfileActionScriptCondition();
        
        this.init();
        NodeList nodeList = node.getChildNodes();
        for (int32 index = 0; index < nodeList.getLength(); index++)
        {
            Node actionItemNode = nodeList.item(index);
            if (actionItemNode.getNodeType() == Node.ELEMENT_NODE)
            {
                if (actionItemNode.getNodeName().compareTo(GenericProfileActionScriptConditionData.NAME) == 0)
                {
                    this.addCondition(ProfileActionScriptConditionFactory.getInstance(actionItemNode));
                }
                else if (actionItemNode.getNodeName().compareTo(GenericProfileActionScriptInputData.NAME) == 0)
                {
                    this.addProcessor(ProfileActionScriptInputFactory.getInstance(actionItemNode));
                }
                else if (actionItemNode.getNodeName().compareTo(GenericProfileActionScriptOutputData.NAME) == 0)
                {
                    this.addProcessor(ProfileActionScriptOutputFactory.getInstance(actionItemNode));
                }
            }
        }
        }
    

        public virtual void addProcessorNodes(Node node)
        {
        NodeList nodeList = node.getChildNodes();
        for (int32 index = 0; index < nodeList.getLength(); index++)
        {
            Node processorActionItemNode = nodeList.item(index);
            if (processorActionItemNode.getNodeName().compareTo(GenericProfileActionScriptInputData.NAME) == 0)
            {
                this.addProcessor(ProfileActionScriptInputFactory.getInstance(processorActionItemNode));
            }
            else if (processorActionItemNode.getNodeName().compareTo(GenericProfileActionScriptOutputData.NAME) == 0)
            {
                this.addProcessor(ProfileActionScriptOutputFactory.getInstance(processorActionItemNode));
            }
        }
        }
    

        public this(String label) : base(label)
        {
            this.jfields_BasicProfileActionScriptCondition();
        
        this.init();
        }
    

        public void init()
        {
        this.setProfileActionProcessorInterfaceVector(new BasicArrayListD());
        this.setProfileActionConditionInterfaceVector(new BasicArrayListD());
        this.getJPopupMenu().add(this.getConditionJPopupMenu());
        this.getJPopupMenu().add(this.getInputJPopupMenu());
        this.getJPopupMenu().add(this.getOutputJPopupMenu());
        }
    

        public JMenu getConditionJPopupMenu()
        {
        JMenu jMenu = new JMenu(ProfileActionScriptItem.NEW_CONDITION);
        JMenuItem jMenuItemColorAt = new JMenuItem(ProfileActionScriptItem.NEW_COLOR_AT);
        JMenuItem jMenuItemAlways = new JMenuItem(ProfileActionScriptItem.NEW_ALWAYS);
        JMenuItem jMenuItemTimeInterval = new JMenuItem(ProfileActionScriptItem.NEW_TIME_INTERVAL);
        jMenuItemColorAt.addActionListener(this);
        jMenuItemAlways.addActionListener(this);
        jMenuItemTimeInterval.addActionListener(this);
        jMenu.add(jMenuItemColorAt);
        jMenu.add(jMenuItemAlways);
        jMenu.add(jMenuItemTimeInterval);
        return jMenu;
        }
    

        public JMenu getInputJPopupMenu()
        {
        JMenu jMenu = new JMenu(ProfileActionScriptItem.NEW_INPUT);
        JMenuItem jMenuItemKey = new JMenuItem(ProfileActionScriptItem.NEW_KEY_INPUT);
        JMenuItem jMenuItemMouse = new JMenuItem(ProfileActionScriptItem.NEW_MOUSE_INPUT);
        JMenuItem jMenuItemJoystick = new JMenuItem(ProfileActionScriptItem.NEW_JOYSTICK_INPUT);
        jMenuItemKey.addActionListener(this);
        jMenuItemMouse.addActionListener(this);
        jMenuItemJoystick.addActionListener(this);
        jMenu.add(jMenuItemKey);
        jMenu.add(jMenuItemMouse);
        jMenu.add(jMenuItemJoystick);
        return jMenu;
        }
    

        public JMenu getOutputJPopupMenu()
        {
        JMenu jMenu = new JMenu(ProfileActionScriptItem.NEW_OUTPUT);
        JMenuItem jMenuItemImage = new JMenuItem(ProfileActionScriptItem.NEW_IMAGE_OUTPUT);
        jMenuItemImage.addActionListener(this);
        jMenu.add(jMenuItemImage);
        return jMenu;
        }
    

        public virtual void addProcessor(ProfileActionScriptProcessorInterface profileActionProcessorInterface)
        {
        this.logUtil.putF(this.commonStrings.START, this, "addInput");
        this.getProfileActionProcessorInterfaceVector().add(profileActionProcessorInterface);
        this.add(profileActionProcessorInterface);
        }
    

        public virtual void removeProcessor(ProfileActionScriptProcessorInterface profileActionProcessorInterface)
        {
        this.logUtil.putF(this.commonStrings.START, this, "removeInput");
        this.getProfileActionProcessorInterfaceVector().remove(profileActionProcessorInterface);
        this.remove(profileActionProcessorInterface);
        }
    

        public virtual void removeCondition(ProfileActionScriptNodeInterface profileActionScriptNodeInterface)
        {
        this.logUtil.putF(this.commonStrings.START, this, "removeCondition");
        this.getProfileActionConditionInterfaceVector().remove(profileActionScriptNodeInterface);
        this.remove(profileActionScriptNodeInterface);
        }
    

        public virtual void addCondition(ProfileActionScriptNodeInterface profileActionScriptNodeInterface)
        {
        this.logUtil.putF(this.commonStrings.START, this, "addCondition");
        this.getProfileActionConditionInterfaceVector().add(profileActionScriptNodeInterface);
        this.add(profileActionScriptNodeInterface);
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = document.createElement(GenericProfileActionScriptConditionData.NAME);
        BasicArrayList profileActionConditionInterfaceVector = this.getProfileActionConditionInterfaceVector();
        int32 size = profileActionConditionInterfaceVector.size();
        for (int32 index = 0; index < size; index++)
        {
            ProfileActionScriptConditionInterface profileActionConditionInterface = ((ProfileActionScriptConditionInterface)(Object)(profileActionConditionInterfaceVector.get(index)));
            node.appendChild(profileActionConditionInterface.toXmlNode(document));
        }
        BasicArrayList profileActionProcessorInterfaceVector = this.getProfileActionProcessorInterfaceVector();
        int32 size2 = profileActionProcessorInterfaceVector.size();
        for (int32 index = 0; index < size2; index++)
        {
            ProfileActionScriptProcessorInterface profileActionProcessorInterface = ((ProfileActionScriptProcessorInterface)(Object)(profileActionProcessorInterfaceVector.get(index)));
            node.appendChild(profileActionProcessorInterface.toXmlNode(document));
        }
        return node;
        }
    

        public virtual BasicArrayList getProfileActionConditionInterfaceVector()
        {
        return this.profileActionConditionInterfaceVector;
        }
    

        public virtual void setProfileActionConditionInterfaceVector(BasicArrayList profileActionConditionInterfaceVector)
        {
        this.profileActionConditionInterfaceVector = profileActionConditionInterfaceVector;
        }
    

        public override void actionPerformed(ActionEvent actionEvent)
        {
        {
            base.actionPerformed(actionEvent);
            if (actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.DELETE) == 0)
            {
                if ((this.getParent() is ProfileActionScriptNodeInterface))
                {
                    ProfileActionScriptNodeInterface profileActionScriptNodeInterface = ((ProfileActionScriptNodeInterface)(Object)(this.getParent()));
                    profileActionScriptNodeInterface.removeCondition(this);
                    JTreeInterfaceFactory.getInstance().getJTreeInterface().updateJTree();
                }
            }
            else if (actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.NEW_COLOR_AT) == 0)
            {
                this.addCondition(new ColorAtActionScriptCondition());
                this.updateTree();
            }
            else if (actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.NEW_ALWAYS) == 0)
            {
                this.addCondition(new AlwaysActionScriptCondition());
                this.updateTree();
            }
            else if (actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.NEW_TIME_INTERVAL) == 0)
            {
                this.addCondition(new TimeIntervalActionScriptCondition());
                this.updateTree();
            }
            else if (actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.NEW_KEY_INPUT) == 0)
            {
                this.addProcessor(new KeyboardActionScriptInput());
                this.updateTree();
            }
            else if (actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.NEW_MOUSE_INPUT) == 0)
            {
                this.addProcessor(new MouseActionScriptInput());
                this.updateTree();
            }
            else if (actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.NEW_IMAGE_OUTPUT) == 0)
            {
                this.addProcessor(new ImageActionScriptOutput());
                this.updateTree();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Error", this, "actionPerformed", e);
        }
        }
    

        public virtual BasicArrayList getProfileActionProcessorInterfaceVector()
        {
        return this.profileActionProcessorInterfaceVector;
        }
    

        public virtual void setProfileActionProcessorInterfaceVector(BasicArrayList profileActionProcessorInterfaceVector)
        {
        this.profileActionProcessorInterfaceVector = profileActionProcessorInterfaceVector;
        }
    

        public void updateTree()
        {
        JTreeInterfaceFactory.getInstance().getJTreeInterface().updateJTree();
        TreePath treePath = new TreePath(this);
        JTreeInterfaceFactory.getInstance().getJTreeInterface().getActionScriptJTree().expandPath(treePath);
        }
    

        public virtual bool shouldProcess(Object frame)
        {
        BasicArrayList profileActionConditionInterfaceVector = this.getProfileActionConditionInterfaceVector();
        int32 size = profileActionConditionInterfaceVector.size();
        for (int32 index = 0; index < size; index++)
        {
            ProfileActionScriptConditionInterface profileActionScriptConditionInterface = ((ProfileActionScriptConditionInterface)(Object)(profileActionConditionInterfaceVector.get(index)));
            if (!(profileActionScriptConditionInterface.shouldProcess(frame)))
            {
                return false;
            }
        }
        return true;
        }
    

        public override void process(Object frame)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_("Start - Processing ").appendint(this.getProfileActionProcessorInterfaceVector().size()).append_(" inputs")), this, this.commonStrings.PROCESS);
        BasicArrayList profileActionProcessorInterfaceVector = this.getProfileActionProcessorInterfaceVector();
        int32 size = profileActionProcessorInterfaceVector.size();
        for (int32 index = 0; index < size; index++)
        {
            ProfileActionScriptProcessorInterface profileActionScriptProcessorInterface = ((ProfileActionScriptProcessorInterface)(Object)(profileActionProcessorInterfaceVector.get(index)));
            profileActionScriptProcessorInterface.process(frame);
        }
        }
    }
}

