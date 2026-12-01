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

    public class MouseActionScriptInput : BasicProfileActionScriptInput, MouseActionScriptInputInterface
    {
        public LogUtil logUtil;
        public Point point;
        public int32 buttons;
        public MouseActionScriptInputJPanel mouseActionScriptInputJPanel;
        public const String NAME = "Mouse";

        public void jfields_MouseActionScriptInput()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(Node node) : base(MouseActionScriptInput.NAME, node)
        {
            this.jfields_MouseActionScriptInput();
        
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.point = new Point();
        Node actionNode = DomSearchHelper.getNode(MouseActionScriptInputData.NAME, node.getChildNodes());
        if (actionNode != null)
        {
            NodeList nodeList = actionNode.getChildNodes();
            for (int32 index = 0; index < nodeList.getLength(); index++)
            {
                Node childNode = nodeList.item(index);
                if (childNode.getNodeName().compareTo(MouseActionScriptInputData.BUTTONS) == 0)
                {
                    String buttons = DomNodeHelper.getTextNodeValue(childNode);
                    this.setButtonClicks(JInteger.valueOf(buttons).intValue());
                }
                else if (childNode.getNodeName().compareTo(MouseActionScriptInputData.MOVE) == 0)
                {
                    Node mouseXNode = DomSearchHelper.getNode(MouseActionScriptInputData.MOVE_X, childNode.getChildNodes());
                    String mouseXString = DomNodeHelper.getTextNodeValue(mouseXNode);
                    Object mouseXInteger = JInteger.valueOf(mouseXString);
                    Node mouseYNode = DomSearchHelper.getNode(MouseActionScriptInputData.MOVE_Y, childNode.getChildNodes());
                    String mouseYString = DomNodeHelper.getTextNodeValue(mouseYNode);
                    Object mouseYInteger = JInteger.valueOf(mouseYString);
                    Point newPoint = new Point(JR.intValue(mouseXInteger), JR.intValue(mouseYInteger));
                    this.setPoint(newPoint);
                }
                else
                {
                    { JR.Throw(new JException("Action Script Input Unknown Node")); return; }
                }
            }
        }
        else
        {
            { JR.Throw(new JException("Action Script Input Node Null")); return; }
        }
        this.setAllowsChildren(false);
        this.mouseActionScriptInputJPanel = new MouseActionScriptInputJPanel(this);
        }
    

        public this() : base(MouseActionScriptInput.NAME)
        {
            this.jfields_MouseActionScriptInput();
        
        this.point = new Point();
        this.setAllowsChildren(false);
        this.mouseActionScriptInputJPanel = new MouseActionScriptInputJPanel(this);
        }
    

        public virtual void setPoint(Point point)
        {
        this.point = point;
        }
    

        public virtual Point getPoint()
        {
        return this.point;
        }
    

        public virtual int32 getButtonClicks()
        {
        return this.buttons;
        }
    

        public virtual void setButtonClicks(int32 buttons)
        {
        this.buttons = buttons;
        }
    

        public override void showDialog()
        {
        this.mouseActionScriptInputJPanel.getMouseActionJDialog().setVisible(true);
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(MouseActionScriptInputData.BUTTONS, JInteger.toString(this.getButtonClicks()));
        this.logUtil.putF(JR.cat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()");
        return hashMap;
        }
    

        public override Node toXmlNode(Document document)
        {
        Node node = base.toXmlNode(document);
        Node mouseNode = ModDomHelper.createNodeWithValueNodes(document, MouseActionScriptInputData.NAME, this.toHashMap());
        node.appendChild(mouseNode);
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(MouseActionScriptInputData.MOVE_X, JInteger.toString(this.getPoint().x));
        hashMap.put(MouseActionScriptInputData.MOVE_Y, JInteger.toString(this.getPoint().y));
        mouseNode.appendChild(ModDomHelper.createNodeWithValueNodes(document, MouseActionScriptInputData.MOVE, hashMap));
        return node;
        }
    

        public override void process(Object frame)
        {
        MouseInputAutomationProcessor.process(this);
        }
    

        public virtual void log()
        {
        StringMaker buttonStringBuffer = new StringMaker();
        buttonStringBuffer.append_("1: ");
        BooleanFactory booleanFactory = BooleanFactory.getInstance();
        if ((this.getButtonClicks() & InputEvent.BUTTON1_MASK) != 0)
        {
            buttonStringBuffer.append_(booleanFactory.TRUE_STRING);
        }
        else
        {
            buttonStringBuffer.append_(booleanFactory.FALSE_STRING);
        }
        buttonStringBuffer.append_(" 2: ");
        if ((this.getButtonClicks() & InputEvent.BUTTON2_MASK) != 0)
        {
            buttonStringBuffer.append_(booleanFactory.TRUE_STRING);
        }
        else
        {
            buttonStringBuffer.append_(booleanFactory.FALSE_STRING);
        }
        buttonStringBuffer.append_(" 3: ");
        if ((this.getButtonClicks() & InputEvent.BUTTON3_MASK) != 0)
        {
            buttonStringBuffer.append_(booleanFactory.TRUE_STRING);
        }
        else
        {
            buttonStringBuffer.append_(booleanFactory.FALSE_STRING);
        }
        this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat("Input Type: ", JR.str(this.getInputRobotInterface().getName())), " Point: "), JR.str(this.getPoint())), " Buttons Clicked: "), JR.str(JR.toString(buttonStringBuffer))), this, "log");
        }
    }
}

