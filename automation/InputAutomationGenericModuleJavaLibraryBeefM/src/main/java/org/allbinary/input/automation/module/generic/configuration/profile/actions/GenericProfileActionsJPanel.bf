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

    public class GenericProfileActionsJPanel : JPanel
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public GenericProfileActions genericProfileActions;
        public GenericProfileActionJPanel genericProfileActionJPanel;
        public JPanel blankGenericProfileActionJPanel;
        public JButton deleteActionJButton;
        public JList genericProfileActionsJList;
        public JPanel genericProfileActionsJPanel;
        public JScrollPane genericProfileActionsJScrollPane;
        public JButton newActionJButton;
        public JDialog newProfileActionJDialog;
        public JLabel newProfileActionJLabel;
        public JTextField newProfileActionJTextField;
        public JButton okNewProfileActionJButton;
        public JButton saveJButton;

        public void jfields_GenericProfileActionsJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_GenericProfileActionsJPanel();
        this.initComponents();
        }
    

        public void initComponents()
        {
        this.newProfileActionJDialog = new JDialog();
        this.newProfileActionJLabel = new JLabel();
        this.okNewProfileActionJButton = new JButton();
        this.newProfileActionJTextField = new JTextField();
        this.genericProfileActionsJPanel = new JPanel();
        this.genericProfileActionsJScrollPane = new JScrollPane();
        this.genericProfileActionsJList = new JList();
        this.newActionJButton = new JButton();
        this.deleteActionJButton = new JButton();
        this.saveJButton = new JButton();
        this.blankGenericProfileActionJPanel = new JPanel();
        this.newProfileActionJDialog.setMinimumSize(new Dimension(250, 150));
        this.newProfileActionJDialog.setResizable(false);
        this.newProfileActionJLabel.setText("New Action Name");
        this.okNewProfileActionJButton.setText("Ok");
        this.okNewProfileActionJButton.addActionListener(new GenericProfileActionsJPanel_jAnon1(this));
        GroupLayout newProfileActionJDialogLayout = new GroupLayout(this.newProfileActionJDialog.getContentPane());
        this.newProfileActionJDialog.getContentPane().setLayout(newProfileActionJDialogLayout);
        newProfileActionJDialogLayout.setHorizontalGroup(newProfileActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGroup(newProfileActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGap(93, 93, 93).addComponent(this.okNewProfileActionJButton)).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGap(75, 75, 75).addComponent(this.newProfileActionJLabel)).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGap(29, 29, 29).addComponent(this.newProfileActionJTextField, GroupLayout.PREFERRED_SIZE, 178, GroupLayout.PREFERRED_SIZE))).addContainerGap(34, JShort.MAX_VALUE)));
        newProfileActionJDialogLayout.setVerticalGroup(newProfileActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, newProfileActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.newProfileActionJLabel).addGap(21, 21, 21).addComponent(this.newProfileActionJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 20, JShort.MAX_VALUE).addComponent(this.okNewProfileActionJButton).addContainerGap()));
        this.genericProfileActionsJPanel.setPreferredSize(new Dimension(10000, 10000));
        this.genericProfileActionsJList.addListSelectionListener(new GenericProfileActionsJPanel_jAnon2(this));
        this.genericProfileActionsJScrollPane.setViewportView(this.genericProfileActionsJList);
        this.newActionJButton.setText("New");
        this.newActionJButton.addActionListener(new GenericProfileActionsJPanel_jAnon3(this));
        this.deleteActionJButton.setText("Delete");
        this.deleteActionJButton.addActionListener(new GenericProfileActionsJPanel_jAnon4(this));
        this.saveJButton.setText("Save");
        this.saveJButton.addActionListener(new GenericProfileActionsJPanel_jAnon5(this));
        this.blankGenericProfileActionJPanel.setMinimumSize(new Dimension(500, 300));
        GroupLayout blankGenericProfileActionJPanelLayout = new GroupLayout(this.blankGenericProfileActionJPanel);
        this.blankGenericProfileActionJPanel.setLayout(blankGenericProfileActionJPanelLayout);
        blankGenericProfileActionJPanelLayout.setHorizontalGroup(blankGenericProfileActionJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 500, JShort.MAX_VALUE));
        blankGenericProfileActionJPanelLayout.setVerticalGroup(blankGenericProfileActionJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 296, JShort.MAX_VALUE));
        GroupLayout genericProfileActionsJPanelLayout = new GroupLayout(this.genericProfileActionsJPanel);
        this.genericProfileActionsJPanel.setLayout(genericProfileActionsJPanelLayout);
        genericProfileActionsJPanelLayout.setHorizontalGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(genericProfileActionsJPanelLayout.createSequentialGroup().addComponent(this.genericProfileActionsJScrollPane, GroupLayout.PREFERRED_SIZE, 95, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.blankGenericProfileActionJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)).addGroup(genericProfileActionsJPanelLayout.createSequentialGroup().addComponent(this.newActionJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.deleteActionJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.saveJButton).addContainerGap()));
        genericProfileActionsJPanelLayout.setVerticalGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(genericProfileActionsJPanelLayout.createSequentialGroup().addGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.newActionJButton).addComponent(this.deleteActionJButton).addComponent(this.saveJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addComponent(this.blankGenericProfileActionJPanel, 0, 296, JShort.MAX_VALUE).addComponent(this.genericProfileActionsJScrollPane, GroupLayout.DEFAULT_SIZE, 296, JShort.MAX_VALUE)).addContainerGap(GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)));
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, 596, GroupLayout.PREFERRED_SIZE).addContainerGap(GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, 336, GroupLayout.PREFERRED_SIZE));
        }
    

        public virtual void setModel()
        {
        DefaultListModelHelper defaultListModelHelper = this.getGenericProfileActions().getDefaultListModelHelper();
        if (defaultListModelHelper.getListModel().getSize() > 0)
        {
            this.genericProfileActionsJList.setModel(defaultListModelHelper.getListModel());
        }
        }
    

        public void saveJButtonActionPerformed(ActionEvent evt)
        {
        {
            this.getGenericProfileActions().save();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "saveJButtonActionPerformed", e);
        }
        }
    

        public void updateProfileActionUI(String profileActionNameString)
        {
        this.blankGenericProfileActionJPanel.removeAll();
        if (profileActionNameString != null)
        {
            GenericProfileAction genericProfileAction = this.getGenericProfileActions().getAction(profileActionNameString);
            this.setGenericProfileActionJPanel(new GenericProfileActionJPanel());
            this.getGenericProfileActionJPanel().setGenericProfileAction(genericProfileAction);
            this.getGenericProfileActionJPanel().updateProfileActionUI();
            GroupLayout layout = ((GroupLayout)(Object)(this.blankGenericProfileActionJPanel.getLayout()));
            layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 395, JShort.MAX_VALUE).addComponent(this.getGenericProfileActionJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE));
            layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 256, JShort.MAX_VALUE).addComponent(this.getGenericProfileActionJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE));
            this.logUtil.putF("Setting Configuration Profile Actions JPanel", this, "genericProfileActionsJListValueChanged");
        }
        }
    

        public void genericProfileActionsJListValueChanged(ListSelectionEvent evt)
        {
        {
            String profileActionNameString = ((String)(Object)(this.genericProfileActionsJList.getSelectedValue()));
            this.updateProfileActionUI(profileActionNameString);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "genericProfileActionsJListValueChanged", e);
        }
        }
    

        public void okNewProfileActionJButtonActionPerformed(ActionEvent evt)
        {
        {
            String newActionName = this.newProfileActionJTextField.getText();
            this.getGenericProfileActions().add(newActionName);
            this.setModel();
            this.genericProfileActionsJList.setSelectedValue(newActionName, true);
            this.newProfileActionJDialog.setVisible(false);
            this.updateProfileActionUI(newActionName);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "okNewProfileActionJButtonActionPerformed", e);
        }
        }
    

        public void deleteActionJButtonActionPerformed(ActionEvent evt)
        {
        {
            Object[] anyType = this.genericProfileActionsJList.getSelectedValues();
            for (int32 index = 0; index < ((int32)anyType.Count); index++)
            {
                String nextSelectedValueString = ((String)(Object)(anyType[index]));
                this.getGenericProfileActions().remove(nextSelectedValueString);
            }
            this.selectFirstElement();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "deleteActionJButtonActionPerformed", e);
        }
        }
    

        public virtual void selectFirstElement()
        {
        this.setModel();
        if (this.genericProfileActionsJList.getModel().getSize() > 0)
        {
            this.genericProfileActionsJList.setSelectedValue(this.genericProfileActionsJList.getModel().getElementAt(0), true);
            this.updateProfileActionUI(((String)(Object)(this.genericProfileActionsJList.getModel().getElementAt(0))));
        }
        else
        {
            this.blankGenericProfileActionJPanel.removeAll();
            this.blankGenericProfileActionJPanel.repaint();
        }
        }
    

        public virtual GenericProfileActionJPanel getGenericProfileActionJPanel()
        {
        return this.genericProfileActionJPanel;
        }
    

        public virtual void setGenericProfileActionJPanel(GenericProfileActionJPanel genericProfileActionJPanel)
        {
        this.genericProfileActionJPanel = genericProfileActionJPanel;
        }
    

        public virtual GenericProfileActions getGenericProfileActions()
        {
        return this.genericProfileActions;
        }
    

        public virtual void setGenericProfileActions(GenericProfileActions genericProfileActions)
        {
        this.genericProfileActions = genericProfileActions;
        }
    

        public void newActionJButtonActionPerformed(ActionEvent evt)
        {
        this.newProfileActionJDialog.setVisible(true);
        }
    }

    public class GenericProfileActionsJPanel_jAnon1 : ActionListener
    {
        public GenericProfileActionsJPanel jouter;

        public this(GenericProfileActionsJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.okNewProfileActionJButtonActionPerformed(evt);
        }
    }

    public class GenericProfileActionsJPanel_jAnon2 : ListSelectionListener
    {
        public GenericProfileActionsJPanel jouter;

        public this(GenericProfileActionsJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void valueChanged(ListSelectionEvent evt)
        {
                this.jouter.genericProfileActionsJListValueChanged(evt);
        }
    }

    public class GenericProfileActionsJPanel_jAnon3 : ActionListener
    {
        public GenericProfileActionsJPanel jouter;

        public this(GenericProfileActionsJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.newActionJButtonActionPerformed(evt);
        }
    }

    public class GenericProfileActionsJPanel_jAnon4 : ActionListener
    {
        public GenericProfileActionsJPanel jouter;

        public this(GenericProfileActionsJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.deleteActionJButtonActionPerformed(evt);
        }
    }

    public class GenericProfileActionsJPanel_jAnon5 : ActionListener
    {
        public GenericProfileActionsJPanel jouter;

        public this(GenericProfileActionsJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.saveJButtonActionPerformed(evt);
        }
    }
}

