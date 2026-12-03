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

    public class GenericProfileActionScriptJPanel : JPanel, JTreeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public DefaultMutableTreeNode defaultMutableTreeNode;
        public GenericProfileActionScript genericProfileActionScript;
        public JTree actionScriptJTree;
        public JScrollPane jScrollPane1;

        public void jfields_GenericProfileActionScriptJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.defaultMutableTreeNode = new DefaultMutableTreeNode("Root");
        }
    

        public this()
        {
            this.jfields_GenericProfileActionScriptJPanel();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        }
    

        public virtual void updateJTree()
        {
        DefaultTreeModel defaultTreeModel = new DefaultTreeModel(this.getGenericProfileActionScript());
        this.getActionScriptJTree().setModel(defaultTreeModel);
        this.repaint();
        this.logUtil.putF("Updated UI", this, "updateJTree");
        }
    

        public virtual GenericProfileActionScript getGenericProfileActionScript()
        {
        return this.genericProfileActionScript;
        }
    

        public virtual void setGenericProfileActionScript(GenericProfileActionScript genericProfileActionScript)
        {
        this.genericProfileActionScript = genericProfileActionScript;
        }
    

        public virtual JTree getActionScriptJTree()
        {
        return this.actionScriptJTree;
        }
    

        public virtual void setActionScriptJTree(JTree actionScriptJTree)
        {
        this.actionScriptJTree = actionScriptJTree;
        }
    

        public void initComponents()
        {
        this.jScrollPane1 = new JScrollPane();
        this.actionScriptJTree = new JTree();
        this.setLayout(new GridLayout(1, 0));
        this.actionScriptJTree.setPreferredSize(new Dimension(500, 500));
        this.actionScriptJTree.addMouseListener(new GenericProfileActionScriptJPanel_jAnon1(this));
        this.jScrollPane1.setViewportView(this.actionScriptJTree);
        this.add(this.jScrollPane1);
        }
    

        public void actionScriptJTreeMouseReleased(MouseEvent evt)
        {
        int32 button = evt.getButton();
        if (button == MouseEvent.BUTTON3)
        {
            TreePath treePath = this.getActionScriptJTree().getSelectionPath();
            if (treePath != null)
            {
                Object anyType = treePath.getLastPathComponent();
                if ((anyType is CustomTreeNodeInterface))
                {
                    CustomTreeNodeInterface customTreeNodeInterface = ((CustomTreeNodeInterface)(Object)(anyType));
                    JPopupMenu jPopupMenu = customTreeNodeInterface.getJPopupMenu();
                    jPopupMenu.show(((JComponent)(Object)(evt.getSource())), evt.getX(), evt.getY());
                }
            }
        }
        }
    

        public void actionScriptJTreeMouseClicked(MouseEvent evt)
        {
        }
    }

    public class GenericProfileActionScriptJPanel_jAnon1 : MouseAdapter
    {
        public GenericProfileActionScriptJPanel jouter;

        public this(GenericProfileActionScriptJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mouseClicked(MouseEvent evt)
        {
                this.jouter.actionScriptJTreeMouseClicked(evt);
        }

        public void mouseReleased(MouseEvent evt)
        {
                this.jouter.actionScriptJTreeMouseReleased(evt);
        }
    }
}

