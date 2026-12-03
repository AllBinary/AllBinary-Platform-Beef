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

    public class CanvasJPanel : JPanel, MouseListener, MouseMotionListener, KeyListener, MyGraphicItemEventListener
    {
        public LogUtil logUtil;
        public GuiLog guiLog;
        public GameInputStrings gameInputStrings;
        public GraphicItemInterface selectedTool;
        public HashMap graphicItemHashMap;
        public IntegerDimension canvasDimension;
        public double angle;
        public DefaultMutableTreeNode canvasTreeNode;
        public CanvasTreeLabel frameLabel;
        public WorkAreaJTreeJPanel workAreaJTreeJPanel;
        public Grid grid;
        public static int32 frame;
        public static Color gridColor;
        public static Color backgroundColor;

        static this()
        {
            CanvasJPanel.frame = 0;
            CanvasJPanel.gridColor = new Color(BasicColorFactory.getInstance().WHITE.intValue());
            CanvasJPanel.backgroundColor = new Color(BasicColorFactory.getInstance().CLEAR_COLOR.intValue());
        }

        public void jfields_CanvasJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.guiLog = GuiLog.getInstance();
            this.gameInputStrings = GameInputStrings.getInstance();
            this.selectedTool = null;
            this.angle = 0;
        }
    

        public this(WorkAreaJTreeJPanel workAreaJTreeJPanel, Dimension dimension, int32 x, int32 y)
        {
            this.jfields_CanvasJPanel();
        this.grid = new Grid();
        {
            this.workAreaJTreeJPanel = workAreaJTreeJPanel;
            this.initComponents();
            this.initMyComponents();
            this.setSize(dimension);
            this.setCanvasSize(x, y);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LOGGING.contains(LOGGING.GRAPHICSCREATION))
            {
                this.guiLog.put("Constructor Error", this, "contructor", e);
            }
        }
        }
    

        public this(WorkAreaJTreeJPanel workAreaJTreeJPanel, Dimension dimension, CanvasDom canvasDom)
        {
            this.jfields_CanvasJPanel();
        this.grid = new Grid(canvasDom.getGrid());
        {
            this.workAreaJTreeJPanel = workAreaJTreeJPanel;
            this.initComponents();
            this.initMyComponents();
            this.setSize(dimension);
            this.setCanvasSize(canvasDom.getDimension().getWidth(), canvasDom.getDimension().getHeight());
            this.graphicItemHashMap = canvasDom.getGraphicItemHashMap();
            Object[] graphicItemArray = this.graphicItemHashMap.keySet().toArray();
            int32 size = ((int32)graphicItemArray.Count);
            for (int32 index = 0; index < size; index++)
            {
                MutableTreeNode graphicItemTreeNode = ((MutableTreeNode)(Object)(graphicItemArray[index]));
                this.canvasTreeNode.add(graphicItemTreeNode);
            }
            this.repaint();
            this.setAngle(canvasDom.getAngle());
            this.workAreaJTreeJPanel.updateTree();
            this.workAreaJTreeJPanel.expand();
            this.workAreaJTreeJPanel.repaint();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LOGGING.contains(LOGGING.GRAPHICSCREATION))
            {
                this.guiLog.put("Constructor Error", this, "contructor", e);
            }
        }
        }
    

        public void initMyComponents()
        {
        this.frameLabel = new CanvasTreeLabel(JR.cat("FrameLabel", JR.str(JR.toString(JR.boxInteger(CanvasJPanel.frame)))));
        this.canvasTreeNode = new DefaultMutableTreeNode(this.frameLabel);
        CanvasJPanel.frame++;
        this.workAreaJTreeJPanel.add(this.getTreeNode());
        this.graphicItemHashMap = StdUtil.getInstance().createHashMap();
        this.grid.grid = PointFactory.getInstance().createXY(0, 0);
        this.setCanvasDimension(new IntegerDimension(0, 0));
        this.selectedTool = null;
        this.addKeyListener(this);
        this.addMouseListener(this);
        this.addMouseMotionListener(this);
        MyGraphicItemEventService.addListener(this);
        }
    

        public virtual MutableTreeNode getTreeNode()
        {
        return this.canvasTreeNode;
        }
    

        public void initComponents()
        {
        this.setLayout(new GridLayout(1, 1));
        }
    

        public virtual void setCanvasSize(int32 x, int32 y)
        {
        this.grid.isGridPossible = true;
        if (x <= 0)
        {
            this.grid.isGridPossible = false;
            { JR.Throw(new GraphicsException(JR.cat("X Size Error: ", JR.str(x)), this, "setWorkAreaSize")); return; }
        }
        if (y <= 0)
        {
            this.grid.isGridPossible = false;
            { JR.Throw(new GraphicsException(JR.cat("Y Size Error: ", JR.str(y)), this, "setWorkAreaSize")); return; }
        }
        if (x > this.getWidth())
        {
            this.grid.isGridPossible = false;
        }
        if (y > this.getHeight())
        {
            this.grid.isGridPossible = false;
        }
        this.setCanvasDimension(new IntegerDimension(x, y));
        this.grid.isChanged = true;
        }
    

        public virtual void setGrid(GPoint point)
        {
        this.setGrid(point.getX(), point.getY());
        }
    

        public virtual void setGrid(int32 xSize, int32 ySize)
        {
        {
            if ((xSize >= (this.getCanvasDimension().getWidth() / 2)) || (xSize < 1))
            {
                { JR.Throw(new GraphicsException(JR.cat(JR.cat(JR.cat("X Size Error: ", JR.str(xSize)), " WorkArea X: "), JR.str(this.getCanvasDimension().getWidth())), this, "setGrid")); return; }
            }
            if ((ySize >= (this.getCanvasDimension().getHeight() / 2)) || (ySize < 1))
            {
                { JR.Throw(new GraphicsException(JR.cat(JR.cat(JR.cat("Y Size Error", JR.str(ySize)), " WorkArea Y: "), JR.str(this.getCanvasDimension().getHeight())), this, "setGrid")); return; }
            }
            this.grid.grid = PointFactory.getInstance().createXY(xSize, ySize);
            this.grid.isChanged = true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
        }
        }
    

        public virtual void setDefaultGrid()
        {
        int32 xPixelsPerWorkAreaPixel = this.getWidth() / this.getCanvasDimension().getWidth();
        int32 yPixelsPerWorkAreaPixel = this.getHeight() / this.getCanvasDimension().getHeight();
        this.setGrid(1, 1);
        this.grid.isChanged = true;
        }
    

        public virtual double getAngle()
        {
        return this.angle;
        }
    

        public virtual void setAngle(double angle)
        {
        this.angle = angle;
        }
    

        public virtual void addAngle(double angle)
        {
        this.setAngle(this.angle + angle);
        }
    

        public virtual void explodeAll()
        {
        BasicArrayList newPoints = new BasicArrayListD();
        Object[] graphicItemArray = this.getGraphicItemHashMap().keySet().toArray();
        int32 size = ((int32)graphicItemArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            MutableTreeNode graphicItemNode = ((MutableTreeNode)(Object)(graphicItemArray[index]));
            GraphicItemInterface graphicItem = ((GraphicItemInterface)(Object)(this.getGraphicItemHashMap().get(graphicItemNode)));
            if (JR.sameString(graphicItem.getName(), LinesGraphicItem.getStaticName()))
            {
                while (graphicItem.getPointsInterface().getSize() > 2)
                {
                    GraphicItemInterface newGraphicItem = GraphicItemFactory.getInstance().getInstance(graphicItem.getName()).getInstance(this);
                    GPoint pointOne = GPoint.getInstance(graphicItem.removePoint());
                    GPoint pointTwo = GPoint.getInstance(graphicItem.removePoint());
                    if ((pointOne != null) && (pointTwo != null))
                    {
                        newGraphicItem.addPoint(pointOne);
                        newGraphicItem.addPoint(pointTwo);
                    }
                    newPoints.add(newGraphicItem);
                }
            }
        }
        int32 size2 = newPoints.size();
        for (int32 index = 0; index < size2; index++)
        {
            GraphicItemInterface newGraphicItem = ((GraphicItemInterface)(Object)(newPoints.get(index)));
            this.canvasTreeNode.add(newGraphicItem.getTreeNode());
            this.getGraphicItemHashMap().put(newGraphicItem.getTreeNode(), newGraphicItem);
        }
        this.workAreaJTreeJPanel.updateTree();
        this.workAreaJTreeJPanel.expand();
        this.workAreaJTreeJPanel.repaint();
        }
    

        public virtual void explode(int32 howMuch, int32 explosionType)
        {
        Object[] graphicItemArray = this.getGraphicItemHashMap().keySet().toArray();
        int32 size = ((int32)graphicItemArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            GraphicItemInterface item = ((GraphicItemInterface)(Object)(this.getGraphicItemHashMap().get(graphicItemArray[index])));
            BasicArrayList basicArrayList = VectorExplosionGenerator.getInstance().createList(item.getPointsInterface().getPoints(), howMuch, VectorExplosionGenerator.getInstance().RANDOM);
            Points newPoints = new Points();
            newPoints.addPoints(basicArrayList);
            item.setPointsInterface(newPoints);
            int32 angleDelta = RandomRotationFactory.getInstance().getNextRandomAngle(howMuch);
            item.setAngle(angleDelta);
        }
        this.repaint();
        }
    

        public virtual void mirror()
        {
        int32 width = this.getCanvasDimension().getWidth();
        Object[] graphicItemArray = this.getGraphicItemHashMap().keySet().toArray();
        int32 size = ((int32)graphicItemArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            GraphicItemInterface item = ((GraphicItemInterface)(Object)(this.getGraphicItemHashMap().get(graphicItemArray[index])));
            BasicArrayList basicArrayList = VectorMirrorGenerator.getInstance().getInstance(item.getPointsInterface().getPoints(), width);
            Points newPoints = new Points();
            newPoints.addPoints(basicArrayList);
            item.setPointsInterface(newPoints);
        }
        this.repaint();
        }
    

        public virtual void center()
        {
        new VectorCenterGenerator().transform(this.getGraphicItemHashMap());
        this.repaint();
        }
    

        public virtual void setNewTool()
        {
        {
            StatusFactory.getInstance().setStatus("Tool Selected");
            this.selectedTool = ToolFactory.getInstance().getSelectedToolFactory().getInstance(this);
            MutableTreeNode newNode = this.selectedTool.getTreeNode();
            this.getGraphicItemHashMap().put(newNode, this.selectedTool);
            this.canvasTreeNode.add(newNode);
            if (this.getSelectedTool() == null)
            {
                { JR.Throw(new GraphicsException("No Tool Selected", this, "setSelectedTool")); return; }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
        }
        }
    

        public virtual void duplicateGraphicItem(GraphicItemInterface graphicItem)
        {
        GraphicItemInterface graphicItemClone = graphicItem.duplicate();
        this.getGraphicItemHashMap().put(graphicItemClone.getTreeNode(), graphicItemClone);
        this.canvasTreeNode.add(graphicItemClone.getTreeNode());
        }
    

        public virtual void duplicateGraphicItemHashMap(HashMap hashMap)
        {
        Object[] mutableTreeNodeArray = hashMap.keySet().toArray();
        int32 size = ((int32)mutableTreeNodeArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            MutableTreeNode treeNode = ((MutableTreeNode)(Object)(mutableTreeNodeArray[index]));
            GraphicItemInterface graphicItem = ((GraphicItemInterface)(Object)(hashMap.get(treeNode)));
            this.duplicateGraphicItem(graphicItem);
        }
        }
    

        public virtual HashMap getGraphicItemHashMap()
        {
        return this.graphicItemHashMap;
        }
    

        public virtual int32 getXPixelsPerWorkAreaPixel()
        {
        int32 x = (this.getGrid().grid.getX() * (this.getWidth() - 10)) / this.getCanvasDimension().getWidth();
        if (this.getGrid().getZoom() == 1)
        {
            return 1;
        }
        else
        {
            return x;
        }
        }
    

        public virtual int32 getYPixelsPerWorkAreaPixel()
        {
        int32 y = (this.getGrid().grid.getY() * (this.getHeight() - 10)) / this.getCanvasDimension().getHeight();
        if (this.getGrid().getZoom() == 1)
        {
            return 1;
        }
        else
        {
            return y;
        }
        }
    

        public virtual GraphicItemInterface getSelectedTool()
        {
        return this.selectedTool;
        }
    

        public virtual void drawItems(Graphics graphics)
        {
        Object angleDouble = JR.boxDouble(this.angle);
        Object[] graphicItemArray = this.getGraphicItemHashMap().keySet().toArray();
        int32 size = ((int32)graphicItemArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            GraphicItemInterface item = ((GraphicItemInterface)(Object)(this.getGraphicItemHashMap().get(graphicItemArray[index])));
            item.paint(graphics, angleDouble, this.getCanvasDimension(), this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel());
        }
        }
    

        public virtual void drawGrid(Graphics graphics)
        {
        int32 xAdjust = (this.getWidth() % this.getXPixelsPerWorkAreaPixel()) / 2;
        int32 yAdjust = (this.getHeight() % this.getYPixelsPerWorkAreaPixel()) / 2;
        int32 xLeft = xAdjust;
        int32 yUpper = yAdjust;
        int32 xRight = this.getWidth() - xAdjust;
        int32 yLower = this.getHeight() - yAdjust;
        graphics.setColor(CanvasJPanel.gridColor);
        for (int32 value = yAdjust; value <= (this.getHeight() - yAdjust); value += this.getYPixelsPerWorkAreaPixel())
        {
            graphics.drawLine(xLeft, value, xRight, value);
        }
        for (int32 value = xAdjust; value <= (this.getWidth() - xAdjust); value += this.getYPixelsPerWorkAreaPixel())
        {
            graphics.drawLine(value, yUpper, value, yLower);
        }
        }
    

        public virtual void paint(Graphics graphics)
        {
        {
            if (this.getGrid().isChanged)
            {
                graphics.setColor(CanvasJPanel.backgroundColor);
                graphics.fillRect(0, 0, this.getWidth(), this.getHeight());
                if (((this.getGrid().getZoom() > 2) && this.getGrid().isGridOn) && this.getGrid().isGridPossible)
                {
                    this.setDefaultGrid();
                    this.drawGrid(graphics);
                }
                this.drawItems(graphics);
                graphics.drawString(JR.toString(JR.boxDouble(this.getAngle())), this.getWidth() - 75, this.getHeight() - 15);
                this.grid.isChanged = false;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
        }
        }
    

        public virtual void repaint()
        {
        if (this.grid != null)
        {
            this.grid.isChanged = true;
        }
        base.repaint();
        }
    

        public virtual Node toDom()
        {
        return new CanvasDom(this).toDom();
        }
    

        public virtual void changed()
        {
        this.grid.isChanged = true;
        }
    

        public virtual void mouseClicked(MouseEvent mouseEvent)
        {
        StatusFactory.getInstance().setStatusNoLog(JR.cat(JR.str(MouseStrings.getInstance().MOUSE_CLICKED_LABEL), JR.str(this.logMouseEvent(mouseEvent))));
        if ((this.getSelectedTool() != null) && this.getSelectedTool().isActive())
        {
            GraphicItemInterface graphicItem = this.getSelectedTool();
            graphicItem.mouseClicked(mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel());
        }
        else
        {
            this.setNewTool();
            GraphicItemInterface graphicItem = this.getSelectedTool();
            if (graphicItem != null)
            {
                graphicItem.mouseClicked(mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel());
            }
        }
        this.grid.isChanged = true;
        this.repaint();
        this.workAreaJTreeJPanel.updateTree();
        this.workAreaJTreeJPanel.expand();
        this.workAreaJTreeJPanel.repaint();
        }
    

        public virtual void mouseEntered(MouseEvent mouseEvent)
        {
        StatusFactory.getInstance().setStatusNoLog(this.logMouseEvent(mouseEvent));
        }
    

        public virtual void mouseExited(MouseEvent mouseEvent)
        {
        StatusFactory.getInstance().setStatusNoLog(this.logMouseEvent(mouseEvent));
        }
    

        public virtual void mousePressed(MouseEvent mouseEvent)
        {
        StatusFactory.getInstance().setStatusNoLog(JR.cat(JR.str(MouseStrings.getInstance().MOUSE_PRESSED_LABEL), JR.str(this.logMouseEvent(mouseEvent))));
        if (this.getSelectedTool() != null)
        {
            GraphicItemInterface graphicItem = this.getSelectedTool();
            graphicItem.mousePressed(mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel());
        }
        this.requestFocus();
        this.grid.isChanged = true;
        this.repaint();
        }
    

        public virtual void mouseReleased(MouseEvent mouseEvent)
        {
        StatusFactory.getInstance().setStatusNoLog(JR.cat(JR.str(MouseStrings.getInstance().MOUSE_RELEASED_LABEL), JR.str(this.logMouseEvent(mouseEvent))));
        GraphicItemInterface graphicItem = this.getSelectedTool();
        if (graphicItem != null)
        {
            graphicItem.mouseReleased(mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel());
        }
        this.requestFocus();
        this.grid.isChanged = true;
        this.repaint();
        }
    

        public virtual void mouseDragged(MouseEvent mouseEvent)
        {
        StatusFactory.getInstance().setStatusNoLog(JR.cat(JR.str(MouseStrings.getInstance().MOUSE_DRAGGED_LABEL), JR.str(this.logMouseEvent(mouseEvent))));
        GraphicItemInterface graphicItem = this.getSelectedTool();
        if (graphicItem != null)
        {
            graphicItem.mouseDragged(mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel());
        }
        this.requestFocus();
        this.grid.isChanged = true;
        this.repaint();
        }
    

        public virtual void mouseMoved(MouseEvent mouseEvent)
        {
        StatusFactory.getInstance().setStatusNoLog(JR.cat(JR.str(MouseStrings.getInstance().MOUSE_MOVED_LABEL), JR.str(this.logMouseEvent(mouseEvent))));
        if ((this.getSelectedTool() != null) && this.getSelectedTool().isActive())
        {
            GraphicItemInterface graphicItem = this.getSelectedTool();
            graphicItem.mouseMoved(mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel());
        }
        this.requestFocus();
        this.grid.isChanged = true;
        this.repaint();
        }
    

        public String logMouseEvent(MouseEvent mouseEvent)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(PositionStrings.getInstance().X_LABEL);
        stringBuffer.appendint(mouseEvent.getX() / this.getXPixelsPerWorkAreaPixel());
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_(PositionStrings.getInstance().Y_LABEL);
        stringBuffer.appendint(mouseEvent.getY() / this.getYPixelsPerWorkAreaPixel());
        return JR.toString(stringBuffer);
        }
    

        public virtual void keyPressed(KeyEvent keyEvent)
        {
        StatusFactory.getInstance().setStatus("Key Pressed");
        {
            Object[] graphicItemArray = this.graphicItemHashMap.keySet().toArray();
            int32 size = ((int32)graphicItemArray.Count);
            for (int32 index = 0; index < size; index++)
            {
                GraphicItemInterface graphicItemInterface = ((GraphicItemInterface)(Object)(this.graphicItemHashMap.get(graphicItemArray[index])));
                int32 keyCode = keyEvent.getKeyCode();
                if (graphicItemInterface.isActive())
                {
                    if (keyCode == keyEvent.VK_UP)
                    {
                        graphicItemInterface.translate(0, -1);
                    }
                    else if (keyCode == keyEvent.VK_DOWN)
                    {
                        graphicItemInterface.translate(0, 1);
                    }
                    else if (keyCode == keyEvent.VK_LEFT)
                    {
                        graphicItemInterface.translate(-1, 0);
                    }
                    else if (keyCode == keyEvent.VK_RIGHT)
                    {
                        graphicItemInterface.translate(1, 0);
                    }
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, this.gameInputStrings.KEY_PRESSED, e);
        }
        if ((this.getSelectedTool() != null) && this.getSelectedTool().isActive())
        {
            StatusFactory.getInstance().setStatus("Key Pressed for Tool");
            GraphicItemInterface graphicItem = this.getSelectedTool();
            graphicItem.keyPressed(keyEvent);
        }
        else
        {
            this.setNewTool();
        }
        this.grid.isChanged = true;
        this.repaint();
        }
    

        public virtual void keyReleased(KeyEvent keyEvent)
        {
        }
    

        public virtual void keyTyped(KeyEvent keyEvent)
        {
        }
    

        public virtual void delete_(MyGraphicItemEvent evt)
        {
        this.getGraphicItemHashMap().remove(evt.getTreeNode());
        this.workAreaJTreeJPanel.updateTree();
        this.workAreaJTreeJPanel.expand();
        this.workAreaJTreeJPanel.repaint();
        }
    

        public virtual void deselect(MyGraphicItemEvent evt)
        {
        GraphicItemInterface graphicItemInterface = ((GraphicItemInterface)(Object)(this.getGraphicItemHashMap().get(evt.getTreeNode())));
        if (graphicItemInterface != null)
        {
            graphicItemInterface.setColor(Color.WHITE);
            graphicItemInterface.deactivate();
            this.workAreaJTreeJPanel.repaint();
        }
        }
    

        public virtual void highlight(MyGraphicItemEvent evt)
        {
        GraphicItemInterface graphicItemInterface = ((GraphicItemInterface)(Object)(this.getGraphicItemHashMap().get(evt.getTreeNode())));
        if (graphicItemInterface != null)
        {
            graphicItemInterface.setColor(Color.YELLOW);
            graphicItemInterface.activate();
            this.workAreaJTreeJPanel.repaint();
        }
        }
    

        public virtual CanvasJPanel duplicate()
        {
        CanvasJPanel newCanvasJPanel = new CanvasJPanel(this.workAreaJTreeJPanel, this.getSize(), this.getCanvasDimension().getWidth(), this.getCanvasDimension().getHeight());
        newCanvasJPanel.setGrid(this.getGrid().getGrid());
        newCanvasJPanel.setAngle(this.getAngle());
        newCanvasJPanel.duplicateGraphicItemHashMap(this.getGraphicItemHashMap());
        this.workAreaJTreeJPanel.updateTree();
        this.workAreaJTreeJPanel.expand();
        this.workAreaJTreeJPanel.repaint();
        return newCanvasJPanel;
        }
    

        public virtual void duplicate(MyGraphicItemEvent event)
        {
        MutableTreeNode treeNode = event.getTreeNode();
        GraphicItemInterface graphicItem = ((GraphicItemInterface)(Object)(this.getGraphicItemHashMap().get(treeNode)));
        if (graphicItem != null)
        {
            this.duplicateGraphicItem(graphicItem);
            this.workAreaJTreeJPanel.updateTree();
            this.workAreaJTreeJPanel.expand();
            this.workAreaJTreeJPanel.repaint();
        }
        }
    

        public virtual void rotate(MyGraphicItemEvent event)
        {
        MutableTreeNode treeNode = event.getTreeNode();
        GraphicItemInterface graphicItem = ((GraphicItemInterface)(Object)(this.getGraphicItemHashMap().get(treeNode)));
        if (graphicItem != null)
        {
            graphicItem.addAngle(event.getAngle());
        }
        }
    

        public virtual IntegerDimension getCanvasDimension()
        {
        return this.canvasDimension;
        }
    

        public virtual void setCanvasDimension(IntegerDimension canvasDimension)
        {
        this.canvasDimension = canvasDimension;
        }
    

        public virtual Grid getGrid()
        {
        return this.grid;
        }
    }
}

