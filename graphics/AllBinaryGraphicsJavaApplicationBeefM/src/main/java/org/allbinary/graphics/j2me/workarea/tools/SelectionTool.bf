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

    public class SelectionTool : GraphicItemInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public CanvasJPanel canvasJPanel;
        public bool active;
        public bool controlIdDown;
        public Color rectColor;
        public GPoint startPoint;
        public GPoint endPoint;
        public const String NAME = "Selection Tool";

        public void jfields_SelectionTool()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.active = true;
            this.rectColor = new Color(BasicColorFactory.getInstance().RED.intValue());
            this.startPoint = PointFactory.getInstance().ZERO_ZERO;
            this.endPoint = this.startPoint;
        }
    

        public this(CanvasJPanel canvasJPanel)
        {
            this.jfields_SelectionTool();
        this.canvasJPanel = canvasJPanel;
        }
    

        public virtual void setColor(Color color)
        {
        }
    

        public virtual MutableTreeNode getTreeNode()
        {
        return null;
        }
    

        public virtual Points getPointsInterface()
        {
        return null;
        }
    

        public virtual void setPointsInterface(Points points)
        {
        }
    

        public virtual bool isValid()
        {
        return true;
        }
    

        public virtual bool isActive()
        {
        return this.active;
        }
    

        public virtual void deactivate()
        {
        }
    

        public virtual void activate()
        {
        }
    

        public virtual void setFulcrumPoint(GPoint point)
        {
        }
    

        public virtual void translate(int32 x, int32 y)
        {
        }
    

        public virtual void setRotate(double theta)
        {
        }
    

        public virtual void addRotate(double theta)
        {
        }
    

        public virtual void setAngle(double angle)
        {
        }
    

        public virtual void addAngle(double angle)
        {
        }
    

        public virtual double getAngle()
        {
        return 0;
        }
    

        public void makeSelection()
        {
        int32 xRect = this.getXRect();
        int32 xRect2 = JMath.abs(this.endPoint.getX() - this.startPoint.getX()) + xRect;
        int32 yRect = this.getYRect();
        int32 yRect2 = JMath.abs(this.endPoint.getY() - this.startPoint.getY()) + yRect;
        HashMap hashMap = this.canvasJPanel.getGraphicItemHashMap();
        Object[] graphicItemArray = hashMap.keySet().toArray();
        int32 size = ((int32)graphicItemArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            GraphicItemInterface item = ((GraphicItemInterface)(Object)(hashMap.get(graphicItemArray[index])));
            if (JR.sameString(item.getName(), LinesGraphicItem.getStaticName()))
            {
                if (RectangleCollisionPointUtil.allPointsInsideCell(xRect, yRect, xRect2, yRect2, item.getPointsInterface().getPoints(), this.canvasJPanel.getXPixelsPerWorkAreaPixel(), this.canvasJPanel.getYPixelsPerWorkAreaPixel()))
                {
                    item.setColor(Color.YELLOW);
                    item.activate();
                }
                else if (!(this.controlIdDown))
                {
                    item.setColor(Color.WHITE);
                    item.deactivate();
                }
            }
        }
        }
    

        public virtual int32 getXRect()
        {
        int32 xDiff = this.endPoint.getX() - this.startPoint.getX();
        int32 xRect = this.startPoint.getX();
        if (xDiff < 0)
        {
            xRect = this.endPoint.getX();
        }
        return xRect;
        }
    

        public virtual int32 getYRect()
        {
        int32 yDiff = this.endPoint.getY() - this.startPoint.getY();
        int32 yRect = this.startPoint.getY();
        if (yDiff < 0)
        {
            yRect = this.endPoint.getY();
        }
        return yRect;
        }
    

        public virtual void paint(Graphics g, Object canvasAngle, IntegerDimension dimension, int32 x, int32 y)
        {
        g.setColor(this.rectColor);
        int32 xRect = this.getXRect();
        int32 width = JMath.abs(this.endPoint.getX() - this.startPoint.getX());
        int32 yRect = this.getYRect();
        int32 height = JMath.abs(this.endPoint.getY() - this.startPoint.getY());
        g.drawRect(xRect, yRect, width, height);
        }
    

        public virtual Node toDom(CanvasDom canvasDom)
        {
        return null;
        }
    

        public virtual GPoint removePoint()
        {
        return null;
        }
    

        public virtual void addPoint(GPoint point)
        {
        }
    

        public virtual String getName()
        {
        return SelectionTool.NAME;
        }
    

        public static String getStaticName()
        {
        return SelectionTool.NAME;
        }
    

        public virtual void mouseClicked(MouseEvent mouseEvent, int32 xPixelsPerCell, int32 yPixelsPerCell)
        {
        }
    

        public virtual void mouseMoved(MouseEvent mouseEvent, int32 xPixelsPerCell, int32 yPixelsPerCell)
        {
        }
    

        public virtual void mouseEntered(MouseEvent mouseEvent)
        {
        }
    

        public virtual void mouseExited(MouseEvent mouseEvent)
        {
        }
    

        public virtual void mousePressed(MouseEvent mouseEvent, int32 xPixelsPerCell, int32 yPixelsPerCell)
        {
        this.logUtil.putF(this.commonStrings.START, this, MouseStrings.getInstance().MOUSE_PRESSED);
        this.startPoint = PointFactory.getInstance().createXY(mouseEvent.getX(), mouseEvent.getY());
        this.endPoint = this.startPoint;
        }
    

        public virtual void mouseReleased(MouseEvent mouseEvent, int32 xPixelsPerCell, int32 yPixelsPerCell)
        {
        this.logUtil.putF(this.commonStrings.START, this, MouseStrings.getInstance().MOUSE_RELEASED);
        this.endPoint = PointFactory.getInstance().createXY(mouseEvent.getX(), mouseEvent.getY());
        this.active = false;
        this.makeSelection();
        }
    

        public virtual void mouseDragged(MouseEvent mouseEvent, int32 xPixelsPerCell, int32 yPixelsPerCell)
        {
        this.endPoint = PointFactory.getInstance().createXY(mouseEvent.getX(), mouseEvent.getY());
        }
    

        public virtual void keyPressed(KeyEvent keyEvent)
        {
        if (keyEvent.getKeyCode() == keyEvent.VK_CONTROL)
        {
            this.controlIdDown = true;
        }
        }
    

        public virtual void keyReleased(KeyEvent keyEvent)
        {
        if (keyEvent.getKeyCode() == keyEvent.VK_CONTROL)
        {
            this.controlIdDown = false;
        }
        }
    

        public virtual void keyTyped(KeyEvent keyEvent)
        {
        }
    

        public virtual GraphicItemInterface duplicate()
        {
        return null;
        }
    }
}

