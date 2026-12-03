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

    public class LinesGraphicItem : GraphicItemInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public GameInputStrings gameInputStrings;
        public DefaultMutableTreeNode treeNode;
        public BasicArrayList pointTreeNodeVector;
        public GPoint currentMousePoint;
        public GPoint fulcrumPoint;
        public bool active;
        public double theta;
        public Color color;
        public Points points;
        public const String RECT = "rect";
        public const String ARC = "arc";
        public const String STRING = "string";
        public const String CHAR = "char";
        public const String IMAGE = "image";
        public static int32 item;
        public const String NAME = "Line Tool";

        static this()
        {
            LinesGraphicItem.item = 0;
        }

        public void jfields_LinesGraphicItem()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.gameInputStrings = GameInputStrings.getInstance();
            this.active = false;
            this.theta = 0;
            this.color = new Color(BasicColorFactory.getInstance().WHITE.intValue());
        }
    

        public this()
        {
            this.jfields_LinesGraphicItem();
        this.points = new Points();
        {
            this.init();
            this.active = true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        }
    

        public this(Node linesNode)
        {
            this.jfields_LinesGraphicItem();
        this.points = new Points();
        this.init();
        this.active = false;
        BasicArrayList lineNodes = DomHelper.getInstance().getWithoutTextNodes(linesNode.getChildNodes());
        int32 numberOfLines = lineNodes.size();
        for (int32 index = 0; index < numberOfLines; index++)
        {
            Node lineNode = ((Node)(Object)(lineNodes.get(index)));
            BasicArrayList pointNodes = DomHelper.getInstance().getWithoutTextNodes(lineNode.getChildNodes());
            Node pointOneNode = DomHelper.getInstance().searchNodeList(PointsDomUtil.getInstance().POINTONE, pointNodes);
            this.addPoint(pointOneNode.getChildNodes());
            if (index == (numberOfLines - 1))
            {
                Node pointTwoNode = DomHelper.getInstance().searchNodeList(PointsDomUtil.getInstance().POINTTWO, pointNodes);
                this.addPoint(pointTwoNode.getChildNodes());
            }
        }
        if (numberOfLines == 0)
        {
            { JR.Throw(new JException("Lines node does not contain a line")); return; }
        }
        }
    

        public virtual void init()
        {
        this.treeNode = new DefaultMutableTreeNode(JR.cat(JR.str(PointsDomUtil.getInstance().LINES), JR.str(LinesGraphicItem.item)));
        LinesGraphicItem.item++;
        this.points.init();
        this.pointTreeNodeVector = new BasicArrayListD();
        this.fulcrumPoint = PointFactory.getInstance().createXY(0, 0);
        }
    

        public virtual void translate(int32 x, int32 y)
        {
        StatusFactory.getInstance().setStatus(JR.cat("Translating: ", JR.str(this.points.getPoints())));
        BasicGraphicsPipeline basicGraphicsPipeline = new BasicGraphicsPipeline(this.points.getPoints());
        basicGraphicsPipeline.translate(x, y);
        this.points = new Points();
        this.points.addPoints(basicGraphicsPipeline.getMatrix());
        }
    

        public virtual void setRotate(double theta)
        {
            var theta = theta;
        while (theta > (2 * JMath.PI))
        {
            theta -= (2 * JMath.PI);
        }
        while (theta < 0)
        {
            theta += (2 * JMath.PI);
        }
        this.theta = theta;
        }
    

        public virtual void addRotate(double theta)
        {
        this.setRotate(this.theta + theta);
        }
    

        public virtual void setAngle(double angle)
        {
        this.setRotate(JMath.toRadians(angle));
        }
    

        public virtual void addAngle(double angle)
        {
        this.setRotate(this.theta + JMath.toRadians(angle));
        }
    

        public virtual MutableTreeNode getTreeNode()
        {
        return ((MutableTreeNode)(Object)(this.treeNode));
        }
    

        public virtual String getName()
        {
        return LinesGraphicItem.NAME;
        }
    

        public static String getStaticName()
        {
        return LinesGraphicItem.NAME;
        }
    

        public void addPoint(NodeList pointNodes)
        {
        BasicArrayList list = DomHelper.getInstance().getWithoutTextNodes(pointNodes);
        Node xNode = DomHelper.getInstance().searchNodeList(PositionStrings.getInstance().X, list);
        Node xTextNode = xNode.getFirstChild();
        Object xInteger = JR.boxInteger(xTextNode.getNodeValue());
        Node yNode = DomHelper.getInstance().searchNodeList(PositionStrings.getInstance().Y, list);
        Node yTextNode = yNode.getFirstChild();
        Object yInteger = JR.boxInteger(yTextNode.getNodeValue());
        GPoint point = PointFactory.getInstance().createXY(JR.intValue(xInteger), JR.intValue(yInteger));
        this.addPoint(point);
        }
    

        public virtual void addPoint(GPoint point)
        {
        this.points.getPoints().add(point);
        this.logUtil.putF(JR.toString(point), this, "addPoint");
        this.pointTreeNodeVector.add(new DefaultMutableTreeNode(JR.toString(point)));
        this.treeNode.add(((DefaultMutableTreeNode)(Object)(this.pointTreeNodeVector.get(this.pointTreeNodeVector.size() - 1))));
        }
    

        public virtual GPoint removePoint()
        {
        GPoint point = null;
        if (this.points.getSize() > 0)
        {
            int32 lastPoint = this.points.getSize() - 1;
            point = ((GPoint)(Object)(this.points.getPoints().removeAt(lastPoint)));
            int32 index = this.pointTreeNodeVector.size() - 1;
            if (index > 0)
            {
                this.treeNode.remove(((DefaultMutableTreeNode)(Object)(this.pointTreeNodeVector.get(index))));
                this.pointTreeNodeVector.remove(index);
            }
        }
        return point;
        }
    

        public virtual bool isActive()
        {
        return this.active;
        }
    

        public virtual void deactivate()
        {
        this.active = false;
        }
    

        public virtual void activate()
        {
        this.active = true;
        }
    

        public virtual void duplicatePoints(BasicArrayList list)
        {
        int32 size = list.size();
        for (int32 index = 0; index < size; index++)
        {
            GPoint point = ((GPoint)(Object)(list.get(index)));
            if (point != null)
            {
                this.points.getPoints().add(PointFactory.getInstance().createXY(point.getX(), point.getY()));
                this.pointTreeNodeVector.add(new DefaultMutableTreeNode(JR.toString(point)));
                this.treeNode.add(((DefaultMutableTreeNode)(Object)(this.pointTreeNodeVector.get(this.pointTreeNodeVector.size() - 1))));
            }
        }
        }
    

        public virtual GraphicItemInterface duplicate()
        {
        LinesGraphicItem linesGraphicItem = new LinesGraphicItem();
        linesGraphicItem.duplicatePoints(this.points.getPoints());
        linesGraphicItem.deactivate();
        return linesGraphicItem;
        }
    

        public virtual double getAngle()
        {
        return JMath.toDegrees(this.theta);
        }
    

        public virtual void setFulcrumPoint(GPoint point)
        {
        this.fulcrumPoint = point;
        }
    

        public virtual void paint(Graphics g, Object canvasAngle, IntegerDimension dimension, int32 x, int32 y)
        {
        {
            Graphics2D graphics = ((Graphics2D)(Object)(g));
            graphics.setColor(this.getColor());
            graphics.setStroke(new BasicStroke(x));
            if (this.isActive() && (this.currentMousePoint != null))
            {
                this.points.getPoints().add(this.currentMousePoint);
            }
            BasicArrayList tempPointVector = PointsUtil.getInstance().doTransforms(this.points.getPoints(), canvasAngle, PointFactory.getInstance().createXY(dimension.getWidth(), dimension.getHeight()));
            if (this.isActive() && (this.currentMousePoint != null))
            {
                this.currentMousePoint = ((GPoint)(Object)(this.points.getPoints().removeAt(this.points.getSize() - 1)));
            }
            int32 size = tempPointVector.size();
            GPoint firstPoint = null;
            if (size > 0)
            {
                firstPoint = ((GPoint)(Object)(tempPointVector.get(0)));
            }
            for (int32 index = 1; index < size; index++)
            {
                GPoint secondPoint = ((GPoint)(Object)(tempPointVector.get(index)));
                graphics.drawLine((firstPoint.getX() * x) - (x / 4), (firstPoint.getY() * y) - (y / 4), (secondPoint.getX() * x) - (x / 4), (secondPoint.getY() * y) - (y / 4));
                firstPoint = secondPoint;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e);
        }
        }
    

        public virtual Node toDom(CanvasDom canvasDom)
        {
        return PointsDomUtil.getInstance().toDom(canvasDom, this.points.getPoints());
        }
    

        public virtual bool isValid()
        {
        return this.points.isValid();
        }
    

        public virtual Points getPointsInterface()
        {
        return this.points;
        }
    

        public virtual void setPointsInterface(Points points)
        {
        this.points = points;
        }
    

        public virtual Color getColor()
        {
        return this.color;
        }
    

        public virtual void setColor(Color color)
        {
        this.color = color;
        }
    

        public virtual void mouseClicked(MouseEvent mouseEvent, int32 x, int32 y)
        {
        {
            GPoint mousePoint = PointFactory.getInstance().createXY(mouseEvent.getPoint().x, mouseEvent.getPoint().y);
            if ((mouseEvent.getModifiers() & mouseEvent.BUTTON1_MASK) == mouseEvent.BUTTON1_MASK)
            {
                GPoint point = PointFactory.getInstance().createXY(mousePoint.getX() / x, mousePoint.getY() / y);
                StatusFactory.getInstance().setStatus(JR.cat("Line Point Added: ", JR.str(JR.toString(point))));
                this.addPoint(point);
            }
            else if ((mouseEvent.getModifiers() & mouseEvent.BUTTON3_MASK) == mouseEvent.BUTTON3_MASK)
            {
                StatusFactory.getInstance().setStatus("Line Point Removed");
                this.removePoint();
            }
            this.currentMousePoint = mousePoint;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e);
        }
        }
    

        public virtual void mouseEntered(MouseEvent mouseEvent)
        {
        }
    

        public virtual void mouseExited(MouseEvent mouseEvent)
        {
        }
    

        public virtual void mousePressed(MouseEvent mouseEvent, int32 xPixelsPerCell, int32 yPixelsPerCell)
        {
        }
    

        public virtual void mouseReleased(MouseEvent mouseEvent, int32 xPixelsPerCell, int32 yPixelsPerCell)
        {
        }
    

        public virtual void mouseDragged(MouseEvent mouseEvent, int32 xPixelsPerCell, int32 yPixelsPerCell)
        {
        }
    

        public virtual void mouseMoved(MouseEvent mouseEvent, int32 x, int32 y)
        {
        {
            GPoint mousePoint = PointFactory.getInstance().createXY(mouseEvent.getPoint().x, mouseEvent.getPoint().y);
            GPoint point = PointFactory.getInstance().createXY(mousePoint.getX() / x, mousePoint.getY() / y);
            this.currentMousePoint = point;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e);
        }
        }
    

        public virtual void keyPressed(KeyEvent keyEvent)
        {
        {
            int32 keyCode = keyEvent.getKeyCode();
            if (keyCode == keyEvent.VK_ESCAPE)
            {
                StatusFactory.getInstance().setStatus("Deactivated");
                this.deactivate();
            }
            else if (keyCode == keyEvent.VK_UP)
            {
                this.translate(0, -1);
            }
            else if (keyCode == keyEvent.VK_DOWN)
            {
                this.translate(0, 1);
            }
            else if (keyCode == keyEvent.VK_LEFT)
            {
                this.translate(-1, 0);
            }
            else if (keyCode == keyEvent.VK_RIGHT)
            {
                this.translate(1, 0);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.KEY_PRESSED, e);
        }
        }
    

        public virtual void keyReleased(KeyEvent keyEvent)
        {
        }
    

        public virtual void keyTyped(KeyEvent keyEvent)
        {
        }
    }
}

