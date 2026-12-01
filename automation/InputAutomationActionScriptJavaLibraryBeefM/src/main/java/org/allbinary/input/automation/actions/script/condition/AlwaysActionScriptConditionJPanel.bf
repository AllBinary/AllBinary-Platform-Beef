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

    public class AlwaysActionScriptConditionJPanel : JPanel
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public AlwaysActionScriptConditionInterface alwaysActionScriptConditionInterface;
        public JButton alwaysActionJButton;
        public JDialog alwaysActionJDialog;
        public JComboBox alwaysJComboBox;
        public JLabel jLabel1;
        public JLabel jLabel2;
        public JButton okJButton;
        public JLabel titleJLabel;

        public void jfields_AlwaysActionScriptConditionJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(AlwaysActionScriptConditionInterface alwaysActionScriptConditionInterface)
        {
            this.jfields_AlwaysActionScriptConditionJPanel();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.alwaysActionScriptConditionInterface = alwaysActionScriptConditionInterface;
        this.set();
        }
    

        public void set()
        {
        if (this.alwaysActionScriptConditionInterface.isIsOn())
        {
            this.alwaysJComboBox.setSelectedIndex(0);
        }
        else
        {
            this.alwaysJComboBox.setSelectedIndex(1);
        }
        this.alwaysActionScriptConditionInterface.log();
        }
    

        public void update()
        {
        if (this.alwaysJComboBox.getSelectedIndex() == 0)
        {
            this.alwaysActionScriptConditionInterface.setIsOn(true);
        }
        else
        {
            this.alwaysActionScriptConditionInterface.setIsOn(false);
        }
        this.alwaysActionScriptConditionInterface.log();
        }
    

        public virtual JDialog getAlwaysActionJDialog()
        {
        return this.alwaysActionJDialog;
        }
    

        public virtual void setAlwaysActionJDialog(JDialog alwaysActionJDialog)
        {
        this.alwaysActionJDialog = alwaysActionJDialog;
        }
    

        public void initComponents()
        {
        this.alwaysActionJDialog = new JDialog();
        this.titleJLabel = new JLabel();
        this.okJButton = new JButton();
        this.jLabel2 = new JLabel();
        this.alwaysJComboBox = new JComboBox();
        this.alwaysActionJButton = new JButton();
        this.jLabel1 = new JLabel();
        this.alwaysActionJDialog.setMinimumSize(new Dimension(250, 150));
        this.titleJLabel.setText("Always Condition Options");
        this.okJButton.setText("OK");
        this.okJButton.addActionListener(new AlwaysActionScriptConditionJPanel_jAnon1(this));
        this.jLabel2.setText("On:");
        this.alwaysJComboBox.setModel(new DefaultComboBoxModel(new String[] ("true", "false")));
        GroupLayout alwaysActionJDialogLayout = new GroupLayout(this.alwaysActionJDialog.getContentPane());
        this.alwaysActionJDialog.getContentPane().setLayout(alwaysActionJDialogLayout);
        alwaysActionJDialogLayout.setHorizontalGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addGap(47, 47, 47).addGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addGroup(GroupLayout.Alignment.TRAILING, alwaysActionJDialogLayout.createSequentialGroup().addComponent(this.jLabel2).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).addComponent(this.alwaysJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addComponent(this.titleJLabel))).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addGap(79, 79, 79).addComponent(this.okJButton))).addContainerGap(45, JShort.MAX_VALUE)));
        alwaysActionJDialogLayout.setVerticalGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(alwaysActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.titleJLabel).addGap(20, 20, 20).addGroup(alwaysActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.alwaysJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel2)).addGap(15, 15, 15).addComponent(this.okJButton).addContainerGap()));
        this.setMinimumSize(new Dimension(100, 0));
        this.alwaysActionJButton.setText("Edit");
        this.alwaysActionJButton.addActionListener(new AlwaysActionScriptConditionJPanel_jAnon2(this));
        this.jLabel1.setText("Always:");
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 33, JShort.MAX_VALUE).addComponent(this.alwaysActionJButton)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.alwaysActionJButton)));
        }
    

        public void okJButtonActionPerformed(ActionEvent evt)
        {
        this.update();
        this.getAlwaysActionJDialog().setVisible(false);
        }
    

        public void alwaysActionJButtonActionPerformed(ActionEvent evt)
        {
        this.getAlwaysActionJDialog().setVisible(true);
        }
    }

    public class AlwaysActionScriptConditionJPanel_jAnon1 : ActionListener
    {
        public AlwaysActionScriptConditionJPanel jouter;

        public this(AlwaysActionScriptConditionJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.okJButtonActionPerformed(evt);
        }
    }

    public class AlwaysActionScriptConditionJPanel_jAnon2 : ActionListener
    {
        public AlwaysActionScriptConditionJPanel jouter;

        public this(AlwaysActionScriptConditionJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.alwaysActionJButtonActionPerformed(evt);
        }
    }
}

