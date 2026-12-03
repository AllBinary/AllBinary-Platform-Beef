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

    public class ColorAtActionScriptCondition : BasicProfileActionScriptCondition, ColorAtActionScriptConditionInterface
    {
        public LogUtil logUtil;
        public ColorAtActionScriptConditionJPanel colorAtActionScriptConditionJPanel;
        public Point point;
        public ColorRangeInterface colorRangeInterface;
        public const String NAME = "If Color At";

        public void jfields_ColorAtActionScriptCondition()
        {
            this.logUtil = LogUtil.getInstance();
            this.colorRangeInterface = ((ColorRangeInterface)(Object)(new ColorRange()));
        }
    

        public this(Node node) : base(ColorAtActionScriptCondition.NAME, node)
        {
            this.jfields_ColorAtActionScriptCondition();
        
        this.point = new Point(0, 0);
        Node actionNode = DomSearchHelper.getNode(ColorAtActionScriptConditionData.NAME, node.getChildNodes());
        if (actionNode != null)
        {
            NodeList nodeList = actionNode.getChildNodes();
            for (int32 index = 0; index < nodeList.getLength(); index++)
            {
                Node childNode = nodeList.item(index);
                if (childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.LOCATION_X) == 0)
                {
                    String locationX = DomNodeHelper.getTextNodeValue(childNode);
                    this.point.x = JInteger.valueOf(locationX);
                }
                else if (childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.LOCATION_Y) == 0)
                {
                    String locationY = DomNodeHelper.getTextNodeValue(childNode);
                    this.point.y = JInteger.valueOf(locationY);
                }
                else if (childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.MIN_RED) == 0)
                {
                    String string_ = DomNodeHelper.getTextNodeValue(childNode);
                    this.getColorRangeInterface().setMinRed(JInteger.valueOf(string_));
                }
                else if (childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.MAX_RED) == 0)
                {
                    String string_ = DomNodeHelper.getTextNodeValue(childNode);
                    this.getColorRangeInterface().setMaxRed(JInteger.valueOf(string_));
                }
                else if (childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.MIN_GREEN) == 0)
                {
                    String string_ = DomNodeHelper.getTextNodeValue(childNode);
                    this.getColorRangeInterface().setMinGreen(JInteger.valueOf(string_));
                }
                else if (childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.MAX_GREEN) == 0)
                {
                    String string_ = DomNodeHelper.getTextNodeValue(childNode);
                    this.getColorRangeInterface().setMaxGreen(JInteger.valueOf(string_));
                }
                else if (childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.MIN_BLUE) == 0)
                {
                    String string_ = DomNodeHelper.getTextNodeValue(childNode);
                    this.getColorRangeInterface().setMinBlue(JInteger.valueOf(string_));
                }
                else if (childNode.getNodeName().compareTo(ColorAtActionScriptConditionData.MAX_BLUE) == 0)
                {
                    String string_ = DomNodeHelper.getTextNodeValue(childNode);
                    this.getColorRangeInterface().setMaxBlue(JInteger.valueOf(string_));
                }
            }
        }
        else
        {
            { JR.Throw(new JException("Color At Action Script Condition Node Null")); return; }
        }
        this.init();
        }
    

        public this() : base(ColorAtActionScriptCondition.NAME)
        {
            this.jfields_ColorAtActionScriptCondition();
        
        this.point = new Point(0, 0);
        this.init();
        }
    

        public void init()
        {
        this.colorAtActionScriptConditionJPanel = new ColorAtActionScriptConditionJPanel(this);
        }
    

        public virtual Point getPoint()
        {
        return this.point;
        }
    

        public virtual void setPoint(Point point)
        {
        this.point = point;
        }
    

        public override void showDialog()
        {
        this.colorAtActionScriptConditionJPanel.getColorAtActionJDialog().setVisible(true);
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(ColorAtActionScriptConditionData.LOCATION_X, JInteger.toString(this.getPoint().x));
        hashMap.put(ColorAtActionScriptConditionData.LOCATION_Y, JInteger.toString(this.getPoint().y));
        hashMap.put(ColorAtActionScriptConditionData.MIN_RED, JInteger.toString(this.getColorRangeInterface().getMinRed()));
        hashMap.put(ColorAtActionScriptConditionData.MAX_RED, JInteger.toString(this.getColorRangeInterface().getMaxRed()));
        hashMap.put(ColorAtActionScriptConditionData.MIN_GREEN, JInteger.toString(this.getColorRangeInterface().getMinGreen()));
        hashMap.put(ColorAtActionScriptConditionData.MAX_GREEN, JInteger.toString(this.getColorRangeInterface().getMaxGreen()));
        hashMap.put(ColorAtActionScriptConditionData.MIN_BLUE, JInteger.toString(this.getColorRangeInterface().getMinBlue()));
        hashMap.put(ColorAtActionScriptConditionData.MAX_BLUE, JInteger.toString(this.getColorRangeInterface().getMaxBlue()));
        this.logUtil.putF(JR.cat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()");
        return hashMap;
        }
    

        public override Node toXmlNode(Document document)
        {
        Node node = base.toXmlNode(document);
        node.appendChild(ModDomHelper.createNodeWithValueNodes(document, ColorAtActionScriptConditionData.NAME, this.toHashMap()));
        return node;
        }
    

        public override bool shouldProcess(int64 frame)
        {
        BufferedImageFrameCacheable capturedBufferedImageCacheable = ((BufferedImageFrameCacheable)(Object)((((AutomaticCacheInterface)(Object)(CapturedBufferedImagesCacheSingleton.getInstance()))).get(JLong.valueOf(frame))));
        BufferedImage bufferedImage = capturedBufferedImageCacheable.getBufferedImage();
        AutomaticCacheInterface automaticCacheInterface = ColorCacheFactory.getInstance();
        Object colorInteger = JInteger.valueOf(bufferedImage.getRGB(this.getPoint().x, this.getPoint().y));
        ColorCacheable colorCacheable = ((ColorCacheable)(Object)(automaticCacheInterface.get(colorInteger)));
        Color color = colorCacheable.getColor();
        if (this.colorRangeInterface.isInRange(color))
        {
            return base.shouldProcess(frame);
        }
        return false;
        }
    

        public virtual void log()
        {
        String message = JR.toString(new StringMaker().append_("getPoint(): ").append_(JR.toString(this.getPoint())).append_(CommonSeps.getInstance().NEW_LINE).append_(JR.toString(this.getColorRangeInterface())));
        this.logUtil.putF(message, this, "log");
        }
    

        public virtual ColorRangeInterface getColorRangeInterface()
        {
        return this.colorRangeInterface;
        }
    

        public virtual void setColorRangeInterface(ColorRangeInterface colorRangeInterface)
        {
        this.colorRangeInterface = colorRangeInterface;
        }
    }
}

