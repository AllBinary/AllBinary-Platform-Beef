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

    public class WorkAreaJTreeJPanel : JPanel
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public DefaultMutableTreeNode rootTreeNode;
        public JTree workAreaJTree;
        public BasicArrayList highlightedBasicArrayList;
        public JMenuItem copyJMenuItem;
        public JMenuItem deleteJMenuItem;
        public JPopupMenu itemJPopupMenu;
        public JScrollPane itemJScrollPane1;
        public JMenuItem rotateJMenuItem;
        public JPanel workAreaPropertiesJPanel;

        public void jfields_WorkAreaJTreeJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(String workAreaName)
        {
            this.jfields_WorkAreaJTreeJPanel();
        this.initComponents();
        this.rootTreeNode = new DefaultMutableTreeNode(workAreaName);
        this.workAreaPropertiesJPanel.removeAll();
        this.updateTree();
        this.highlightedBasicArrayList = new BasicArrayListD();
        }
    

        public virtual void add(MutableTreeNode treeNode)
        {
        this.rootTreeNode.add(treeNode);
        }
    

        public virtual void updateTree()
        {
        this.workAreaJTree = new JTree(this.rootTreeNode);
        this.workAreaJTree.addMouseListener(new WorkAreaJTreeJPanel_jAnon1(this));
        this.workAreaPropertiesJPanel.removeAll();
        this.workAreaPropertiesJPanel.add(this.workAreaJTree);
        }
    

        public virtual BasicArrayList getNode(TreePath[] treePathArray)
        {
        BasicArrayList basicArrayList = new BasicArrayListD();
        if (treePathArray != null)
        {
            for (int32 index = 0; index < ((int32)treePathArray.Count); index++)
            {
                basicArrayList.add(this.getNode(treePathArray[index]));
            }
        }
        return basicArrayList;
        }
    

        public virtual DefaultMutableTreeNode getNode(TreePath treePath)
        {
        if (treePath != null)
        {
            Object[] obj = treePath.getPath();
            if (obj != null)
            {
                DefaultMutableTreeNode node = ((DefaultMutableTreeNode)(Object)(obj[((int32)obj.Count) - 1]));
                return node;
            }
        }
        return null;
        }
    

        public virtual void deselectAll()
        {
        int32 size = this.highlightedBasicArrayList.size();
        this.logUtil.putF(JR.cat("size: ", JR.str(size)), this, "deselectAll");
        for (int32 index = 0; index < size; index++)
        {
            DefaultMutableTreeNode node = ((DefaultMutableTreeNode)(Object)(this.highlightedBasicArrayList.get(index)));
            MyGraphicItemEventService.fire(new MyGraphicItemEvent(((Object)(new MyGraphicItemEventSource(MyGraphicItemEventService.DESELECT, node)))));
        }
        this.highlightedBasicArrayList.clear();
        }
    

        public virtual void selectGraphicItem(DefaultMutableTreeNode node)
        {
        this.highlightedBasicArrayList.add(node);
        MyGraphicItemEventService.fire(new MyGraphicItemEvent(((Object)(new MyGraphicItemEventSource(MyGraphicItemEventService.SELECT, node)))));
        }
    

        public virtual void removeGraphicItem(DefaultMutableTreeNode node)
        {
        MyGraphicItemEventService.fire(new MyGraphicItemEvent(((Object)(new MyGraphicItemEventSource(MyGraphicItemEventService.DELETE, node)))));
        }
    

        public virtual void removeCanvas(DefaultMutableTreeNode node)
        {
        MyCanvasEventService.fire(new MyCanvasEvent(((Object)(new MyCanvasEventSource(MyCanvasEventService.DELETE, node)))));
        }
    

        public virtual void remove(TreePath treePath)
        {
        DefaultMutableTreeNode node = this.getNode(treePath);
        if (node != null)
        {
            if ((node.getUserObject() is CanvasTreeLabel))
            {
                this.removeCanvas(node);
            }
            else
            {
                this.removeGraphicItem(node);
            }
        }
        DefaultMutableTreeNode parent = ((DefaultMutableTreeNode)(Object)(node.getParent()));
        parent.remove(node);
        }
    

        public void copy()
        {
        TreePath treePath = this.workAreaJTree.getSelectionPath();
        this.copy(treePath);
        this.updateTree();
        this.expand();
        this.repaint();
        }
    

        public void copy(TreePath treePath)
        {
        DefaultMutableTreeNode node = this.getNode(treePath);
        if (node != null)
        {
            if ((node.getUserObject() is CanvasTreeLabel))
            {
                MyCanvasEventService.fire(new MyCanvasEvent(((Object)(new MyCanvasEventSource(MyCanvasEventService.DUPLICATE, node)))));
            }
            else
            {
                MyGraphicItemEventService.fire(new MyGraphicItemEvent(((Object)(new MyGraphicItemEventSource(MyGraphicItemEventService.DUPLICATE, node)))));
            }
        }
        }
    

        public virtual void rotate(TreePath treePath, double angle)
        {
        DefaultMutableTreeNode node = this.getNode(treePath);
        if (node != null)
        {
            if ((node.getUserObject() is CanvasTreeLabel))
            {
                MyCanvasEventService.fire(new MyCanvasEvent(((Object)(new MyCanvasEventSource(MyCanvasEventService.ROTATE, angle, node)))));
            }
            else
            {
                MyGraphicItemEventService.fire(new MyGraphicItemEvent(((Object)(new MyGraphicItemEventSource(MyGraphicItemEventService.ROTATE, angle, node)))));
            }
        }
        }
    

        public virtual MutableTreeNode getRootTreeNode()
        {
        return this.rootTreeNode;
        }
    

        public virtual void expand()
        {
        this.workAreaJTree.expandRow(0);
        this.workAreaJTree.expandRow(1);
        }
    

        public virtual void expand(TreePath treePath)
        {
        this.workAreaJTree.expandPath(treePath);
        }
    

        public void initComponents()
        {
        this.itemJPopupMenu = new JPopupMenu();
        this.deleteJMenuItem = new JMenuItem();
        this.copyJMenuItem = new JMenuItem();
        this.rotateJMenuItem = new JMenuItem();
        this.itemJScrollPane1 = new JScrollPane();
        this.workAreaPropertiesJPanel = new JPanel();
        this.itemJPopupMenu.addPopupMenuListener(new WorkAreaJTreeJPanel_jAnon2(this));
        this.deleteJMenuItem.setText("Delete");
        this.deleteJMenuItem.addMouseListener(new WorkAreaJTreeJPanel_jAnon3(this));
        this.itemJPopupMenu.add(this.deleteJMenuItem);
        this.copyJMenuItem.setText("Copy");
        this.copyJMenuItem.addMouseListener(new WorkAreaJTreeJPanel_jAnon4(this));
        this.itemJPopupMenu.add(this.copyJMenuItem);
        this.rotateJMenuItem.setText("Rotate 45*");
        this.rotateJMenuItem.addMouseListener(new WorkAreaJTreeJPanel_jAnon5(this));
        this.itemJPopupMenu.add(this.rotateJMenuItem);
        this.setLayout(new GridLayout(1, 1));
        this.workAreaPropertiesJPanel.addMouseListener(new WorkAreaJTreeJPanel_jAnon6(this));
        this.workAreaPropertiesJPanel.setLayout(new GridLayout(1, 0));
        this.itemJScrollPane1.setViewportView(this.workAreaPropertiesJPanel);
        this.add(this.itemJScrollPane1);
        }
    

        public void rotateJMenuItemMousePressed(MouseEvent evt)
        {
        {
            TreePath treePath = this.workAreaJTree.getSelectionPath();
            this.rotate(treePath, 45);
            this.updateTree();
            this.expand();
            this.repaint();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "rotateJMenuItemMousePressed", e);
        }
        }
    

        public void workAreaJTreeMousePressed(MouseEvent evt)
        {
        {
            TreePath[] selectedTreePathArray = this.workAreaJTree.getSelectionPaths();
            BasicArrayList list = this.getNode(selectedTreePathArray);
            if (list.size() > 0)
            {
                if ((evt.getModifiers() & evt.BUTTON3_MASK) == evt.BUTTON3_MASK)
                {
                    for (int32 index = 0; index < ((int32)selectedTreePathArray.Count); index++)
                    {
                        DefaultMutableTreeNode defaultMutableTreeNode = ((DefaultMutableTreeNode)(Object)(list.get(index)));
                        if ((defaultMutableTreeNode.getUserObject() is CanvasTreeLabel))
                        {
                            this.itemJPopupMenu.show(this, evt.getX(), evt.getY());
                        }
                        else
                        {
                            this.itemJPopupMenu.show(this, evt.getX(), evt.getY());
                        }
                    }
                }
                if ((evt.getModifiers() & evt.BUTTON1_MASK) == evt.BUTTON1_MASK)
                {
                    this.deselectAll();
                    for (int32 index = 0; index < ((int32)selectedTreePathArray.Count); index++)
                    {
                        DefaultMutableTreeNode defaultMutableTreeNode = ((DefaultMutableTreeNode)(Object)(list.get(index)));
                        if ((defaultMutableTreeNode.getUserObject() is CanvasTreeLabel))
                        {
                            MyCanvasEventService.fire(new MyCanvasEvent(((Object)(new MyCanvasEventSource(MyCanvasEventService.SELECT, defaultMutableTreeNode)))));
                        }
                        else
                        {
                            this.selectGraphicItem(defaultMutableTreeNode);
                        }
                    }
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "workAreaJTreeMousePressed", e);
        }
        }
    

        public void itemJPopupMenuPopupMenuWillBecomeInvisible(PopupMenuEvent evt)
        {
        }
    

        public void itemJPopupMenuPopupMenuWillBecomeVisible(PopupMenuEvent evt)
        {
        }
    

        public void copyJMenuItemMousePressed(MouseEvent evt)
        {
        {
            this.copy();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "copyJMenuItemMousePressed", e);
        }
        }
    

        public void deleteJMenuItemMousePressed(MouseEvent evt)
        {
        {
            TreePath[] selectedTreePathArray = this.workAreaJTree.getSelectionPaths();
            for (int32 index = 0; index < ((int32)selectedTreePathArray.Count); index++)
            {
                TreePath treePath = selectedTreePathArray[index];
                this.remove(treePath);
                this.updateTree();
                this.expand();
                this.repaint();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "deleteJMenuItemMousePressed", e);
        }
        }
    

        public void workAreaPropertiesJPanelMousePressed(MouseEvent evt)
        {
        }
    }

    public class WorkAreaJTreeJPanel_jAnon1 : MouseAdapter
    {
        public WorkAreaJTreeJPanel jouter;

        public this(WorkAreaJTreeJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.workAreaJTreeMousePressed(evt);
        }
    }

    public class WorkAreaJTreeJPanel_jAnon2 : PopupMenuListener
    {
        public WorkAreaJTreeJPanel jouter;

        public this(WorkAreaJTreeJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void popupMenuCanceled(PopupMenuEvent evt)
        {
        }

        public void popupMenuWillBecomeInvisible(PopupMenuEvent evt)
        {
                this.jouter.itemJPopupMenuPopupMenuWillBecomeInvisible(evt);
        }

        public void popupMenuWillBecomeVisible(PopupMenuEvent evt)
        {
                this.jouter.itemJPopupMenuPopupMenuWillBecomeVisible(evt);
        }
    }

    public class WorkAreaJTreeJPanel_jAnon3 : MouseAdapter
    {
        public WorkAreaJTreeJPanel jouter;

        public this(WorkAreaJTreeJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.deleteJMenuItemMousePressed(evt);
        }
    }

    public class WorkAreaJTreeJPanel_jAnon4 : MouseAdapter
    {
        public WorkAreaJTreeJPanel jouter;

        public this(WorkAreaJTreeJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.copyJMenuItemMousePressed(evt);
        }
    }

    public class WorkAreaJTreeJPanel_jAnon5 : MouseAdapter
    {
        public WorkAreaJTreeJPanel jouter;

        public this(WorkAreaJTreeJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.rotateJMenuItemMousePressed(evt);
        }
    }

    public class WorkAreaJTreeJPanel_jAnon6 : MouseAdapter
    {
        public WorkAreaJTreeJPanel jouter;

        public this(WorkAreaJTreeJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.workAreaPropertiesJPanelMousePressed(evt);
        }
    }
}

