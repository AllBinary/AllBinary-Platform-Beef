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

    public class WorkAreaJPanel : JPanel, WorkAreaJPanelInterface, MyCanvasEventListener, EventListener, Runnable
    {
        public LogUtil logUtil;
        public LinkedList canvasJPanelList;
        public JPanel canvasHolderJPanel;
        public String name;
        public int32 selectedFrame;
        public PropertiesJPanel propertiesJPanel;
        public WorkAreaJTreeJPanel workAreaJTreeJPanel;
        public bool isPlaying;
        public JPanel innerJPanel;
        public static Document document;

        public void jfields_WorkAreaJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.isPlaying = false;
        }
    

        public this(String name, Dimension dimension, int32 x, int32 y)
        {
            this.jfields_WorkAreaJPanel();
        {
            this.initComponents();
            this.name = name;
            this.initMyComponents(dimension);
            this.workAreaJTreeJPanel = new WorkAreaJTreeJPanel(this.name);
            CanvasJPanel canvasJPanel = new CanvasJPanel(this.workAreaJTreeJPanel, this.getSize(), x, y);
            this.canvasJPanelList.add(canvasJPanel);
            this.selectedFrame = 0;
            this.propertiesJPanel.set(this.workAreaJTreeJPanel);
            this.canvasHolderJPanel.add(((Component)(Object)(canvasJPanel)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    

        public this(WorkAreaDom workAreaDom, Dimension dimension)
        {
            this.jfields_WorkAreaJPanel();
        {
            this.initComponents();
            this.name = workAreaDom.getName();
            this.initMyComponents(dimension);
            BasicArrayList canvasNodeList = workAreaDom.getCanvasNodes();
            int32 numberOfFrames = canvasNodeList.size();
            for (int32 index = 0; index < numberOfFrames; index++)
            {
                Node node = ((Node)(Object)(canvasNodeList.get(index)));
                CanvasJPanel canvasJPanel = new CanvasJPanel(this.workAreaJTreeJPanel, this.getSize(), new CanvasDom(node));
                this.canvasJPanelList.add(canvasJPanel);
            }
            this.selectedFrame = 0;
            this.canvasHolderJPanel.add(((Component)(Object)(this.getCurrentFrame())));
            this.propertiesJPanel.set(this.workAreaJTreeJPanel);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LOGGING.contains(LOGGING.LOADINGERROR))
            {
                this.logUtil.put("Constructor Error", this, "WorkAreaJPanel", e);
            }
            { JR.Throw(e); return; }
        }
        }
    

        public void initMyComponents(Dimension dimension)
        {
        this.workAreaJTreeJPanel = new WorkAreaJTreeJPanel(this.name);
        this.canvasHolderJPanel = new JPanel();
        this.canvasHolderJPanel.setSize(dimension);
        this.canvasHolderJPanel.setLayout(new GridLayout(1, 1));
        this.setSize(dimension);
        this.canvasJPanelList = new LinkedList();
        GridBagLayout gridBagLayout = new GridBagLayout();
        GridBagConstraints gridBagConstraints = new GridBagConstraints();
        this.innerJPanel.setLayout(gridBagLayout);
        gridBagConstraints.gridx = 0;
        gridBagConstraints.gridy = 0;
        gridBagConstraints.gridwidth = 1;
        gridBagConstraints.fill = GridBagConstraints.BOTH;
        gridBagConstraints.weightx = 0.05;
        gridBagConstraints.weighty = 0.05;
        ToolJPanel toolJPanel = new ToolJPanel();
        gridBagLayout.setConstraints(toolJPanel, gridBagConstraints);
        this.innerJPanel.add(toolJPanel);
        gridBagConstraints = new GridBagConstraints();
        gridBagConstraints.gridx = 1;
        gridBagConstraints.gridy = 0;
        gridBagConstraints.gridwidth = 6;
        gridBagConstraints.fill = GridBagConstraints.BOTH;
        gridBagConstraints.weightx = 1;
        gridBagConstraints.weighty = 1;
        gridBagLayout.setConstraints(this.canvasHolderJPanel, gridBagConstraints);
        this.innerJPanel.add(this.canvasHolderJPanel);
        gridBagConstraints = new GridBagConstraints();
        gridBagConstraints.gridx = 8;
        gridBagConstraints.gridy = 0;
        gridBagConstraints.gridwidth = GridBagConstraints.REMAINDER;
        gridBagConstraints.fill = GridBagConstraints.BOTH;
        gridBagConstraints.weightx = 0.1;
        gridBagConstraints.weighty = 0.1;
        this.propertiesJPanel = new PropertiesJPanel();
        gridBagLayout.setConstraints(this.propertiesJPanel, gridBagConstraints);
        this.innerJPanel.add(this.propertiesJPanel);
        MyCanvasEventService.addListener(((MyCanvasEventListener)(Object)(this)));
        }
    

        public HashMap getCanvasHashMap()
        {
        HashMap canvasJPanelHashMap = StdUtil.getInstance().createHashMap();
        int32 size = this.canvasJPanelList.size();
        for (int32 index = 0; index < size; index++)
        {
            CanvasJPanel canvasJPanel = ((CanvasJPanel)(Object)(this.canvasJPanelList.get(index)));
            canvasJPanelHashMap.put(canvasJPanel.getTreeNode(), JR.boxInteger(index));
        }
        return canvasJPanelHashMap;
        }
    

        public virtual void play()
        {
        this.isPlaying = true;
        }
    

        public virtual void stop()
        {
        this.isPlaying = false;
        }
    

        public virtual bool isPlaying()
        {
        return this.isPlaying;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void setName(String value)
        {
        this.name = value;
        }
    

        public virtual void disableCanvas()
        {
        this.canvasHolderJPanel.removeAll();
        }
    

        public virtual void enableCanvas()
        {
        this.canvasHolderJPanel.add(((Component)(Object)(this.getCurrentFrame())));
        }
    

        public virtual void deselect()
        {
        base.setVisible(false);
        }
    

        public virtual void select()
        {
        base.setVisible(true);
        if (this.canvasHolderJPanel.getComponentCount() == 1)
        {
            Component component = this.canvasHolderJPanel.getComponent(0);
            if (component != null)
            {
                component.repaint();
            }
        }
        }
    

        public virtual void changeZoom(int32 factor)
        {
        int32 size = this.canvasJPanelList.size();
        for (int32 index = 0; index < size; index++)
        {
            CanvasJPanel canvasJPanel = ((CanvasJPanel)(Object)(this.canvasJPanelList.get(index)));
            canvasJPanel.getGrid().setZoom(canvasJPanel.getGrid().getZoom() + factor);
        }
        }
    

        public virtual CanvasJPanel getCurrentFrame()
        {
        return ((CanvasJPanel)(Object)(this.canvasJPanelList.get(this.selectedFrame)));
        }
    

        public void initDuplicate(CanvasJPanel newCanvasJPanel)
        {
        if (newCanvasJPanel != null)
        {
            this.canvasJPanelList.add(newCanvasJPanel);
            this.select(this.canvasJPanelList.size() - 1);
        }
        }
    

        public void duplicate(MutableTreeNode treeNode)
        {
        HashMap canvasJPanelHashMap = this.getCanvasHashMap();
        if (canvasJPanelHashMap.containsKey(treeNode))
        {
            Object frameInteger = ((Object)(canvasJPanelHashMap.get(treeNode)));
            CanvasJPanel canvasJPanel = ((CanvasJPanel)(Object)(this.canvasJPanelList.get(JR.intValue(frameInteger))));
            this.initDuplicate(canvasJPanel.duplicate());
        }
        }
    

        public virtual void autoRotate(int32 increments, int32 totalAngle)
        {
        int32 incrementAngle = (totalAngle / increments);
        for (int32 index = 1; index < increments; index++)
        {
            CanvasJPanel canvasJPanel = ((CanvasJPanel)(Object)(this.getCurrentFrame()));
            CanvasJPanel newCanvasJPanel = canvasJPanel.duplicate();
            newCanvasJPanel.setAngle(incrementAngle * index);
            this.initDuplicate(newCanvasJPanel);
        }
        }
    

        public virtual void explodeAll()
        {
        CanvasJPanel canvasJPanel = ((CanvasJPanel)(Object)(this.getCurrentFrame()));
        canvasJPanel.explodeAll();
        }
    

        public virtual void autoExplode(int32 numberOfFrames, int32 explodeType)
        {
        for (int32 index = 1; index < numberOfFrames; index++)
        {
            CanvasJPanel canvasJPanel = ((CanvasJPanel)(Object)(this.getCurrentFrame()));
            CanvasJPanel newCanvasJPanel = canvasJPanel.duplicate();
            newCanvasJPanel.explode(index + 1, explodeType);
            this.initDuplicate(newCanvasJPanel);
        }
        }
    

        public virtual void autoMirror()
        {
        CanvasJPanel canvasJPanel = ((CanvasJPanel)(Object)(this.getCurrentFrame()));
        CanvasJPanel newCanvasJPanel = canvasJPanel.duplicate();
        newCanvasJPanel.mirror();
        this.initDuplicate(newCanvasJPanel);
        }
    

        public void select(int32 index)
        {
        if (index < this.canvasJPanelList.size())
        {
            CanvasJPanel canvasJPanel = ((CanvasJPanel)(Object)(this.canvasJPanelList.get(index)));
            if (canvasJPanel != null)
            {
                this.canvasHolderJPanel.removeAll();
                this.canvasHolderJPanel.add(canvasJPanel);
                this.selectedFrame = index;
                canvasJPanel.changed();
                this.canvasHolderJPanel.repaint();
                canvasJPanel.repaint();
            }
        }
        }
    

        public void select(MutableTreeNode treeNode)
        {
        HashMap canvasJPanelHashMap = this.getCanvasHashMap();
        Object frameInteger = ((Object)(canvasJPanelHashMap.get(treeNode)));
        if (frameInteger != null)
        {
            this.select(JR.intValue(frameInteger));
        }
        }
    

        public static Document getDocument()
        {
        return WorkAreaJPanel.document;
        }
    

        public virtual Document toDocument()
        {
        WorkAreaJPanel.document = DomHelper.getInstance().createDocument();
        Node workAreaNode = WorkAreaJPanel.document.createElement(WorkAreaDom.WORKAREA);
        Node nameNode = WorkAreaJPanel.document.createElement(WorkAreaDom.NAME);
        Node nameTextNode = WorkAreaJPanel.document.createTextNode(this.name);
        nameNode.appendChild(nameTextNode);
        Node framesNode = WorkAreaJPanel.document.createElement(WorkAreaDom.FRAMES);
        int32 size = this.canvasJPanelList.size();
        for (int32 index = 0; index < size; index++)
        {
            CanvasJPanel canvasJPanel = ((CanvasJPanel)(Object)(this.canvasJPanelList.get(index)));
            framesNode.appendChild(canvasJPanel.toDom());
        }
        workAreaNode.appendChild(nameNode);
        workAreaNode.appendChild(framesNode);
        WorkAreaJPanel.document.appendChild(workAreaNode);
        return WorkAreaJPanel.document;
        }
    

        public void initComponents()
        {
        this.innerJPanel = new JPanel();
        this.setLayout(new GridLayout(1, 1));
        this.innerJPanel.addKeyListener(new WorkAreaJPanel_jAnon1(this));
        this.add(this.innerJPanel);
        }
    

        public void innerJPanelKeyReleased(KeyEvent evt)
        {
        StatusFactory.getInstance().setStatus("Key Pressed1");
        }
    

        public void innerJPanelKeyPressed(KeyEvent evt)
        {
        StatusFactory.getInstance().setStatus("Key Pressed2");
        }
    

        public void innerJPanelKeyTyped(KeyEvent evt)
        {
        StatusFactory.getInstance().setStatus("Key Pressed3");
        }
    

        public virtual void keyPressed(KeyEvent keyEvent)
        {
        this.getCurrentFrame().keyPressed(keyEvent);
        }
    

        public virtual void keyReleased(KeyEvent keyEvent)
        {
        }
    

        public virtual void keyTyped(KeyEvent keyEvent)
        {
        }
    

        public virtual void delete_(MyCanvasEvent evt)
        {
        HashMap canvasJPanelHashMap = this.getCanvasHashMap();
        if (canvasJPanelHashMap.containsKey(evt.getTreeNode()))
        {
            this.canvasHolderJPanel.removeAll();
            Object frameInt = ((Object)(canvasJPanelHashMap.get(evt.getTreeNode())));
            this.canvasJPanelList.remove(JR.intValue(frameInt));
            this.select(JR.intValue(frameInt));
        }
        }
    

        public virtual void duplicate(MyCanvasEvent evt)
        {
        this.duplicate(evt.getTreeNode());
        }
    

        public virtual void select(MyCanvasEvent evt)
        {
        this.select(evt.getTreeNode());
        StatusFactory.getInstance().setStatus("Frame Selected");
        }
    

        public virtual void rotate(MyCanvasEvent evt)
        {
        HashMap canvasJPanelHashMap = this.getCanvasHashMap();
        MutableTreeNode treeNode = evt.getTreeNode();
        Object frameInt = ((Object)(canvasJPanelHashMap.get(evt.getTreeNode())));
        CanvasJPanel canvasJPanel = ((CanvasJPanel)(Object)(this.canvasJPanelList.get(JR.intValue(frameInt))));
        if (canvasJPanel != null)
        {
            canvasJPanel.addAngle(evt.getAngle());
            this.select(JR.intValue(frameInt));
        }
        StatusFactory.getInstance().setStatus("Canvas Rotated");
        }
    

        public virtual void explode(MyCanvasEvent evt)
        {
        this.explodeAll();
        }
    

        public virtual void autoExplode(MyCanvasEvent evt)
        {
        this.autoExplode(10, 0);
        }
    

        public virtual void center()
        {
        CanvasJPanel canvasJPanel = ((CanvasJPanel)(Object)(this.getCurrentFrame()));
        canvasJPanel.center();
        }
    

        public virtual void center(MyCanvasEvent evt)
        {
        this.center();
        }
    

        public virtual void run()
        {
        {
            while (true)
            {
                if (this.isPlaying())
                {
                    int32 size = this.canvasJPanelList.size();
                    for (int32 index = 0; index < size; index++)
                    {
                        if (!(this.isPlaying()))
                        {
                            break;
                        }
                        this.select(index);
                        Thread.sleep(100);
                    }
                }
                else
                {
                    Thread.sleep(500);
                }
                Thread.sleep(250);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
        }
        }
    }

    public class WorkAreaJPanel_jAnon1 : KeyAdapter
    {
        public WorkAreaJPanel jouter;

        public this(WorkAreaJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void keyTyped(KeyEvent evt)
        {
                this.jouter.innerJPanelKeyTyped(evt);
        }

        public override void keyPressed(KeyEvent evt)
        {
                this.jouter.innerJPanelKeyPressed(evt);
        }

        public override void keyReleased(KeyEvent evt)
        {
                this.jouter.innerJPanelKeyReleased(evt);
        }
    }
}

