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

    public class GenericProfileActionJPanel : JPanel
    {
        public LogUtil logUtil;
        public GenericProfileAction genericProfileAction;
        public GenericProfileActionScriptJPanel genericProfileActionScriptJPanel;
        public JPanel blankProfileActionScriptJPanel;
        public JScrollPane genericProfileActionScriptJScrollPane;
        public JLabel ifJLabel;
        public JButton newAlwaysJButton;
        public JButton newColorAtJButton;
        public JButton newTimeIntervalJButton;

        public void jfields_GenericProfileActionJPanel()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_GenericProfileActionJPanel();
        this.initComponents();
        }
    

        public virtual void updateProfileActionUI()
        {
        this.blankProfileActionScriptJPanel.removeAll();
        GenericProfileActionScriptJPanel genericProfileActionScriptJPanel = new GenericProfileActionScriptJPanel();
        JTreeInterfaceFactory.getInstance().set(genericProfileActionScriptJPanel);
        this.setGenericProfileActionScriptJPanel(genericProfileActionScriptJPanel);
        this.getGenericProfileActionScriptJPanel().setGenericProfileActionScript(this.getGenericProfileAction().getGenericProfileActionScript());
        this.getGenericProfileActionScriptJPanel().updateJTree();
        GroupLayout layout = ((GroupLayout)(Object)(this.blankProfileActionScriptJPanel.getLayout()));
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 395, JShort.MAX_VALUE).addComponent(this.getGenericProfileActionScriptJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 256, JShort.MAX_VALUE).addComponent(this.getGenericProfileActionScriptJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE));
        this.logUtil.putF("Updated UI", this, "updateUI");
        }
    

        public virtual GenericProfileAction getGenericProfileAction()
        {
        return this.genericProfileAction;
        }
    

        public virtual void setGenericProfileAction(GenericProfileAction genericProfileAction)
        {
        this.genericProfileAction = genericProfileAction;
        }
    

        public virtual GenericProfileActionScriptJPanel getGenericProfileActionScriptJPanel()
        {
        return this.genericProfileActionScriptJPanel;
        }
    

        public virtual void setGenericProfileActionScriptJPanel(GenericProfileActionScriptJPanel genericProfileActionScriptJPanel)
        {
        this.genericProfileActionScriptJPanel = genericProfileActionScriptJPanel;
        }
    

        public void initComponents()
        {
        this.genericProfileActionScriptJScrollPane = new JScrollPane();
        this.blankProfileActionScriptJPanel = new JPanel();
        this.ifJLabel = new JLabel();
        this.newColorAtJButton = new JButton();
        this.newTimeIntervalJButton = new JButton();
        this.newAlwaysJButton = new JButton();
        this.setMinimumSize(new Dimension(440, 275));
        this.setPreferredSize(new Dimension(440, 275));
        this.genericProfileActionScriptJScrollPane.setPreferredSize(new Dimension(474, 270));
        this.blankProfileActionScriptJPanel.setMinimumSize(new Dimension(400, 200));
        GroupLayout blankProfileActionScriptJPanelLayout = new GroupLayout(this.blankProfileActionScriptJPanel);
        this.blankProfileActionScriptJPanel.setLayout(blankProfileActionScriptJPanelLayout);
        blankProfileActionScriptJPanelLayout.setHorizontalGroup(blankProfileActionScriptJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 9996, JShort.MAX_VALUE));
        blankProfileActionScriptJPanelLayout.setVerticalGroup(blankProfileActionScriptJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 9967, JShort.MAX_VALUE));
        this.genericProfileActionScriptJScrollPane.setViewportView(this.blankProfileActionScriptJPanel);
        this.ifJLabel.setText("Conditions:");
        this.newColorAtJButton.setText("Color Range At");
        this.newColorAtJButton.addActionListener(new GenericProfileActionJPanel_jAnon1(this));
        this.newTimeIntervalJButton.setText("Time Interval");
        this.newTimeIntervalJButton.addActionListener(new GenericProfileActionJPanel_jAnon2(this));
        this.newAlwaysJButton.setText("Always On/Off");
        this.newAlwaysJButton.addActionListener(new GenericProfileActionJPanel_jAnon3(this));
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.ifJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.newColorAtJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.newTimeIntervalJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.newAlwaysJButton).addContainerGap(61, JShort.MAX_VALUE)).addComponent(this.genericProfileActionScriptJScrollPane, GroupLayout.DEFAULT_SIZE, 440, JShort.MAX_VALUE));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.ifJLabel, GroupLayout.PREFERRED_SIZE, 14, GroupLayout.PREFERRED_SIZE).addComponent(this.newColorAtJButton).addComponent(this.newTimeIntervalJButton).addComponent(this.newAlwaysJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.genericProfileActionScriptJScrollPane, GroupLayout.DEFAULT_SIZE, 246, JShort.MAX_VALUE)));
        }
    

        public void newTimeIntervalJButtonActionPerformed(ActionEvent evt)
        {
        this.logUtil.putF("New Time Interval Action Condition", this, "newTimeIntervalJButtonActionPerformed");
        this.getGenericProfileAction().getGenericProfileActionScript().addCondition(((ProfileActionScriptConditionInterface)(Object)(new TimeIntervalActionScriptCondition())));
        this.updateProfileActionUI();
        }
    

        public void newAlwaysJButtonActionPerformed(ActionEvent evt)
        {
        this.logUtil.putF("New EveryTime Action Condition", this, "newEveryTimeJButtonActionPerformed");
        this.getGenericProfileAction().getGenericProfileActionScript().addCondition(((ProfileActionScriptConditionInterface)(Object)(new AlwaysActionScriptCondition())));
        this.updateProfileActionUI();
        }
    

        public void newColorAtJButtonActionPerformed(ActionEvent evt)
        {
        this.logUtil.putF("New Color At Action Condition", this, "newColorAtJButtonActionPerformed");
        this.getGenericProfileAction().getGenericProfileActionScript().addCondition(((ProfileActionScriptConditionInterface)(Object)(new ColorAtActionScriptCondition())));
        this.updateProfileActionUI();
        }
    }

    public class GenericProfileActionJPanel_jAnon1 : ActionListener
    {
        public GenericProfileActionJPanel jouter;

        public this(GenericProfileActionJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.newColorAtJButtonActionPerformed(evt);
        }
    }

    public class GenericProfileActionJPanel_jAnon2 : ActionListener
    {
        public GenericProfileActionJPanel jouter;

        public this(GenericProfileActionJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.newTimeIntervalJButtonActionPerformed(evt);
        }
    }

    public class GenericProfileActionJPanel_jAnon3 : ActionListener
    {
        public GenericProfileActionJPanel jouter;

        public this(GenericProfileActionJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.newAlwaysJButtonActionPerformed(evt);
        }
    }
}

