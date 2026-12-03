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

    public class CanvasDom
    {
        public GraphicsStrings graphicsStrings;
        public HashMap graphicItemHashMap;
        public double angle;
        public IntegerDimension dimension;
        public Grid grid;
        public const String FRAME = "frame";
        public const String ROTATE = "rotate";
        public const String SIZE = "size";
        public const String X = "X";
        public const String Y = "Y";
        public const String ZOOM = "zoom";
        public const String GRID = "grid";
        public const String ENABLED = "enabled";
        public const String POSSIBLE = "possible";
        public const String GRAPHICITEMS = "graphicItems";
        public const String REAL_SIZE = "realSize";

        public void jfields_CanvasDom()
        {
            this.graphicsStrings = GraphicsStrings.getInstance();
        }
    

        public this(Node canvasNode)
        {
            this.jfields_CanvasDom();
        this.grid = new Grid();
        this.grid.grid = PointFactory.getInstance().createXY(0, 0);
        this.dimension = new IntegerDimension(0, 0);
        String name = canvasNode.getNodeName();
        if (JString.compareTo(name, CanvasDom.FRAME) == 0)
        {
            this.graphicItemHashMap = StdUtil.getInstance().createHashMap();
            Node angleNode = DomHelper.getInstance().searchNodeList(CanvasDom.ROTATE, canvasNode.getChildNodes());
            Node angleTextNode = angleNode.getFirstChild();
            double angle = JR.doubleValue(JR.boxDouble(angleTextNode.getNodeValue()));
            this.setAngle(angle);
            Node sizeNode = DomHelper.getInstance().searchNodeList(CanvasDom.SIZE, canvasNode.getChildNodes());
            Node xNode = DomHelper.getInstance().searchNodeList(CanvasDom.X, sizeNode.getChildNodes());
            Node xTextNode = xNode.getFirstChild();
            int32 x = JR.intValue(JR.boxInteger(xTextNode.getNodeValue()));
            Node yNode = DomHelper.getInstance().searchNodeList(CanvasDom.Y, sizeNode.getChildNodes());
            Node yTextNode = yNode.getFirstChild();
            int32 y = JR.intValue(JR.boxInteger(yTextNode.getNodeValue()));
            this.setWorkArea(x, y);
            Node zoomNode = DomHelper.getInstance().searchNodeList(CanvasDom.ZOOM, canvasNode.getChildNodes());
            Node zoomTextNode = zoomNode.getFirstChild();
            this.grid.setZoom(JR.intValue(JR.boxInteger(zoomTextNode.getNodeValue())));
            Node gridNode = DomHelper.getInstance().searchNodeList(CanvasDom.GRID, canvasNode.getChildNodes());
            Node gridSizeNode = DomHelper.getInstance().searchNodeList(CanvasDom.SIZE, gridNode.getChildNodes());
            Node gridXNode = DomHelper.getInstance().searchNodeList(CanvasDom.X, gridSizeNode.getChildNodes());
            Node gridXTextNode = gridXNode.getFirstChild();
            int32 gridX = JR.intValue(JR.boxInteger(gridXTextNode.getNodeValue()));
            Node gridYNode = DomHelper.getInstance().searchNodeList(CanvasDom.Y, gridSizeNode.getChildNodes());
            Node gridYTextNode = gridYNode.getFirstChild();
            int32 gridY = JR.intValue(JR.boxInteger(gridYTextNode.getNodeValue()));
            this.setGrid(gridX, gridY);
            Node enableNode = DomHelper.getInstance().searchNodeList(CanvasDom.ENABLED, gridNode.getChildNodes());
            Node enableTextNode = enableNode.getFirstChild();
            this.grid.showGrid(JR.booleanValue(JR.boxBoolean(enableTextNode.getNodeValue())));
            Node possibleNode = DomHelper.getInstance().searchNodeList(CanvasDom.POSSIBLE, gridNode.getChildNodes());
            Node possibleTextNode = possibleNode.getFirstChild();
            this.grid.isGridPossible = JR.booleanValue(JR.boxBoolean(possibleTextNode.getNodeValue()));
            BasicArrayList graphicItemNodeList = DomHelper.getInstance().getChildrenWithoutTextNodes(CanvasDom.GRAPHICITEMS, canvasNode.getChildNodes());
            if (graphicItemNodeList != null)
            {
                this.graphicItemHashMap = GraphicItemFactory.getInstance().getInstance(graphicItemNodeList);
            }
        }
        else
        {
            { JR.Throw(new JException(JR.cat("Frame Element Not Found but Found: ", JR.str(name)))); return; }
        }
        }
    

        public this(CanvasJPanel canvasJPanel)
        {
            this.jfields_CanvasDom();
        this.angle = canvasJPanel.getAngle();
        this.graphicItemHashMap = canvasJPanel.getGraphicItemHashMap();
        this.dimension = canvasJPanel.getCanvasDimension();
        this.grid = new Grid(canvasJPanel.getGrid());
        this.angle = canvasJPanel.getAngle();
        }
    

        public virtual double getAngle()
        {
        return this.angle;
        }
    

        public virtual HashMap getGraphicItemHashMap()
        {
        return this.graphicItemHashMap;
        }
    

        public virtual void setAngle(double angle)
        {
        this.angle = angle;
        }
    

        public virtual void setWorkArea(int32 x, int32 y)
        {
        this.setDimension(new IntegerDimension(x, y));
        }
    

        public virtual void setGrid(int32 gridX, int32 gridY)
        {
        this.grid.grid = PointFactory.getInstance().createXY(gridX, gridY);
        }
    

        public Node getPointNode(GPoint point, String pointName)
        {
        Document document = WorkAreaJPanel.getDocument();
        Node pointNode = ((Node)(Object)(document.createElement(pointName)));
        Node xNode = ((Node)(Object)(document.createElement(CanvasDom.X)));
        Node xTextNode = ((Node)(Object)(document.createTextNode(JInteger.toString(point.getX()))));
        xNode.appendChild(xTextNode);
        Node yNode = ((Node)(Object)(document.createElement(CanvasDom.Y)));
        Node yTextNode = ((Node)(Object)(document.createTextNode(JInteger.toString(point.getY()))));
        yNode.appendChild(yTextNode);
        pointNode.appendChild(xNode);
        pointNode.appendChild(yNode);
        return pointNode;
        }
    

        public virtual Node toDom()
        {
        Document document = WorkAreaJPanel.getDocument();
        Node frameNode = ((Node)(Object)(document.createElement(CanvasDom.FRAME)));
        Node angleNode = ((Node)(Object)(document.createElement(CanvasDom.ROTATE)));
        Node angleTextNode = ((Node)(Object)(document.createTextNode(JR.toString(JR.boxDouble(this.getAngle())))));
        angleNode.appendChild(angleTextNode);
        Node sizeNode = ((Node)(Object)(this.getPointNode(PointFactory.getInstance().createXY(this.getDimension().getWidth(), this.getDimension().getHeight()), CanvasDom.SIZE)));
        Node zoomNode = ((Node)(Object)(document.createElement(CanvasDom.ZOOM)));
        Node zoomTextNode = ((Node)(Object)(document.createTextNode(JR.toString(JR.boxInteger(this.getGrid().getZoom())))));
        zoomNode.appendChild(zoomTextNode);
        Node gridNode = ((Node)(Object)(document.createElement(CanvasDom.GRID)));
        Node gridSizeNode = ((Node)(Object)(this.getPointNode(this.getGrid().grid, CanvasDom.SIZE)));
        gridNode.appendChild(gridSizeNode);
        Node enableNode = ((Node)(Object)(document.createElement(CanvasDom.ENABLED)));
        Node enableTextNode = ((Node)(Object)(document.createTextNode(JR.toString(JR.boxBoolean(this.getGrid().isGridOn())))));
        enableNode.appendChild(enableTextNode);
        gridNode.appendChild(enableNode);
        Node possibleNode = ((Node)(Object)(document.createElement(CanvasDom.POSSIBLE)));
        Node possibleTextNode = ((Node)(Object)(document.createTextNode(JR.toString(JR.boxBoolean(this.getGrid().isGridPossible())))));
        possibleNode.appendChild(possibleTextNode);
        gridNode.appendChild(possibleNode);
        Node realSizeNode = ((Node)(Object)(document.createElement(CanvasDom.REAL_SIZE)));
        VectorCenterGenerator vectorCenterGenerator = new VectorCenterGenerator();
        vectorCenterGenerator.calculate(this.getGraphicItemHashMap());
        Node widthNode = ((Node)(Object)(document.createElement(this.graphicsStrings.WIDTH)));
        Node widthTextNode = ((Node)(Object)(document.createTextNode(JInteger.toString(vectorCenterGenerator.getWidth()))));
        widthNode.appendChild(widthTextNode);
        realSizeNode.appendChild(widthNode);
        Node heightNode = ((Node)(Object)(document.createElement(this.graphicsStrings.HEIGHT)));
        Node heightTextNode = ((Node)(Object)(document.createTextNode(JInteger.toString(vectorCenterGenerator.getHeight()))));
        heightNode.appendChild(heightTextNode);
        realSizeNode.appendChild(heightNode);
        frameNode.appendChild(angleNode);
        frameNode.appendChild(sizeNode);
        frameNode.appendChild(zoomNode);
        frameNode.appendChild(gridNode);
        frameNode.appendChild(realSizeNode);
        Node graphicItemNode = ((Node)(Object)(document.createElement(CanvasDom.GRAPHICITEMS)));
        Object[] graphicItemArray = this.getGraphicItemHashMap().keySet().toArray();
        int32 size = ((int32)graphicItemArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            GraphicItemInterface item = ((GraphicItemInterface)(Object)(this.graphicItemHashMap.get(graphicItemArray[index])));
            if (JR.sameString(item.getName(), LinesGraphicItem.getStaticName()))
            {
                if (item.isValid())
                {
                    graphicItemNode.appendChild(item.toDom(this));
                }
            }
        }
        frameNode.appendChild(graphicItemNode);
        return frameNode;
        }
    

        public virtual IntegerDimension getDimension()
        {
        return this.dimension;
        }
    

        public virtual void setDimension(IntegerDimension dimension)
        {
        this.dimension = dimension;
        }
    

        public virtual Grid getGrid()
        {
        return this.grid;
        }
    }
}

