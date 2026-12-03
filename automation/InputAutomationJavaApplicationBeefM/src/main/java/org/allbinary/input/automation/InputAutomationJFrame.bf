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

    public class InputAutomationJFrame : JFrame, InputAutomationConfigurationModuleChangeListener, InputAutomationRobotChangeListener, HelpSetListener
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public InputAutomationModuleConfigurations inputAutomationModuleConfigurations;
        public InputAutomationModuleFactoryFactory inputAutomationModuleFactory;
        public InputAutomationModuleFactoryInterface inputAutomationModuleInterface;
        public RunnableInterface runnableInterface;
        public Thread thread;
        public HelpSet helpSet;
        public URI uri;
        public JMenuItem aboutJMenuItem;
        public JPanel automationModuleConfigurationJPanel;
        public JTabbedPane gameRobotJTabbedPane;
        public JMenuItem helpJMenuItem;
        public JList inputAutomationModuleJList;
        public JPanel inputAutomationModuleJPanel;
        public JScrollPane jScrollPane1;
        public JMenuBar mainJMenuBar;
        public JMenuItem modulesJMenuItem;
        public JDialog noModuleSelectedJDialog;
        public JLabel noModuleSelectedJLabel;
        public JMenu optionsJMenu;
        public JMenu processingJMenu;
        public JMenuItem startJMenuItem;
        public JMenuItem stopJMenuItem;
        public JCheckBoxMenuItem stopOnFocusJCheckBoxMenuItem;
        public JMenuItem subscriptionJMenuItem;
        public JMenu toolsJMenu;
        public JMenuItem updatesJMenuItem;
        public static InputAutomationJFrame INPUTAUTOMATION_JFRAME;

        public void jfields_InputAutomationJFrame()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.inputAutomationModuleConfigurations = new InputAutomationModuleConfigurations();
            this.uri = new URI("http://geocities.com/allbinary/");
        }
    

        public this()
        {
            this.jfields_InputAutomationJFrame();
        this.initComponents();
        URL url = JR.getClass(this).getResource("/help/Help.hs");
        this.logUtil.putF(JR.cat("URL: ", JR.str(url)), this, this.commonStrings.CONSTRUCTOR);
        this.helpSet = JavaHelpUtil.getInstance().getHelpSet(url);
        url = JR.getClass(this).getResource("/resources/allbinaryicon8bit.jpg");
        ImageIcon imageIcon = new ImageIcon(url);
        this.setIconImage(imageIcon.getImage());
        this.init();
        }
    

        public virtual void helpSetAdded(HelpSetEvent helpSetEvent)
        {
        this.helpSet.add(helpSetEvent.getHelpSet());
        }
    

        public virtual void helpSetRemoved(HelpSetEvent helpSetEvent)
        {
        this.helpSet.remove(helpSetEvent.getHelpSet());
        }
    

        public void init()
        {
        InputAutomationConfigurationFactory inputAutomationConfigurationFactory = InputAutomationConfigurationFactory.getInstance();
        inputAutomationConfigurationFactory.init(InputAutomationClientInformationFactory.getInstance());
        List inputAutomationModuleConfigurationList = inputAutomationConfigurationFactory.inputAutomationConfiguration.getInputAutomationModuleConfigurationList();
        if (inputAutomationModuleConfigurationList == null)
        {
        }
        else
        {
            this.inputAutomationModuleConfigurations = new InputAutomationModuleConfigurations(inputAutomationModuleConfigurationList);
        }
        this.inputAutomationModuleFactory = new InputAutomationModuleFactoryFactory(this.inputAutomationModuleConfigurations, this);
        (new JListSwingWorker(this.inputAutomationModuleJList, this.inputAutomationModuleFactory.getListModel())).execute();
        this.gameRobotJTabbedPane.setEnabledAt(1, false);
        this.gameRobotJTabbedPane.setSelectedIndex(0);
        }
    

        public void initComponents()
        {
        this.noModuleSelectedJDialog = new JDialog();
        this.noModuleSelectedJLabel = new JLabel();
        this.gameRobotJTabbedPane = new JTabbedPane();
        this.inputAutomationModuleJPanel = new JPanel();
        this.jScrollPane1 = new JScrollPane();
        this.inputAutomationModuleJList = new JList();
        this.automationModuleConfigurationJPanel = new JPanel();
        this.mainJMenuBar = new JMenuBar();
        this.processingJMenu = new JMenu();
        this.startJMenuItem = new JMenuItem();
        this.stopJMenuItem = new JMenuItem();
        this.optionsJMenu = new JMenu();
        this.stopOnFocusJCheckBoxMenuItem = new JCheckBoxMenuItem();
        this.toolsJMenu = new JMenu();
        this.helpJMenuItem = new JMenuItem();
        this.updatesJMenuItem = new JMenuItem();
        this.subscriptionJMenuItem = new JMenuItem();
        this.modulesJMenuItem = new JMenuItem();
        this.aboutJMenuItem = new JMenuItem();
        this.noModuleSelectedJDialog.setMinimumSize(new Dimension(200, 100));
        this.noModuleSelectedJLabel.setText("Please Select A Module");
        GroupLayout noModuleSelectedJDialogLayout = new GroupLayout(this.noModuleSelectedJDialog.getContentPane());
        this.noModuleSelectedJDialog.getContentPane().setLayout(noModuleSelectedJDialogLayout);
        noModuleSelectedJDialogLayout.setHorizontalGroup(noModuleSelectedJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(noModuleSelectedJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.noModuleSelectedJLabel).addContainerGap(GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)));
        noModuleSelectedJDialogLayout.setVerticalGroup(noModuleSelectedJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.noModuleSelectedJLabel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 48, JShort.MAX_VALUE));
        this.setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE);
        this.setMinimumSize(new Dimension(325, 215));
        this.setResizable(false);
        this.addWindowFocusListener(new InputAutomationJFrame_jAnon1(this));
        this.addFocusListener(new InputAutomationJFrame_jAnon2(this));
        this.gameRobotJTabbedPane.setMinimumSize(new Dimension(320, 200));
        this.inputAutomationModuleJList.setMinimumSize(new Dimension(200, 0));
        this.inputAutomationModuleJList.addListSelectionListener(new InputAutomationJFrame_jAnon3(this));
        this.jScrollPane1.setViewportView(this.inputAutomationModuleJList);
        GroupLayout inputAutomationModuleJPanelLayout = new GroupLayout(this.inputAutomationModuleJPanel);
        this.inputAutomationModuleJPanel.setLayout(inputAutomationModuleJPanelLayout);
        inputAutomationModuleJPanelLayout.setHorizontalGroup(inputAutomationModuleJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(inputAutomationModuleJPanelLayout.createSequentialGroup().addComponent(this.jScrollPane1, GroupLayout.PREFERRED_SIZE, 199, GroupLayout.PREFERRED_SIZE).addContainerGap(367, JShort.MAX_VALUE)));
        inputAutomationModuleJPanelLayout.setVerticalGroup(inputAutomationModuleJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(inputAutomationModuleJPanelLayout.createSequentialGroup().addComponent(this.jScrollPane1, GroupLayout.PREFERRED_SIZE, 330, GroupLayout.PREFERRED_SIZE).addContainerGap(GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)));
        this.gameRobotJTabbedPane.addTab("Modules", this.inputAutomationModuleJPanel);
        GroupLayout automationModuleConfigurationJPanelLayout = new GroupLayout(this.automationModuleConfigurationJPanel);
        this.automationModuleConfigurationJPanel.setLayout(automationModuleConfigurationJPanelLayout);
        automationModuleConfigurationJPanelLayout.setHorizontalGroup(automationModuleConfigurationJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 566, JShort.MAX_VALUE));
        automationModuleConfigurationJPanelLayout.setVerticalGroup(automationModuleConfigurationJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 334, JShort.MAX_VALUE));
        this.gameRobotJTabbedPane.addTab("Configuration", this.automationModuleConfigurationJPanel);
        this.processingJMenu.setText("Processing");
        this.processingJMenu.setToolTipText("Set module processing state");
        this.startJMenuItem.setText(this.commonStrings.START);
        this.startJMenuItem.addActionListener(new InputAutomationJFrame_jAnon4(this));
        this.processingJMenu.add(this.startJMenuItem);
        this.stopJMenuItem.setText("Stop");
        this.stopJMenuItem.addActionListener(new InputAutomationJFrame_jAnon5(this));
        this.processingJMenu.add(this.stopJMenuItem);
        this.mainJMenuBar.add(this.processingJMenu);
        this.optionsJMenu.setText("Options");
        this.optionsJMenu.addActionListener(new InputAutomationJFrame_jAnon6(this));
        this.stopOnFocusJCheckBoxMenuItem.setSelected(true);
        this.stopOnFocusJCheckBoxMenuItem.setEnabled(false);
        this.stopOnFocusJCheckBoxMenuItem.setLabel("Stop Module On Focus");
        this.stopOnFocusJCheckBoxMenuItem.addActionListener(new InputAutomationJFrame_jAnon7(this));
        this.optionsJMenu.add(this.stopOnFocusJCheckBoxMenuItem);
        this.mainJMenuBar.add(this.optionsJMenu);
        this.toolsJMenu.setText("Help");
        this.helpJMenuItem.setText("Help");
        this.helpJMenuItem.addActionListener(new InputAutomationJFrame_jAnon8(this));
        this.toolsJMenu.add(this.helpJMenuItem);
        this.updatesJMenuItem.setText("Updates");
        this.updatesJMenuItem.addActionListener(new InputAutomationJFrame_jAnon9(this));
        this.toolsJMenu.add(this.updatesJMenuItem);
        this.subscriptionJMenuItem.setText("Subscription");
        this.subscriptionJMenuItem.addActionListener(new InputAutomationJFrame_jAnon10(this));
        this.toolsJMenu.add(this.subscriptionJMenuItem);
        this.modulesJMenuItem.setText("Module Manager");
        this.modulesJMenuItem.addActionListener(new InputAutomationJFrame_jAnon11(this));
        this.toolsJMenu.add(this.modulesJMenuItem);
        this.aboutJMenuItem.setText("About");
        this.aboutJMenuItem.addActionListener(new InputAutomationJFrame_jAnon12(this));
        this.toolsJMenu.add(this.aboutJMenuItem);
        this.mainJMenuBar.add(this.toolsJMenu);
        this.setJMenuBar(this.mainJMenuBar);
        GroupLayout layout = new GroupLayout(this.getContentPane());
        this.getContentPane().setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.gameRobotJTabbedPane, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 571, JShort.MAX_VALUE));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.gameRobotJTabbedPane, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 359, JShort.MAX_VALUE));
        this.pack();
        }
    

        public void subscriptionJMenuItemActionPerformed(ActionEvent evt)
        {
        {
            Desktop.getDesktop().browse(this.uri);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "subscriptionJMenuItemActionPerformed", e);
        }
        }
    

        public void updatesJMenuItemActionPerformed(ActionEvent evt)
        {
        {
            Desktop.getDesktop().browse(this.uri);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "updatesJMenuItemActionPerformed", e);
        }
        }
    

        public void aboutJMenuItemActionPerformed(ActionEvent evt)
        {
        JDialog textJDialog = new BasicTextJDialog("Copyright (c) 2002-2007 AllBinary");
        textJDialog.setVisible(true);
        textJDialog.setLocationRelativeTo(this);
        }
    

        public void modulesJMenuItemActionPerformed(ActionEvent evt)
        {
        {
            new DesktopBundle().start();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "modulesJMenuItemActionPerformed", e);
        }
        }
    

        public void helpJMenuItemActionPerformed(ActionEvent evt)
        {
        JavaHelpUtil.getInstance().show(this.helpSet);
        }
    

        public void stopOnFocusJCheckBoxMenuItemActionPerformed(ActionEvent evt)
        {
        }
    

        public void optionsJMenuActionPerformed(ActionEvent evt)
        {
        }
    

        public void formWindowLostFocus(WindowEvent evt)
        {
        this.logUtil.putF("Nothing", this, "focusLost");
        }
    

        public void formWindowGainedFocus(WindowEvent evt)
        {
        if (this.stopOnFocusJCheckBoxMenuItem.isSelected())
        {
            this.logUtil.putF("Stopping", this, "focusGained");
            if (this.runnableInterface != null)
            {
                this.runnableInterface.setRunning(false);
            }
        }
        }
    

        public void formFocusLost(FocusEvent evt)
        {
        }
    

        public void formFocusGained(FocusEvent evt)
        {
        }
    

        public void inputAutomationModuleJListValueChanged(ListSelectionEvent evt)
        {
        {
            String gameAutomationRobotModuleNameString = ((String)(Object)(this.inputAutomationModuleJList.getSelectedValue()));
            if (gameAutomationRobotModuleNameString != null)
            {
                this.inputAutomationModuleInterface = this.inputAutomationModuleFactory.getInstance(gameAutomationRobotModuleNameString);
                this.getAutomationModuleConfigurationJPanel().removeAll();
                GroupLayout layout = ((GroupLayout)(Object)(this.getAutomationModuleConfigurationJPanel().getLayout()));
                layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 395, JShort.MAX_VALUE).addComponent(this.inputAutomationModuleInterface.getConfigurationJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE));
                layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 256, JShort.MAX_VALUE).addComponent(this.inputAutomationModuleInterface.getConfigurationJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE));
                this.gameRobotJTabbedPane.setEnabledAt(1, true);
                this.logUtil.putF(JR.cat(JR.cat("Setting Module: ", JR.str(gameAutomationRobotModuleNameString)), " and Configuration JPanel"), this, "gameAutomationRobotModuleJListValueChanged");
            }
            else
            {
                this.logUtil.putF("Module name was null", this, "gameAutomationRobotModuleJListValueChanged");
                this.gameRobotJTabbedPane.setEnabledAt(1, false);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "gameAutomationRobotModuleJListValueChanged", e);
        }
        }
    

        public void stopJMenuItemActionPerformed(ActionEvent evt)
        {
        if (this.runnableInterface != null)
        {
            this.runnableInterface.setRunning(false);
        }
        else
        {
            this.noModuleSelectedJDialog.setVisible(true);
            this.noModuleSelectedJDialog.setLocationRelativeTo(this);
        }
        }
    

        public void startJMenuItemActionPerformed(ActionEvent evt)
        {
        {
            this.logUtil.putF("Starting", this, "startJMenuItemActionPerformed");
            if (this.inputAutomationModuleInterface != null)
            {
                this.runnableInterface = this.inputAutomationModuleInterface.getInstance();
                if (this.runnableInterface != null)
                {
                    this.thread = new Thread(this.runnableInterface);
                    this.thread.setPriority(Thread.MIN_PRIORITY + 1);
                    this.thread.start();
                }
                else
                {
                    this.logUtil.putF("Runnnable was null", this, "startJMenuItemActionPerformed");
                    this.noModuleSelectedJDialog.setVisible(true);
                    this.noModuleSelectedJDialog.setLocationRelativeTo(this);
                }
            }
            else
            {
                this.logUtil.putF("InputAutomationModuleInterface was null", this, "startJMenuItemActionPerformed");
                this.noModuleSelectedJDialog.setVisible(true);
                this.noModuleSelectedJDialog.setLocationRelativeTo(this);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "startJMenuItemActionPerformed", e);
        }
        }
    

        public static InputAutomationJFrame getInstance()
        {
        return InputAutomationJFrame.INPUTAUTOMATION_JFRAME;
        }
    

        public static void destroy()
        {
        InputAutomationJFrame.INPUTAUTOMATION_JFRAME.setVisible(false);
        }
    

        public static void create(InputAutomationBundleActivatorListenerInterface inputAutomationBundleActivatorListenerInterface)
        {
        LogConfigTypeFactory.getInstance();
        AppUrlGlobals appUrlGlobals = new AppUrlGlobals();
        appUrlGlobals.setWebappPath("G:/mnt/bc/mydev/work_automation/automation/run/");
        URLGLOBALS.init(appUrlGlobals);
        WebappClassLoaderInfo.setLoader(ClassLoader.getSystemClassLoader());
        EventQueue.invokeLater(new InputAutomationJFrame_jAnon13(inputAutomationBundleActivatorListenerInterface));
        }
    

        public static void main(String[] args)
        {
        InputAutomationJFrame.create(null);
        }
    

        public virtual JPanel getAutomationModuleConfigurationJPanel()
        {
        return this.automationModuleConfigurationJPanel;
        }
    

        public virtual void setAutomationModuleConfigurationJPanel(JPanel automationModuleConfigurationJPanel)
        {
        this.automationModuleConfigurationJPanel = automationModuleConfigurationJPanel;
        }
    

        public virtual void onAdd(InputAutomationRobotChangeEvent inputAutomationRobotChangeEvent)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "onAdd");
            InputRobotFactory.getInstance().add(inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper().getInputRobotInterface());
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onAdd", e);
        }
        }
    

        public virtual void onRemove(InputAutomationRobotChangeEvent inputAutomationRobotChangeEvent)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "onRemove");
            InputRobotFactory.getInstance().add(inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper().getInputRobotInterface());
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onRemove", e);
        }
        }
    

        public virtual void onAdd(InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationChangeEvent)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "onAdd");
            this.inputAutomationModuleConfigurations.add(inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration());
            this.init();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onAdd", e);
        }
        }
    

        public virtual void onRemove(InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationChangeEvent)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "onRemove");
            InputAutomationConfiguration inputAutomationConfiguration = InputAutomationConfigurationFactory.getInstance().inputAutomationConfiguration;
            List inputAutomationModuleConfigurationList = inputAutomationConfiguration.getInputAutomationModuleConfigurationList();
            if (inputAutomationModuleConfigurationList == null)
            {
                LogUtil logUtil = LogUtil.getInstance();
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.putF(JR.cat("inputAutomationModuleConfigurationList: ", JR.str(inputAutomationModuleConfigurationList)), this, commonStrings.INIT);
                { JR.Throw(new JException()); return; }
            }
            InputAutomationModuleConfigurations inputAutomationModuleConfigurations = new InputAutomationModuleConfigurations(inputAutomationConfiguration.getInputAutomationModuleConfigurationList());
            inputAutomationModuleConfigurations.remove(inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration());
            this.init();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onRemove", e);
        }
        }
    }

    public class InputAutomationJFrame_jAnon1 : WindowFocusListener
    {
        public InputAutomationJFrame jouter;

        public this(InputAutomationJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void windowGainedFocus(WindowEvent evt)
        {
                this.jouter.formWindowGainedFocus(evt);
        }

        public void windowLostFocus(WindowEvent evt)
        {
                this.jouter.formWindowLostFocus(evt);
        }
    }

    public class InputAutomationJFrame_jAnon2 : FocusAdapter
    {
        public InputAutomationJFrame jouter;

        public this(InputAutomationJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void focusGained(FocusEvent evt)
        {
                this.jouter.formFocusGained(evt);
        }

        public override void focusLost(FocusEvent evt)
        {
                this.jouter.formFocusLost(evt);
        }
    }

    public class InputAutomationJFrame_jAnon3 : ListSelectionListener
    {
        public InputAutomationJFrame jouter;

        public this(InputAutomationJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void valueChanged(ListSelectionEvent evt)
        {
                this.jouter.inputAutomationModuleJListValueChanged(evt);
        }
    }

    public class InputAutomationJFrame_jAnon4 : ActionListener
    {
        public InputAutomationJFrame jouter;

        public this(InputAutomationJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.startJMenuItemActionPerformed(evt);
        }
    }

    public class InputAutomationJFrame_jAnon5 : ActionListener
    {
        public InputAutomationJFrame jouter;

        public this(InputAutomationJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.stopJMenuItemActionPerformed(evt);
        }
    }

    public class InputAutomationJFrame_jAnon6 : ActionListener
    {
        public InputAutomationJFrame jouter;

        public this(InputAutomationJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.optionsJMenuActionPerformed(evt);
        }
    }

    public class InputAutomationJFrame_jAnon7 : ActionListener
    {
        public InputAutomationJFrame jouter;

        public this(InputAutomationJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.stopOnFocusJCheckBoxMenuItemActionPerformed(evt);
        }
    }

    public class InputAutomationJFrame_jAnon8 : ActionListener
    {
        public InputAutomationJFrame jouter;

        public this(InputAutomationJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.helpJMenuItemActionPerformed(evt);
        }
    }

    public class InputAutomationJFrame_jAnon9 : ActionListener
    {
        public InputAutomationJFrame jouter;

        public this(InputAutomationJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.updatesJMenuItemActionPerformed(evt);
        }
    }

    public class InputAutomationJFrame_jAnon10 : ActionListener
    {
        public InputAutomationJFrame jouter;

        public this(InputAutomationJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.subscriptionJMenuItemActionPerformed(evt);
        }
    }

    public class InputAutomationJFrame_jAnon11 : ActionListener
    {
        public InputAutomationJFrame jouter;

        public this(InputAutomationJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.modulesJMenuItemActionPerformed(evt);
        }
    }

    public class InputAutomationJFrame_jAnon12 : ActionListener
    {
        public InputAutomationJFrame jouter;

        public this(InputAutomationJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.aboutJMenuItemActionPerformed(evt);
        }
    }

    public class InputAutomationJFrame_jAnon13 : ARunnable
    {
        public InputAutomationBundleActivatorListenerInterface jc_inputAutomationBundleActivatorListenerInterface;

        public this(InputAutomationBundleActivatorListenerInterface jc_inputAutomationBundleActivatorListenerInterface) : base()
        {
            this.jc_inputAutomationBundleActivatorListenerInterface = jc_inputAutomationBundleActivatorListenerInterface;
        }

        public override void run()
        {
                LogUtil logUtil = LogUtil.getInstance();
                CommonStrings commonStrings = CommonStrings.getInstance();
                {
                    logUtil.putF("Running", this, commonStrings.RUN);
                    InputAutomationJFrame.INPUTAUTOMATION_JFRAME = new InputAutomationJFrame();
                    InputRobotFactory.getInstance().addListener(InputAutomationJFrame.getInstance());
                    if (this.jc_inputAutomationBundleActivatorListenerInterface != null)
                    {
                        this.jc_inputAutomationBundleActivatorListenerInterface.registerAsService();
                        this.jc_inputAutomationBundleActivatorListenerInterface.useServices();
                    }
                    InputAutomationJFrame.INPUTAUTOMATION_JFRAME.setVisible(true);
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                }
        }
    }
}

