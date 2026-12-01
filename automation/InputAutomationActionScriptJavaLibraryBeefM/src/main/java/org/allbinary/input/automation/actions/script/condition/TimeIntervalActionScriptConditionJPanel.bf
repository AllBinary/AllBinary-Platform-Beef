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

    public class TimeIntervalActionScriptConditionJPanel : JPanel
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public TimeIntervalActionScriptConditionInterface timeIntervalActionScriptConditionInterface;
        public JLabel jLabel1;
        public JLabel jLabel2;
        public JButton okJButton;
        public JButton timeIntervalActionJButton;
        public JDialog timeIntervalActionJDialog;
        public JTextField timeIntervalJTextField;
        public JLabel titleJLabel;

        public void jfields_TimeIntervalActionScriptConditionJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(TimeIntervalActionScriptConditionInterface timeIntervalActionScriptConditionInterface)
        {
            this.jfields_TimeIntervalActionScriptConditionJPanel();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.timeIntervalActionScriptConditionInterface = timeIntervalActionScriptConditionInterface;
        this.set();
        }
    

        public void set()
        {
        this.getTimeIntervalJTextField().setText(JInteger.toString(this.timeIntervalActionScriptConditionInterface.getTimeDelayHelper().delay));
        this.timeIntervalActionScriptConditionInterface.log();
        }
    

        public void update()
        {
        this.timeIntervalActionScriptConditionInterface.getTimeDelayHelper().delay = JInteger.valueOf(this.getTimeIntervalJTextField().getText());
        this.timeIntervalActionScriptConditionInterface.log();
        }
    

        public virtual JTextField getTimeIntervalJTextField()
        {
        return this.timeIntervalJTextField;
        }
    

        public virtual void setTimeIntervalJTextField(JTextField timeIntervalJTextField)
        {
        this.timeIntervalJTextField = timeIntervalJTextField;
        }
    

        public virtual JDialog getTimeIntervalActionJDialog()
        {
        return this.timeIntervalActionJDialog;
        }
    

        public virtual void setTimeIntervalActionJDialog(JDialog timeIntervalActionJDialog)
        {
        this.timeIntervalActionJDialog = timeIntervalActionJDialog;
        }
    

        public void initComponents()
        {
        this.timeIntervalActionJDialog = new JDialog();
        this.titleJLabel = new JLabel();
        this.okJButton = new JButton();
        this.jLabel2 = new JLabel();
        this.timeIntervalJTextField = new JTextField();
        this.timeIntervalActionJButton = new JButton();
        this.jLabel1 = new JLabel();
        this.timeIntervalActionJDialog.setMinimumSize(new Dimension(250, 150));
        this.titleJLabel.setText("Time Interval Condition Options");
        this.okJButton.setText("OK");
        this.okJButton.addActionListener(new TimeIntervalActionScriptConditionJPanel_jAnon1(this));
        this.jLabel2.setText("Time (ms):");
        GroupLayout timeIntervalActionJDialogLayout = new GroupLayout(this.timeIntervalActionJDialog.getContentPane());
        this.timeIntervalActionJDialog.getContentPane().setLayout(timeIntervalActionJDialogLayout);
        timeIntervalActionJDialogLayout.setHorizontalGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(timeIntervalActionJDialogLayout.createSequentialGroup().addGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.TRAILING).addGroup(GroupLayout.Alignment.LEADING, timeIntervalActionJDialogLayout.createSequentialGroup().addGap(82, 82, 82).addComponent(this.okJButton)).addGroup(GroupLayout.Alignment.LEADING, timeIntervalActionJDialogLayout.createSequentialGroup().addGap(32, 32, 32).addGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(timeIntervalActionJDialogLayout.createSequentialGroup().addComponent(this.jLabel2).addGap(16, 16, 16).addComponent(this.timeIntervalJTextField, GroupLayout.DEFAULT_SIZE, 85, JShort.MAX_VALUE)).addComponent(this.titleJLabel)))).addContainerGap(36, JShort.MAX_VALUE)));
        timeIntervalActionJDialogLayout.setVerticalGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(timeIntervalActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.titleJLabel).addGap(20, 20, 20).addGroup(timeIntervalActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel2).addComponent(this.timeIntervalJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addGap(15, 15, 15).addComponent(this.okJButton).addContainerGap()));
        this.setMinimumSize(new Dimension(100, 0));
        this.timeIntervalActionJButton.setText("Edit");
        this.timeIntervalActionJButton.addActionListener(new TimeIntervalActionScriptConditionJPanel_jAnon2(this));
        this.jLabel1.setText("Time Interval:");
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).addComponent(this.timeIntervalActionJButton)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.timeIntervalActionJButton)));
        }
    

        public void okJButtonActionPerformed(ActionEvent evt)
        {
        this.update();
        this.getTimeIntervalActionJDialog().setVisible(false);
        }
    

        public void timeIntervalActionJButtonActionPerformed(ActionEvent evt)
        {
        this.getTimeIntervalActionJDialog().setVisible(true);
        }
    }

    public class TimeIntervalActionScriptConditionJPanel_jAnon1 : ActionListener
    {
        public TimeIntervalActionScriptConditionJPanel jouter;

        public this(TimeIntervalActionScriptConditionJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.okJButtonActionPerformed(evt);
        }
    }

    public class TimeIntervalActionScriptConditionJPanel_jAnon2 : ActionListener
    {
        public TimeIntervalActionScriptConditionJPanel jouter;

        public this(TimeIntervalActionScriptConditionJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.timeIntervalActionJButtonActionPerformed(evt);
        }
    }
}

