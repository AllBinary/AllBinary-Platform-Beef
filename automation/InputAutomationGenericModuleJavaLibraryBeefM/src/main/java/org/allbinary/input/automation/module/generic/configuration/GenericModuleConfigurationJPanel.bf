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

    public class GenericModuleConfigurationJPanel : JPanel, GenericModuleConfigurationInterface
    {
        public LogUtil logUtil;
        public StringUtil stringUtil;
        public CommonStrings commonStrings;
        public GenericProfiles genericProfiles;
        public GenericProfile selectedGenericProfile;
        public JPanel blankGenericProfileActionsJPanel;
        public ButtonGroup buttonGroup2;
        public JCheckBox captureComparisonJCheckBox;
        public JCheckBox captureMotionAnalysisJCheckBox;
        public JButton deleteProfileJButton;
        public JTabbedPane genericJTabbedPane;
        public JList genericProfilesJList;
        public JPanel genericProfilesJPanel;
        public JScrollPane genericProfilesJScrollPane;
        public JLabel jLabel1;
        public JLabel jLabel2;
        public JLabel jLabel3;
        public JPanel jPanel1;
        public JButton newProfileJButton;
        public JDialog newProfileJDialog;
        public JLabel newProfileNameJLabel;
        public JTextField newProfileNameJTextField;
        public JButton okNewProfileJButton;
        public JRadioButton savedCaptureJRadioButton;
        public JRadioButton screenCaptureJRadioButton;

        public void jfields_GenericModuleConfigurationJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.stringUtil = StringUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_GenericModuleConfigurationJPanel();
        this.initComponents();
        this.setGenericProfiles(new GenericProfiles(GenericProfiles.DEFAULT_FILE));
        this.selectFirstElement();
        }
    

        public void initComponents()
        {
        this.newProfileJDialog = new JDialog();
        this.okNewProfileJButton = new JButton();
        this.newProfileNameJLabel = new JLabel();
        this.newProfileNameJTextField = new JTextField();
        this.buttonGroup2 = new ButtonGroup();
        this.genericJTabbedPane = new JTabbedPane();
        this.genericProfilesJPanel = new JPanel();
        this.genericProfilesJScrollPane = new JScrollPane();
        this.genericProfilesJList = new JList();
        this.newProfileJButton = new JButton();
        this.deleteProfileJButton = new JButton();
        this.jPanel1 = new JPanel();
        this.screenCaptureJRadioButton = new JRadioButton();
        this.jLabel1 = new JLabel();
        this.jLabel2 = new JLabel();
        this.savedCaptureJRadioButton = new JRadioButton();
        this.captureMotionAnalysisJCheckBox = new JCheckBox();
        this.captureComparisonJCheckBox = new JCheckBox();
        this.jLabel3 = new JLabel();
        this.blankGenericProfileActionsJPanel = new JPanel();
        this.newProfileJDialog.setMinimumSize(new Dimension(250, 150));
        this.newProfileJDialog.setResizable(false);
        this.okNewProfileJButton.setText("Ok");
        this.okNewProfileJButton.addActionListener(new GenericModuleConfigurationJPanel_jAnon1(this));
        this.newProfileNameJLabel.setText("New Profile Name");
        GroupLayout newProfileJDialogLayout = new GroupLayout(this.newProfileJDialog.getContentPane());
        this.newProfileJDialog.getContentPane().setLayout(newProfileJDialogLayout);
        newProfileJDialogLayout.setHorizontalGroup(newProfileJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(newProfileJDialogLayout.createSequentialGroup().addGroup(newProfileJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(80, 80, 80).addComponent(this.newProfileNameJLabel)).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(30, 30, 30).addComponent(this.newProfileNameJTextField, GroupLayout.PREFERRED_SIZE, 180, GroupLayout.PREFERRED_SIZE)).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(100, 100, 100).addComponent(this.okNewProfileJButton))).addContainerGap(35, JShort.MAX_VALUE)));
        newProfileJDialogLayout.setVerticalGroup(newProfileJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(10, 10, 10).addComponent(this.newProfileNameJLabel).addGap(16, 16, 16).addComponent(this.newProfileNameJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addGap(20, 20, 20).addComponent(this.okNewProfileJButton)));
        this.setLayout(new GridLayout(1, 0));
        this.setMinimumSize(new Dimension(400, 300));
        this.setPreferredSize(new Dimension(700, 700));
        this.genericJTabbedPane.setToolTipText(this.stringUtil.EMPTY_STRING);
        this.genericJTabbedPane.setMinimumSize(new Dimension(800, 600));
        this.genericProfilesJPanel.setMinimumSize(new Dimension(400, 300));
        this.genericProfilesJPanel.setPreferredSize(new Dimension(0, 0));
        this.genericProfilesJList.addListSelectionListener(new GenericModuleConfigurationJPanel_jAnon2(this));
        this.genericProfilesJScrollPane.setViewportView(this.genericProfilesJList);
        this.newProfileJButton.setText("New");
        this.newProfileJButton.setToolTipText("Creates a new profile");
        this.newProfileJButton.addActionListener(new GenericModuleConfigurationJPanel_jAnon3(this));
        this.deleteProfileJButton.setText("Delete");
        this.deleteProfileJButton.setToolTipText("Deletes the selected profile");
        this.deleteProfileJButton.addActionListener(new GenericModuleConfigurationJPanel_jAnon4(this));
        this.jPanel1.setPreferredSize(new Dimension(1000, 100));
        this.screenCaptureJRadioButton.setText("Screen Captures");
        this.screenCaptureJRadioButton.setToolTipText("Records the screen into memory for logical processing");
        this.screenCaptureJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.screenCaptureJRadioButton.setMargin(new Insets(0, 0, 0, 0));
        this.screenCaptureJRadioButton.addActionListener(new GenericModuleConfigurationJPanel_jAnon5(this));
        this.jLabel1.setText("Profile Options");
        this.jLabel2.setText("Process From:");
        this.savedCaptureJRadioButton.setText("Saved Images");
        this.savedCaptureJRadioButton.setToolTipText("Loads images from files for logical processing.  Usually for debugging your profile actions");
        this.savedCaptureJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.savedCaptureJRadioButton.setMargin(new Insets(0, 0, 0, 0));
        this.savedCaptureJRadioButton.addActionListener(new GenericModuleConfigurationJPanel_jAnon6(this));
        this.captureMotionAnalysisJCheckBox.setText("Motion Analysis");
        this.captureMotionAnalysisJCheckBox.setToolTipText("Uses image comparison and contraints to locate moving objects");
        this.captureMotionAnalysisJCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.captureMotionAnalysisJCheckBox.setMargin(new Insets(0, 0, 0, 0));
        this.captureMotionAnalysisJCheckBox.addActionListener(new GenericModuleConfigurationJPanel_jAnon7(this));
        this.captureComparisonJCheckBox.setText("Comparison");
        this.captureComparisonJCheckBox.setToolTipText("Compares the last two input images for multi image logic");
        this.captureComparisonJCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.captureComparisonJCheckBox.setMargin(new Insets(0, 0, 0, 0));
        this.captureComparisonJCheckBox.addActionListener(new GenericModuleConfigurationJPanel_jAnon8(this));
        this.jLabel3.setText("Image Processing:");
        this.jLabel3.setToolTipText("Turns on/off various extended image processing");
        GroupLayout jPanel1Layout = new GroupLayout(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.screenCaptureJRadioButton).addComponent(this.jLabel1).addComponent(this.jLabel2).addComponent(this.savedCaptureJRadioButton).addComponent(this.captureMotionAnalysisJCheckBox).addComponent(this.captureComparisonJCheckBox).addComponent(this.jLabel3)).addContainerGap(22, JShort.MAX_VALUE)));
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel2).addGap(7, 7, 7).addComponent(this.screenCaptureJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.savedCaptureJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel3).addGap(7, 7, 7).addComponent(this.captureComparisonJCheckBox).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.captureMotionAnalysisJCheckBox).addContainerGap(106, JShort.MAX_VALUE)));
        GroupLayout genericProfilesJPanelLayout = new GroupLayout(this.genericProfilesJPanel);
        this.genericProfilesJPanel.setLayout(genericProfilesJPanelLayout);
        genericProfilesJPanelLayout.setHorizontalGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addComponent(this.newProfileJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.deleteProfileJButton)).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addComponent(this.genericProfilesJScrollPane, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jPanel1, GroupLayout.DEFAULT_SIZE, 119, JShort.MAX_VALUE))).addContainerGap()));
        genericProfilesJPanelLayout.setVerticalGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.newProfileJButton).addComponent(this.deleteProfileJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jPanel1, GroupLayout.DEFAULT_SIZE, 246, JShort.MAX_VALUE).addComponent(this.genericProfilesJScrollPane, GroupLayout.DEFAULT_SIZE, 246, JShort.MAX_VALUE))));
        this.genericJTabbedPane.addTab("Profiles", this.genericProfilesJPanel);
        GroupLayout blankGenericProfileActionsJPanelLayout = new GroupLayout(this.blankGenericProfileActionsJPanel);
        this.blankGenericProfileActionsJPanel.setLayout(blankGenericProfileActionsJPanelLayout);
        blankGenericProfileActionsJPanelLayout.setHorizontalGroup(blankGenericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 395, JShort.MAX_VALUE));
        blankGenericProfileActionsJPanelLayout.setVerticalGroup(blankGenericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 275, JShort.MAX_VALUE));
        this.genericJTabbedPane.addTab("Actions", this.blankGenericProfileActionsJPanel);
        this.add(this.genericJTabbedPane);
        }
    

        public void savedCaptureJRadioButtonActionPerformed(ActionEvent evt)
        {
        {
            if (this.savedCaptureJRadioButton.isSelected())
            {
                this.logUtil.putF("Selected", this, "savedCaptureJRadioButtonActionPerformed");
                this.getSelectedGenericProfile().add(GenericProfileDataWorkerType.SAVED_CAPTURE);
                this.getSelectedGenericProfile().remove(GenericProfileDataWorkerType.SCREEN_CAPTURE);
                this.screenCaptureJRadioButton.setSelected(false);
                this.getGenericProfiles().save();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "savedCaptureJRadioButtonActionPerformed", e);
        }
        }
    

        public void screenCaptureJRadioButtonActionPerformed(ActionEvent evt)
        {
        {
            if (this.screenCaptureJRadioButton.isSelected())
            {
                this.logUtil.putF("Selected", this, "screenCaptureJRadioButtonActionPerformed");
                this.getSelectedGenericProfile().add(GenericProfileDataWorkerType.SCREEN_CAPTURE);
                this.getSelectedGenericProfile().remove(GenericProfileDataWorkerType.SAVED_CAPTURE);
                this.savedCaptureJRadioButton.setSelected(false);
                this.getGenericProfiles().save();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "screenCaptureJRadioButtonActionPerformed", e);
        }
        }
    

        public void captureMotionAnalysisJCheckBoxActionPerformed(ActionEvent evt)
        {
        {
            if (this.captureMotionAnalysisJCheckBox.isSelected())
            {
                this.getSelectedGenericProfile().add(GenericProfileDataWorkerType.MOTION);
            }
            else
            {
                this.getSelectedGenericProfile().remove(GenericProfileDataWorkerType.MOTION);
            }
            this.getGenericProfiles().save();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "captureComparisonJCheckBoxActionPerformed", e);
        }
        }
    

        public void captureComparisonJCheckBoxActionPerformed(ActionEvent evt)
        {
        {
            if (this.captureComparisonJCheckBox.isSelected())
            {
                this.getSelectedGenericProfile().add(GenericProfileDataWorkerType.COMPARISON);
            }
            else
            {
                this.getSelectedGenericProfile().remove(GenericProfileDataWorkerType.COMPARISON);
            }
            this.getGenericProfiles().save();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "captureComparisonJCheckBoxActionPerformed", e);
        }
        }
    

        public void updateProfileUI(String profileNameString)
        {
        this.getBlankGenericProfileActionsJPanel().removeAll();
        if (profileNameString != null)
        {
            GenericProfileActionsJPanel genericProfileActionsJPanel = new GenericProfileActionsJPanel();
            this.setSelectedGenericProfile(this.getGenericProfiles().get(profileNameString));
            this.getSelectedGenericProfile().setGenericProfileActions(new GenericProfileActions(genericProfileActionsJPanel, profileNameString));
            genericProfileActionsJPanel.setGenericProfileActions(this.getSelectedGenericProfile().getGenericProfileActions());
            genericProfileActionsJPanel.selectFirstElement();
            GroupLayout layout = ((GroupLayout)(Object)(this.getBlankGenericProfileActionsJPanel().getLayout()));
            layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 395, JShort.MAX_VALUE).addComponent(genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE));
            layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 256, JShort.MAX_VALUE).addComponent(genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE));
            this.updateProfileOptions();
            this.logUtil.putF("Setting Configuration Profile JPanel", this, "updateProfileUI");
        }
        else
        {
            this.logUtil.putF("Null Configuration Profile", this, "updateProfileUI");
        }
        }
    

        public void selectFirstElement()
        {
        this.genericProfilesJList.setModel(this.getGenericProfiles().getDefaultListModelHelper().getListModel());
        if (this.genericProfilesJList.getModel().getSize() > 0)
        {
            this.genericProfilesJList.setSelectedValue(this.genericProfilesJList.getModel().getElementAt(0), true);
            this.updateProfileUI(((String)(Object)(this.genericProfilesJList.getModel().getElementAt(0))));
        }
        }
    

        public void updateProfileOptions()
        {
        this.logUtil.putF(this.commonStrings.START, this, "updateProfileOptions");
        GenericProfile genericProfile = this.getSelectedGenericProfile();
        BasicArrayList vector = genericProfile.getGenericProfileDataWorkerTypeVector();
        this.screenCaptureJRadioButton.setSelected(false);
        this.savedCaptureJRadioButton.setSelected(false);
        this.captureComparisonJCheckBox.setSelected(false);
        this.captureMotionAnalysisJCheckBox.setSelected(false);
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            GenericProfileDataWorkerType genericProfileDataWorkerType = ((GenericProfileDataWorkerType)(Object)(vector.get(index)));
            this.logUtil.putF(JR.cat(JR.cat(JR.str(genericProfile.getName()), " has GenericProfileDataWorkerType: "), JR.str(JR.toString(genericProfileDataWorkerType))), this, "updateProfileOptions");
            if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.SCREEN_CAPTURE))
            {
                this.logUtil.putF("Screen Capture Selected", this, "updateProfileOptions");
                this.screenCaptureJRadioButton.setSelected(true);
            }
            else if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.SAVED_CAPTURE))
            {
                this.logUtil.putF("Saved Capture Selected", this, "updateProfileOptions");
                this.savedCaptureJRadioButton.setSelected(true);
            }
            else if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.COMPARISON))
            {
                this.logUtil.putF("Checking Comparison Box", this, "updateProfileOptions");
                this.captureComparisonJCheckBox.setSelected(true);
            }
            else if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.MOTION))
            {
                this.logUtil.putF("Checking Motion Box", this, "updateProfileOptions");
                this.captureMotionAnalysisJCheckBox.setSelected(true);
            }
        }
        if ((!(this.screenCaptureJRadioButton.isSelected())) && (!(this.savedCaptureJRadioButton.isSelected())))
        {
            this.screenCaptureJRadioButton.setSelected(true);
            this.getSelectedGenericProfile().add(GenericProfileDataWorkerType.SCREEN_CAPTURE);
        }
        this.logUtil.putF(this.commonStrings.END, this, "updateProfileOptions");
        }
    

        public virtual JPanel getBlankGenericProfileActionsJPanel()
        {
        return this.blankGenericProfileActionsJPanel;
        }
    

        public virtual void setBlankGenericProfileActionsJPanel(JPanel blankGenericProfileActionsJPanel)
        {
        this.blankGenericProfileActionsJPanel = blankGenericProfileActionsJPanel;
        }
    

        public GenericProfiles getGenericProfiles()
        {
        return this.genericProfiles;
        }
    

        public void setGenericProfiles(GenericProfiles genericProfiles)
        {
        this.genericProfiles = genericProfiles;
        }
    

        public virtual GenericProfile getSelectedGenericProfile()
        {
        return this.selectedGenericProfile;
        }
    

        public virtual void setSelectedGenericProfile(GenericProfile selectedGenericProfile)
        {
        this.selectedGenericProfile = selectedGenericProfile;
        }
    

        public void genericProfilesJListValueChanged(ListSelectionEvent evt)
        {
        {
            String profileNameString = ((String)(Object)(this.genericProfilesJList.getSelectedValue()));
            this.updateProfileUI(profileNameString);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "genericProfilesJListValueChanged", e);
        }
        }
    

        public void deleteProfileJButtonActionPerformed(ActionEvent evt)
        {
        {
            Object[] anyType = this.genericProfilesJList.getSelectedValues();
            for (int32 index = 0; index < ((int32)anyType.Count); index++)
            {
                String nextSelectedValueString = ((String)(Object)(anyType[index]));
                this.getGenericProfiles().remove(nextSelectedValueString);
            }
            this.selectFirstElement();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "deleteProfileJButtonActionPerformed", e);
        }
        }
    

        public void okNewProfileJButtonActionPerformed(ActionEvent evt)
        {
        {
            String newProfileName = this.newProfileNameJTextField.getText();
            this.getGenericProfiles().add(newProfileName);
            this.genericProfilesJList.setModel(this.getGenericProfiles().getDefaultListModelHelper().getListModel());
            this.genericProfilesJList.setSelectedValue(newProfileName, true);
            this.newProfileJDialog.setVisible(false);
            this.updateProfileUI(newProfileName);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "okNewProfileJButtonActionPerformed", e);
        }
        }
    

        public void newProfileJButtonActionPerformed(ActionEvent evt)
        {
        this.newProfileJDialog.setVisible(true);
        }
    }

    public class GenericModuleConfigurationJPanel_jAnon1 : ActionListener
    {
        public GenericModuleConfigurationJPanel jouter;

        public this(GenericModuleConfigurationJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.okNewProfileJButtonActionPerformed(evt);
        }
    }

    public class GenericModuleConfigurationJPanel_jAnon2 : ListSelectionListener
    {
        public GenericModuleConfigurationJPanel jouter;

        public this(GenericModuleConfigurationJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void valueChanged(ListSelectionEvent evt)
        {
                this.jouter.genericProfilesJListValueChanged(evt);
        }
    }

    public class GenericModuleConfigurationJPanel_jAnon3 : ActionListener
    {
        public GenericModuleConfigurationJPanel jouter;

        public this(GenericModuleConfigurationJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.newProfileJButtonActionPerformed(evt);
        }
    }

    public class GenericModuleConfigurationJPanel_jAnon4 : ActionListener
    {
        public GenericModuleConfigurationJPanel jouter;

        public this(GenericModuleConfigurationJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.deleteProfileJButtonActionPerformed(evt);
        }
    }

    public class GenericModuleConfigurationJPanel_jAnon5 : ActionListener
    {
        public GenericModuleConfigurationJPanel jouter;

        public this(GenericModuleConfigurationJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.screenCaptureJRadioButtonActionPerformed(evt);
        }
    }

    public class GenericModuleConfigurationJPanel_jAnon6 : ActionListener
    {
        public GenericModuleConfigurationJPanel jouter;

        public this(GenericModuleConfigurationJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.savedCaptureJRadioButtonActionPerformed(evt);
        }
    }

    public class GenericModuleConfigurationJPanel_jAnon7 : ActionListener
    {
        public GenericModuleConfigurationJPanel jouter;

        public this(GenericModuleConfigurationJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.captureMotionAnalysisJCheckBoxActionPerformed(evt);
        }
    }

    public class GenericModuleConfigurationJPanel_jAnon8 : ActionListener
    {
        public GenericModuleConfigurationJPanel jouter;

        public this(GenericModuleConfigurationJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.captureComparisonJCheckBoxActionPerformed(evt);
        }
    }
}

