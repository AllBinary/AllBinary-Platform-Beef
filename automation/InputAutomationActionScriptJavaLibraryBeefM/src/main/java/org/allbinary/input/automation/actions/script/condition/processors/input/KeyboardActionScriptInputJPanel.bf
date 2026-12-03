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

    public class KeyboardActionScriptInputJPanel : JPanel
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public KeyboardActionScriptInputInterface keyActionScriptInputInterface;
        public JLabel addKeyJLabel;
        public JLabel delayBetweenJLabel;
        public JTextField delayJTextField;
        public JLabel holdTimeJLabel;
        public JComboBox inputAutomationTypeJComboBox;
        public JLabel inputTypeJLabel;
        public JLabel jLabel1;
        public JPanel jPanel1;
        public JButton keyActionJButton;
        public JDialog keyActionJDialog;
        public JComboBox keyIntegerJComboBox;
        public JComboBox keyNameJComboBox;
        public JRadioButton normalJRadioButton;
        public JButton okJButton;
        public JRadioButton pressJRadioButton;
        public JRadioButton releaseJRadioButton;
        public JRadioButton sequenceJRadioButton;
        public JRadioButton simultaneousJRadioButton;
        public JLabel testJLabel;
        public JTextField textJTextField;
        public JTextField timeJTextField;
        public JLabel titleJLabel;

        public void jfields_KeyboardActionScriptInputJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(KeyboardActionScriptInputInterface keyActionScriptInputInterface)
        {
            this.jfields_KeyboardActionScriptInputJPanel();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.keyActionScriptInputInterface = keyActionScriptInputInterface;
        DefaultComboBoxModel defaultComboBoxModel = new DefaultComboBoxModel();
        defaultComboBoxModel.addElement(TempInputRobotNames.DX_NAME);
        defaultComboBoxModel.addElement(InputRobot.NAME);
        this.inputAutomationTypeJComboBox.setModel(defaultComboBoxModel);
        this.keyNameJComboBox.setModel(KeyNameDefaultComboBoxModelFactory.getInstance());
        this.keyIntegerJComboBox.setModel(KeyCharDefaultComboBoxModelFactory.getInstance());
        if (this.keyActionScriptInputInterface.isNormal())
        {
            this.normalJRadioButton.setSelected(true);
            this.pressJRadioButton.setSelected(false);
            this.releaseJRadioButton.setSelected(false);
        }
        else if (this.keyActionScriptInputInterface.isPress())
        {
            this.normalJRadioButton.setSelected(false);
            this.pressJRadioButton.setSelected(true);
            this.releaseJRadioButton.setSelected(false);
        }
        else if (this.keyActionScriptInputInterface.isRelease())
        {
            this.normalJRadioButton.setSelected(false);
            this.pressJRadioButton.setSelected(false);
            this.releaseJRadioButton.setSelected(true);
        }
        this.set();
        }
    

        public void set()
        {
        ComboBoxModel inputTypeComboBoxModel = this.inputAutomationTypeJComboBox.getModel();
        inputTypeComboBoxModel.setSelectedItem(this.keyActionScriptInputInterface.getInputRobotInterface().getName());
        this.textJTextField.setText(this.keyActionScriptInputInterface.getText());
        this.delayJTextField.setText(JInteger.toString(this.keyActionScriptInputInterface.getDelayBetweenKeys()));
        this.timeJTextField.setText(JInteger.toString(this.keyActionScriptInputInterface.getTime()));
        this.keyActionScriptInputInterface.log();
        }
    

        public void updateInputType()
        {
        ComboBoxModel comboBoxModel = this.inputAutomationTypeJComboBox.getModel();
        String selectedItem = ((String)(Object)(comboBoxModel.getSelectedItem()));
        if (!(StringValidationUtil.getInstance().isEmpty(selectedItem)))
        {
            this.keyActionScriptInputInterface.setInputRobotInterface(InputRobotFactory.getInstance().get(selectedItem));
        }
        }
    

        public Object getSelectedKey()
        {
        ComboBoxModel comboBoxModel = this.keyNameJComboBox.getModel();
        String selectedItem = ((String)(Object)(comboBoxModel.getSelectedItem()));
        if (!(StringValidationUtil.getInstance().isEmpty(selectedItem)))
        {
            return ((Object)(KeySingletonFactory.getHashtable().get(selectedItem)));
        }
        return null;
        }
    

        public void updateKeys()
        {
        String text = this.textJTextField.getText();
        this.keyActionScriptInputInterface.setText(text);
        }
    

        public void update()
        {
        this.updateInputType();
        this.updateKeys();
        this.keyActionScriptInputInterface.setTime(JInteger.valueOf(this.timeJTextField.getText()).intValue());
        this.keyActionScriptInputInterface.log();
        }
    

        public virtual JDialog getKeyActionJDialog()
        {
        return this.keyActionJDialog;
        }
    

        public virtual void setKeyActionJDialog(JDialog keyActionJDialog)
        {
        this.keyActionJDialog = keyActionJDialog;
        }
    

        public void initComponents()
        {
        this.keyActionJDialog = new JDialog();
        this.titleJLabel = new JLabel();
        this.addKeyJLabel = new JLabel();
        this.keyNameJComboBox = new JComboBox();
        this.timeJTextField = new JTextField();
        this.holdTimeJLabel = new JLabel();
        this.inputAutomationTypeJComboBox = new JComboBox();
        this.inputTypeJLabel = new JLabel();
        this.delayJTextField = new JTextField();
        this.delayBetweenJLabel = new JLabel();
        this.testJLabel = new JLabel();
        this.textJTextField = new JTextField();
        this.pressJRadioButton = new JRadioButton();
        this.releaseJRadioButton = new JRadioButton();
        this.normalJRadioButton = new JRadioButton();
        this.simultaneousJRadioButton = new JRadioButton();
        this.sequenceJRadioButton = new JRadioButton();
        this.jPanel1 = new JPanel();
        this.okJButton = new JButton();
        this.keyIntegerJComboBox = new JComboBox();
        this.keyActionJButton = new JButton();
        this.jLabel1 = new JLabel();
        this.keyActionJDialog.setMinimumSize(new Dimension(255, 280));
        this.titleJLabel.setHorizontalAlignment(SwingConstants.CENTER);
        this.titleJLabel.setText("Keyboard Input Options");
        this.addKeyJLabel.setText("Add Key:");
        this.keyNameJComboBox.addActionListener(new KeyboardActionScriptInputJPanel_jAnon1(this));
        this.timeJTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.holdTimeJLabel.setText("Hold Time (ms):");
        this.inputTypeJLabel.setText("Input Type:");
        this.delayJTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.delayBetweenJLabel.setText("Delay Between Keys (ms):");
        this.testJLabel.setText("Text:");
        this.textJTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.pressJRadioButton.setText("Press");
        this.pressJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.pressJRadioButton.setMargin(new Insets(0, 0, 0, 0));
        this.pressJRadioButton.addActionListener(new KeyboardActionScriptInputJPanel_jAnon2(this));
        this.releaseJRadioButton.setText("Release");
        this.releaseJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.releaseJRadioButton.setMargin(new Insets(0, 0, 0, 0));
        this.releaseJRadioButton.addActionListener(new KeyboardActionScriptInputJPanel_jAnon3(this));
        this.normalJRadioButton.setSelected(true);
        this.normalJRadioButton.setText("Normal");
        this.normalJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.normalJRadioButton.setMargin(new Insets(0, 0, 0, 0));
        this.normalJRadioButton.addActionListener(new KeyboardActionScriptInputJPanel_jAnon4(this));
        this.simultaneousJRadioButton.setSelected(true);
        this.simultaneousJRadioButton.setText("Simultaneous");
        this.simultaneousJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.simultaneousJRadioButton.setMargin(new Insets(0, 0, 0, 0));
        this.simultaneousJRadioButton.addActionListener(new KeyboardActionScriptInputJPanel_jAnon5(this));
        this.sequenceJRadioButton.setText("Sequence");
        this.sequenceJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.sequenceJRadioButton.setMargin(new Insets(0, 0, 0, 0));
        this.sequenceJRadioButton.addActionListener(new KeyboardActionScriptInputJPanel_jAnon6(this));
        this.okJButton.setText("OK");
        this.okJButton.setHorizontalTextPosition(SwingConstants.CENTER);
        this.okJButton.addActionListener(new KeyboardActionScriptInputJPanel_jAnon7(this));
        this.jPanel1.add(this.okJButton);
        this.keyIntegerJComboBox.addActionListener(new KeyboardActionScriptInputJPanel_jAnon8(this));
        GroupLayout keyActionJDialogLayout = new GroupLayout(this.keyActionJDialog.getContentPane());
        this.keyActionJDialog.getContentPane().setLayout(keyActionJDialogLayout);
        keyActionJDialogLayout.setHorizontalGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(keyActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(keyActionJDialogLayout.createSequentialGroup().addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addComponent(this.addKeyJLabel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).addComponent(this.inputTypeJLabel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(this.inputAutomationTypeJComboBox, 0, 148, JShort.MAX_VALUE).addComponent(this.textJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 148, JShort.MAX_VALUE).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(this.keyNameJComboBox, 0, 101, JShort.MAX_VALUE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.keyIntegerJComboBox, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE)))).addComponent(this.testJLabel, GroupLayout.PREFERRED_SIZE, 60, GroupLayout.PREFERRED_SIZE).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(this.normalJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.pressJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.releaseJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 48, GroupLayout.PREFERRED_SIZE)).addGroup(GroupLayout.Alignment.TRAILING, keyActionJDialogLayout.createSequentialGroup().addComponent(this.holdTimeJLabel).addGap(22, 22, 22).addComponent(this.timeJTextField, GroupLayout.DEFAULT_SIZE, 113, JShort.MAX_VALUE)).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(this.delayBetweenJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 15, JShort.MAX_VALUE).addComponent(this.delayJTextField, GroupLayout.PREFERRED_SIZE, 68, GroupLayout.PREFERRED_SIZE)).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(this.simultaneousJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.sequenceJRadioButton))).addContainerGap()).addComponent(this.titleJLabel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 229, JShort.MAX_VALUE).addComponent(this.jPanel1, GroupLayout.DEFAULT_SIZE, 229, JShort.MAX_VALUE));
        keyActionJDialogLayout.setVerticalGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(keyActionJDialogLayout.createSequentialGroup().addComponent(this.titleJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.inputTypeJLabel).addComponent(this.inputAutomationTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.addKeyJLabel).addComponent(this.keyIntegerJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.keyNameJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.testJLabel).addComponent(this.textJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.pressJRadioButton).addComponent(this.normalJRadioButton).addComponent(this.releaseJRadioButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.holdTimeJLabel).addComponent(this.timeJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.delayBetweenJLabel).addComponent(this.delayJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(keyActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.simultaneousJRadioButton).addComponent(this.sequenceJRadioButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jPanel1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addContainerGap()));
        this.setMinimumSize(new Dimension(100, 0));
        this.keyActionJButton.setText("Edit");
        this.keyActionJButton.addActionListener(new KeyboardActionScriptInputJPanel_jAnon9(this));
        this.jLabel1.setText("Key:");
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 49, JShort.MAX_VALUE).addComponent(this.keyActionJButton)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.keyActionJButton)));
        }
    

        public void prependText(Object integer)
        {
        if (integer != null)
        {
            String newKey = JR.cat(JR.cat("&#", JR.str(JR.toString(integer))), ";");
            this.textJTextField.setText(JR.cat(JR.str(newKey), JR.str(this.textJTextField.getText())));
        }
        }
    

        public void keyIntegerJComboBoxActionPerformed(ActionEvent evt)
        {
        this.keyIntegerJComboBox.getSelectedIndex();
        this.keyNameJComboBox.setSelectedIndex(this.keyIntegerJComboBox.getSelectedIndex());
        }
    

        public void sequenceJRadioButtonActionPerformed(ActionEvent evt)
        {
        if (this.sequenceJRadioButton.isSelected())
        {
            this.delayJTextField.setText(CommonPhoneStrings.getInstance().ONE);
            this.simultaneousJRadioButton.setSelected(false);
        }
        }
    

        public void simultaneousJRadioButtonActionPerformed(ActionEvent evt)
        {
        if (this.simultaneousJRadioButton.isSelected())
        {
            this.delayJTextField.setText(CommonPhoneStrings.getInstance().ZERO);
            this.sequenceJRadioButton.setSelected(false);
        }
        }
    

        public void keyNameJComboBoxActionPerformed(ActionEvent evt)
        {
        Object integer = this.getSelectedKey();
        this.prependText(integer);
        this.keyIntegerJComboBox.setSelectedIndex(this.keyNameJComboBox.getSelectedIndex());
        }
    

        public void okJButtonActionPerformed(ActionEvent evt)
        {
        {
            this.update();
            this.getKeyActionJDialog().setVisible(false);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "okButtonActionPerformed", e);
        }
        }
    

        public void keyActionJButtonActionPerformed(ActionEvent evt)
        {
        this.getKeyActionJDialog().setVisible(true);
        }
    

        public void normalJRadioButtonActionPerformed(ActionEvent evt)
        {
        if (this.normalJRadioButton.isSelected())
        {
            this.keyActionScriptInputInterface.setNormal();
            this.pressJRadioButton.setSelected(false);
            this.releaseJRadioButton.setSelected(false);
        }
        }
    

        public void releaseJRadioButtonActionPerformed(ActionEvent evt)
        {
        if (this.releaseJRadioButton.isSelected())
        {
            this.keyActionScriptInputInterface.setRelease(true);
            this.keyActionScriptInputInterface.setPress(false);
            this.pressJRadioButton.setSelected(false);
            this.normalJRadioButton.setSelected(false);
        }
        }
    

        public void pressJRadioButtonActionPerformed(ActionEvent evt)
        {
        if (this.pressJRadioButton.isSelected())
        {
            this.keyActionScriptInputInterface.setPress(true);
            this.keyActionScriptInputInterface.setRelease(false);
            this.releaseJRadioButton.setSelected(false);
            this.normalJRadioButton.setSelected(false);
        }
        }
    }

    public class KeyboardActionScriptInputJPanel_jAnon1 : ActionListener
    {
        public KeyboardActionScriptInputJPanel jouter;

        public this(KeyboardActionScriptInputJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.keyNameJComboBoxActionPerformed(evt);
        }
    }

    public class KeyboardActionScriptInputJPanel_jAnon2 : ActionListener
    {
        public KeyboardActionScriptInputJPanel jouter;

        public this(KeyboardActionScriptInputJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.pressJRadioButtonActionPerformed(evt);
        }
    }

    public class KeyboardActionScriptInputJPanel_jAnon3 : ActionListener
    {
        public KeyboardActionScriptInputJPanel jouter;

        public this(KeyboardActionScriptInputJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.releaseJRadioButtonActionPerformed(evt);
        }
    }

    public class KeyboardActionScriptInputJPanel_jAnon4 : ActionListener
    {
        public KeyboardActionScriptInputJPanel jouter;

        public this(KeyboardActionScriptInputJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.normalJRadioButtonActionPerformed(evt);
        }
    }

    public class KeyboardActionScriptInputJPanel_jAnon5 : ActionListener
    {
        public KeyboardActionScriptInputJPanel jouter;

        public this(KeyboardActionScriptInputJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.simultaneousJRadioButtonActionPerformed(evt);
        }
    }

    public class KeyboardActionScriptInputJPanel_jAnon6 : ActionListener
    {
        public KeyboardActionScriptInputJPanel jouter;

        public this(KeyboardActionScriptInputJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.sequenceJRadioButtonActionPerformed(evt);
        }
    }

    public class KeyboardActionScriptInputJPanel_jAnon7 : ActionListener
    {
        public KeyboardActionScriptInputJPanel jouter;

        public this(KeyboardActionScriptInputJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.okJButtonActionPerformed(evt);
        }
    }

    public class KeyboardActionScriptInputJPanel_jAnon8 : ActionListener
    {
        public KeyboardActionScriptInputJPanel jouter;

        public this(KeyboardActionScriptInputJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.keyIntegerJComboBoxActionPerformed(evt);
        }
    }

    public class KeyboardActionScriptInputJPanel_jAnon9 : ActionListener
    {
        public KeyboardActionScriptInputJPanel jouter;

        public this(KeyboardActionScriptInputJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.keyActionJButtonActionPerformed(evt);
        }
    }
}

