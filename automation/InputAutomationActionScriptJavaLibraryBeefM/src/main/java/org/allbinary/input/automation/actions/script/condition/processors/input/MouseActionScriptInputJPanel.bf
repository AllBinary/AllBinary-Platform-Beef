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

    public class MouseActionScriptInputJPanel : JPanel
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public MouseActionScriptInputInterface mouseActionScriptInputInterface;
        public JCheckBox button1JCheckBox;
        public JCheckBox button2JCheckBox;
        public JComboBox inputAutomationTypeJComboBox;
        public JLabel inputTypeJLabel;
        public JLabel jLabel1;
        public JLabel jLabel2;
        public JLabel jLabel3;
        public JLabel jLabel4;
        public JLabel jLabel5;
        public JLabel jLabel6;
        public JButton mouseActionJButton;
        public JDialog mouseActionJDialog;
        public JTextField mouseDelayJTextField;
        public JTextField mouseXJTextField;
        public JTextField mouseYJTextField;
        public JButton okJButton;
        public JLabel titleJLabel;

        public void jfields_MouseActionScriptInputJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(MouseActionScriptInputInterface mouseActionScriptInputInterface)
        {
            this.jfields_MouseActionScriptInputJPanel();
        this.logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().START), JR.str(mouseActionScriptInputInterface)), this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.mouseActionScriptInputInterface = mouseActionScriptInputInterface;
        DefaultComboBoxModel defaultComboBoxModel = new DefaultComboBoxModel();
        defaultComboBoxModel.addElement(TempInputRobotNames.LOW_NAME);
        defaultComboBoxModel.addElement(TempInputRobotNames.SYS_NAME);
        defaultComboBoxModel.addElement(InputRobot.NAME);
        this.inputAutomationTypeJComboBox.setModel(defaultComboBoxModel);
        this.set();
        }
    

        public void set()
        {
        ComboBoxModel inputTypeComboBoxModel = this.inputAutomationTypeJComboBox.getModel();
        inputTypeComboBoxModel.setSelectedItem(this.mouseActionScriptInputInterface.getInputRobotInterface().getName());
        if ((this.mouseActionScriptInputInterface.getButtonClicks() & InputEvent.BUTTON1_MASK) != 0)
        {
            this.button1JCheckBox.setSelected(true);
        }
        else
        {
            this.button1JCheckBox.setSelected(false);
        }
        if ((this.mouseActionScriptInputInterface.getButtonClicks() & InputEvent.BUTTON2_MASK) != 0)
        {
            this.button2JCheckBox.setSelected(true);
        }
        else
        {
            this.button2JCheckBox.setSelected(false);
        }
        this.mouseDelayJTextField.setText(JInteger.toString(this.mouseActionScriptInputInterface.getTime()));
        this.mouseXJTextField.setText(JInteger.toString(this.mouseActionScriptInputInterface.getPoint().x));
        this.mouseYJTextField.setText(JInteger.toString(this.mouseActionScriptInputInterface.getPoint().y));
        this.mouseActionScriptInputInterface.log();
        }
    

        public void updateInputType()
        {
        ComboBoxModel comboBoxModel = this.inputAutomationTypeJComboBox.getModel();
        String selectedItem = ((String)(Object)(comboBoxModel.getSelectedItem()));
        if (!(StringValidationUtil.getInstance().isEmpty(selectedItem)))
        {
            this.mouseActionScriptInputInterface.setInputRobotInterface(InputRobotFactory.getInstance().get(selectedItem));
        }
        }
    

        public void update()
        {
        this.updateInputType();
        this.mouseActionScriptInputInterface.setTime(JInteger.valueOf(this.mouseDelayJTextField.getText()));
        this.logUtil.putF(JR.cat("Button State: ", JR.str(this.mouseActionScriptInputInterface.getButtonClicks())), this, "update");
        if (this.button1JCheckBox.isSelected())
        {
            if ((this.mouseActionScriptInputInterface.getButtonClicks() & InputEvent.BUTTON1_MASK) == 0)
            {
                this.mouseActionScriptInputInterface.setButtonClicks(this.mouseActionScriptInputInterface.getButtonClicks() | InputEvent.BUTTON1_MASK);
                this.logUtil.putF(JR.cat("Button 1 Selected: ", JR.str(this.mouseActionScriptInputInterface.getButtonClicks())), this, "update");
            }
        }
        else
        {
            if ((this.mouseActionScriptInputInterface.getButtonClicks() & InputEvent.BUTTON1_MASK) != 0)
            {
                this.mouseActionScriptInputInterface.setButtonClicks(this.mouseActionScriptInputInterface.getButtonClicks() ^ InputEvent.BUTTON1_MASK);
                this.logUtil.putF(JR.cat("Button 1 Deselected: ", JR.str(this.mouseActionScriptInputInterface.getButtonClicks())), this, "update");
            }
        }
        if (this.button2JCheckBox.isSelected())
        {
            if ((this.mouseActionScriptInputInterface.getButtonClicks() & InputEvent.BUTTON2_MASK) == 0)
            {
                this.mouseActionScriptInputInterface.setButtonClicks(this.mouseActionScriptInputInterface.getButtonClicks() | InputEvent.BUTTON2_MASK);
                this.logUtil.putF(JR.cat("Button 2 Selected: ", JR.str(this.mouseActionScriptInputInterface.getButtonClicks())), this, "update");
            }
        }
        else
        {
            if ((this.mouseActionScriptInputInterface.getButtonClicks() & InputEvent.BUTTON2_MASK) != 0)
            {
                this.mouseActionScriptInputInterface.setButtonClicks(this.mouseActionScriptInputInterface.getButtonClicks() ^ InputEvent.BUTTON2_MASK);
                this.logUtil.putF(JR.cat("Button 2 Deselected: ", JR.str(this.mouseActionScriptInputInterface.getButtonClicks())), this, "update");
            }
        }
        String mouseXString = this.mouseXJTextField.getText();
        if ((!(StringValidationUtil.getInstance().isEmpty(mouseXString))) && StringValidationUtil.getInstance().isNumber(mouseXString))
        {
            this.mouseActionScriptInputInterface.getPoint().x = JInteger.parseInt(mouseXString);
        }
        String mouseYString = this.mouseYJTextField.getText();
        if ((!(StringValidationUtil.getInstance().isEmpty(mouseYString))) && StringValidationUtil.getInstance().isNumber(mouseYString))
        {
            this.mouseActionScriptInputInterface.getPoint().y = JInteger.parseInt(mouseYString);
        }
        this.mouseActionScriptInputInterface.log();
        }
    

        public virtual JDialog getMouseActionJDialog()
        {
        return this.mouseActionJDialog;
        }
    

        public virtual void setMouseActionJDialog(JDialog mouseActionJDialog)
        {
        this.mouseActionJDialog = mouseActionJDialog;
        }
    

        public void initComponents()
        {
        this.mouseActionJDialog = new JDialog();
        this.titleJLabel = new JLabel();
        this.okJButton = new JButton();
        this.jLabel2 = new JLabel();
        this.jLabel3 = new JLabel();
        this.button1JCheckBox = new JCheckBox();
        this.button2JCheckBox = new JCheckBox();
        this.jLabel4 = new JLabel();
        this.mouseXJTextField = new JTextField();
        this.jLabel5 = new JLabel();
        this.mouseYJTextField = new JTextField();
        this.inputTypeJLabel = new JLabel();
        this.inputAutomationTypeJComboBox = new JComboBox();
        this.jLabel6 = new JLabel();
        this.mouseDelayJTextField = new JTextField();
        this.mouseActionJButton = new JButton();
        this.jLabel1 = new JLabel();
        this.mouseActionJDialog.setMinimumSize(new Dimension(275, 185));
        this.titleJLabel.setText("Mouse Input Options");
        this.okJButton.setText("OK");
        this.okJButton.addActionListener(new MouseActionScriptInputJPanel_jAnon1(this));
        this.jLabel2.setText("Buttons:");
        this.jLabel3.setText("Move To:");
        this.button1JCheckBox.setText(CommonPhoneStrings.getInstance().ONE);
        this.button1JCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.button1JCheckBox.setMargin(new Insets(0, 0, 0, 0));
        this.button2JCheckBox.setText(CommonPhoneStrings.getInstance().TWO);
        this.button2JCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.button2JCheckBox.setMargin(new Insets(0, 0, 0, 0));
        this.button2JCheckBox.addActionListener(new MouseActionScriptInputJPanel_jAnon2(this));
        this.jLabel4.setText("x:");
        this.mouseXJTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.jLabel5.setText("y:");
        this.mouseYJTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.inputTypeJLabel.setText("Input Type:");
        this.jLabel6.setText("Delay:");
        this.mouseDelayJTextField.setText("100");
        GroupLayout mouseActionJDialogLayout = new GroupLayout(this.mouseActionJDialog.getContentPane());
        this.mouseActionJDialog.getContentPane().setLayout(mouseActionJDialogLayout);
        mouseActionJDialogLayout.setHorizontalGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(mouseActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.inputTypeJLabel).addGroup(GroupLayout.Alignment.TRAILING, mouseActionJDialogLayout.createSequentialGroup().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, mouseActionJDialogLayout.createSequentialGroup().addComponent(this.jLabel2).addGap(25, 25, 25)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jLabel3).addComponent(this.jLabel6)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED))).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.mouseDelayJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 154, JShort.MAX_VALUE).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(this.titleJLabel).addGap(45, 45, 45)).addGroup(GroupLayout.Alignment.TRAILING, mouseActionJDialogLayout.createSequentialGroup().addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.inputAutomationTypeJComboBox, 0, 154, JShort.MAX_VALUE)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(this.button1JCheckBox).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.button2JCheckBox)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.TRAILING).addGroup(mouseActionJDialogLayout.createSequentialGroup().addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.okJButton)).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(this.jLabel4).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 5, JShort.MAX_VALUE).addComponent(this.mouseXJTextField, GroupLayout.PREFERRED_SIZE, 59, GroupLayout.PREFERRED_SIZE))).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel5).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.mouseYJTextField, GroupLayout.DEFAULT_SIZE, 62, JShort.MAX_VALUE))))).addContainerGap()));
        mouseActionJDialogLayout.setVerticalGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(mouseActionJDialogLayout.createSequentialGroup().addComponent(this.titleJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.inputTypeJLabel).addComponent(this.inputAutomationTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jLabel2, GroupLayout.PREFERRED_SIZE, 15, GroupLayout.PREFERRED_SIZE).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.button1JCheckBox).addComponent(this.button2JCheckBox))).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel6).addComponent(this.mouseDelayJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(mouseActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel3).addComponent(this.jLabel4).addComponent(this.jLabel5).addComponent(this.mouseYJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.mouseXJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).addComponent(this.okJButton).addContainerGap()));
        this.setMinimumSize(new Dimension(100, 0));
        this.mouseActionJButton.setText("Edit");
        this.mouseActionJButton.addActionListener(new MouseActionScriptInputJPanel_jAnon3(this));
        this.jLabel1.setText("Mouse:");
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 36, JShort.MAX_VALUE).addComponent(this.mouseActionJButton)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.mouseActionJButton)));
        }
    

        public void button2JCheckBoxActionPerformed(ActionEvent evt)
        {
        }
    

        public void okJButtonActionPerformed(ActionEvent evt)
        {
        {
            this.update();
            this.getMouseActionJDialog().setVisible(false);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "okButtonActionPerformed", e);
        }
        }
    

        public void mouseActionJButtonActionPerformed(ActionEvent evt)
        {
        this.getMouseActionJDialog().setVisible(true);
        }
    }

    public class MouseActionScriptInputJPanel_jAnon1 : ActionListener
    {
        public MouseActionScriptInputJPanel jouter;

        public this(MouseActionScriptInputJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.okJButtonActionPerformed(evt);
        }
    }

    public class MouseActionScriptInputJPanel_jAnon2 : ActionListener
    {
        public MouseActionScriptInputJPanel jouter;

        public this(MouseActionScriptInputJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.button2JCheckBoxActionPerformed(evt);
        }
    }

    public class MouseActionScriptInputJPanel_jAnon3 : ActionListener
    {
        public MouseActionScriptInputJPanel jouter;

        public this(MouseActionScriptInputJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.mouseActionJButtonActionPerformed(evt);
        }
    }
}

