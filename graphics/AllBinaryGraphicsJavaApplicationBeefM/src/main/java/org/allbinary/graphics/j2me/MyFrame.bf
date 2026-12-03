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

    public class MyFrame : JFrame, FileJDialogListenerInterface, HashMapJDialogListenerInterface, KeyListener
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public GuiLog guiLog;
        public XslHelper xslHelper;
        public String JAVA_TEMPLATE;
        public String SAVEEXTENSION;
        public String JAVAEXTENSION;
        public FileJDialog fileJDialog;
        public RotateJDialog rotateJDialog;
        public JButton animateJButton;
        public JMenuItem autoDamageJMenuItem;
        public JMenuItem autoExplodeJMenuItem;
        public JMenuItem autoGrowJMenuItem;
        public JMenuItem autoRotateGenerationJMenuItem;
        public JMenuItem autoSheildMenuItem;
        public JMenuItem autoShrinkJMenuItem;
        public JMenuItem centerJMenuItem;
        public JMenuItem copyJMenuItem1;
        public JMenuItem exitJMenuItem;
        public JMenuItem explodeAllJMenuItem;
        public JMenuItem exportJMenuItem1;
        public JMenu fileJMenu;
        public JMenu frameJMenu;
        public JMenu generateJMenu;
        public JMenuItem insertAfterJMenuItem;
        public JMenuItem insertBeforeJMenuItem;
        public JButton jButton1;
        public JButton jButton2;
        public JButton jButton3;
        public JButton jButton4;
        public JButton jButton41;
        public JButton jButton5;
        public JMenu jMenu1;
        public JMenuItem jMenuItem1;
        public JPanel jPanel1;
        public JTabbedPane jTabbedPane;
        public JToolBar jToolBar1;
        public JPanel mainJPanel;
        public JMenuBar menuJMenuBar;
        public JMenuItem newJMenuItem;
        public JMenuItem nextFrameJMenuItem;
        public JMenu objectJMenu;
        public JButton openJButton;
        public JMenuItem openJMenuItem;
        public JButton playJButton;
        public JMenuItem previousFrameJMenuItem;
        public JMenuItem removeJMenuItem;
        public JMenuItem saveAsJMenuItem;
        public JButton saveJButton;
        public JMenuItem saveJMenuItem;
        public JPanel statusJPanel;
        public JButton stopJjButton;
        public JMenu viewJMenu;
        public JMenuItem zoomInJMenuItem;
        public JMenuItem zoomOutJMenuItem;
        public const int32 MAXWORKAREAS = 10;
        public static int32 numberOfWorkAreas;
        public const String PATH = "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication";
        public static String SAVE_PATH;
        public static String TEMPLATE_EXPORT_PATH;
        public static JLabel statusJLabel;

        static this()
        {
            MyFrame.numberOfWorkAreas = 0;
            MyFrame.SAVE_PATH = JR.cat(JR.str(MyFrame.PATH), "/save");
            MyFrame.TEMPLATE_EXPORT_PATH = JR.cat(JR.str(MyFrame.PATH), "/templates/export");
        }

        public void jfields_MyFrame()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.guiLog = GuiLog.getInstance();
            this.xslHelper = XslHelper.getInstance();
            this.JAVA_TEMPLATE = "svgExport.xsl";
            this.SAVEEXTENSION = ".gxml";
            this.JAVAEXTENSION = ".javax";
        }
    

        public this()
        {
            this.jfields_MyFrame();
        this.initComponents();
        this.setSize(new Dimension(550, 400));
        this.mainJPanel.setSize(new Dimension(550, 400));
        this.jTabbedPane.setSize(new Dimension(550, 400));
        this.fileJDialog = new FileJDialog();
        this.fileJDialog.addFinishedListener(this);
        this.rotateJDialog = new RotateJDialog(this, false);
        }
    

        public void initComponents()
        {
        this.jToolBar1 = new JToolBar();
        this.jButton2 = new JButton();
        this.saveJButton = new JButton();
        this.jButton1 = new JButton();
        this.openJButton = new JButton();
        this.jButton3 = new JButton();
        this.jButton4 = new JButton();
        this.jButton41 = new JButton();
        this.jButton5 = new JButton();
        this.animateJButton = new JButton();
        this.playJButton = new JButton();
        this.stopJjButton = new JButton();
        this.jPanel1 = new JPanel();
        this.mainJPanel = new JPanel();
        this.jTabbedPane = new JTabbedPane();
        this.statusJPanel = new JPanel();
        MyFrame.statusJLabel = new JLabel();
        this.menuJMenuBar = new JMenuBar();
        this.fileJMenu = new JMenu();
        this.newJMenuItem = new JMenuItem();
        this.openJMenuItem = new JMenuItem();
        this.saveJMenuItem = new JMenuItem();
        this.saveAsJMenuItem = new JMenuItem();
        this.exportJMenuItem1 = new JMenuItem();
        this.exitJMenuItem = new JMenuItem();
        this.viewJMenu = new JMenu();
        this.zoomInJMenuItem = new JMenuItem();
        this.zoomOutJMenuItem = new JMenuItem();
        this.objectJMenu = new JMenu();
        this.explodeAllJMenuItem = new JMenuItem();
        this.frameJMenu = new JMenu();
        this.previousFrameJMenuItem = new JMenuItem();
        this.nextFrameJMenuItem = new JMenuItem();
        this.removeJMenuItem = new JMenuItem();
        this.copyJMenuItem1 = new JMenuItem();
        this.insertAfterJMenuItem = new JMenuItem();
        this.insertBeforeJMenuItem = new JMenuItem();
        this.generateJMenu = new JMenu();
        this.centerJMenuItem = new JMenuItem();
        this.autoDamageJMenuItem = new JMenuItem();
        this.autoExplodeJMenuItem = new JMenuItem();
        this.autoGrowJMenuItem = new JMenuItem();
        this.jMenuItem1 = new JMenuItem();
        this.autoRotateGenerationJMenuItem = new JMenuItem();
        this.autoSheildMenuItem = new JMenuItem();
        this.autoShrinkJMenuItem = new JMenuItem();
        this.jMenu1 = new JMenu();
        this.addWindowListener(new MyFrame_jAnon1(this));
        this.jButton2.setText("New");
        this.jButton2.addActionListener(new MyFrame_jAnon2(this));
        this.jToolBar1.add(this.jButton2);
        this.saveJButton.setText("Save");
        this.saveJButton.addActionListener(new MyFrame_jAnon3(this));
        this.jToolBar1.add(this.saveJButton);
        this.jButton1.setText("Export");
        this.jButton1.addActionListener(new MyFrame_jAnon4(this));
        this.jToolBar1.add(this.jButton1);
        this.openJButton.setText("Open");
        this.openJButton.addActionListener(new MyFrame_jAnon5(this));
        this.jToolBar1.add(this.openJButton);
        this.jButton3.setText("Copy");
        this.jToolBar1.add(this.jButton3);
        this.jButton4.setText("Insert Before");
        this.jToolBar1.add(this.jButton4);
        this.jButton41.setText("Insert After");
        this.jToolBar1.add(this.jButton41);
        this.jButton5.setText("Delete");
        this.jToolBar1.add(this.jButton5);
        this.animateJButton.setText("AnimateEdit");
        this.jToolBar1.add(this.animateJButton);
        this.playJButton.setText("Play");
        this.playJButton.addMouseListener(new MyFrame_jAnon6(this));
        this.jToolBar1.add(this.playJButton);
        this.stopJjButton.setText("Stop");
        this.stopJjButton.addMouseListener(new MyFrame_jAnon7(this));
        this.jToolBar1.add(this.stopJjButton);
        this.getContentPane().add(this.jToolBar1, BorderLayout.NORTH);
        this.jPanel1.setLayout(new GridLayout(1, 0));
        this.mainJPanel.setLayout(new GridLayout(1, 0));
        this.jTabbedPane.setMinimumSize(new Dimension(550, 400));
        this.jTabbedPane.addChangeListener(new MyFrame_jAnon8(this));
        this.mainJPanel.add(this.jTabbedPane);
        this.jPanel1.add(this.mainJPanel);
        this.getContentPane().add(this.jPanel1, BorderLayout.CENTER);
        this.statusJPanel.setLayout(new GridLayout(1, 0));
        MyFrame.statusJLabel.setText("Status Bar");
        this.statusJPanel.add(MyFrame.statusJLabel);
        this.getContentPane().add(this.statusJPanel, BorderLayout.SOUTH);
        this.fileJMenu.setText("File");
        this.fileJMenu.addActionListener(new MyFrame_jAnon9(this));
        this.newJMenuItem.setText("New");
        this.newJMenuItem.addActionListener(new MyFrame_jAnon10(this));
        this.fileJMenu.add(this.newJMenuItem);
        this.openJMenuItem.setText("Open");
        this.openJMenuItem.addActionListener(new MyFrame_jAnon11(this));
        this.fileJMenu.add(this.openJMenuItem);
        this.saveJMenuItem.setText("Save");
        this.saveJMenuItem.addMouseListener(new MyFrame_jAnon12(this));
        this.fileJMenu.add(this.saveJMenuItem);
        this.saveAsJMenuItem.setText("SaveAs");
        this.fileJMenu.add(this.saveAsJMenuItem);
        this.exportJMenuItem1.setText("Export");
        this.exportJMenuItem1.addActionListener(new MyFrame_jAnon13(this));
        this.fileJMenu.add(this.exportJMenuItem1);
        this.exitJMenuItem.setText("Exit");
        this.exitJMenuItem.addActionListener(new MyFrame_jAnon14(this));
        this.fileJMenu.add(this.exitJMenuItem);
        this.menuJMenuBar.add(this.fileJMenu);
        this.viewJMenu.setText("View");
        this.zoomInJMenuItem.setText("Zoom In");
        this.zoomInJMenuItem.addMouseListener(new MyFrame_jAnon15(this));
        this.viewJMenu.add(this.zoomInJMenuItem);
        this.zoomOutJMenuItem.setText("Zoom Out");
        this.zoomOutJMenuItem.addMouseListener(new MyFrame_jAnon16(this));
        this.viewJMenu.add(this.zoomOutJMenuItem);
        this.menuJMenuBar.add(this.viewJMenu);
        this.objectJMenu.setText("Objects");
        this.explodeAllJMenuItem.setText("Explode All");
        this.explodeAllJMenuItem.addMouseListener(new MyFrame_jAnon17(this));
        this.objectJMenu.add(this.explodeAllJMenuItem);
        this.menuJMenuBar.add(this.objectJMenu);
        this.frameJMenu.setText("Frame");
        this.frameJMenu.addActionListener(new MyFrame_jAnon18(this));
        this.previousFrameJMenuItem.setText("Previous");
        this.frameJMenu.add(this.previousFrameJMenuItem);
        this.nextFrameJMenuItem.setText(CommonLabels.getInstance().NEXT);
        this.frameJMenu.add(this.nextFrameJMenuItem);
        this.removeJMenuItem.setText("Remove");
        this.frameJMenu.add(this.removeJMenuItem);
        this.copyJMenuItem1.setText("Copy");
        this.frameJMenu.add(this.copyJMenuItem1);
        this.insertAfterJMenuItem.setText("Ins After");
        this.frameJMenu.add(this.insertAfterJMenuItem);
        this.insertBeforeJMenuItem.setText("Ins Before");
        this.frameJMenu.add(this.insertBeforeJMenuItem);
        this.menuJMenuBar.add(this.frameJMenu);
        this.generateJMenu.setText("Generate");
        this.centerJMenuItem.setText("Center");
        this.centerJMenuItem.addActionListener(new MyFrame_jAnon19(this));
        this.generateJMenu.add(this.centerJMenuItem);
        this.autoDamageJMenuItem.setText("Damage");
        this.generateJMenu.add(this.autoDamageJMenuItem);
        this.autoExplodeJMenuItem.setText("Explode");
        this.autoExplodeJMenuItem.addMouseListener(new MyFrame_jAnon20(this));
        this.generateJMenu.add(this.autoExplodeJMenuItem);
        this.autoGrowJMenuItem.setText("Grow");
        this.generateJMenu.add(this.autoGrowJMenuItem);
        this.jMenuItem1.setText("Mirror");
        this.jMenuItem1.addActionListener(new MyFrame_jAnon21(this));
        this.generateJMenu.add(this.jMenuItem1);
        this.autoRotateGenerationJMenuItem.setText("Rotate");
        this.autoRotateGenerationJMenuItem.addMouseListener(new MyFrame_jAnon22(this));
        this.generateJMenu.add(this.autoRotateGenerationJMenuItem);
        this.autoSheildMenuItem.setText("Shield");
        this.generateJMenu.add(this.autoSheildMenuItem);
        this.autoShrinkJMenuItem.setText("Shrink");
        this.generateJMenu.add(this.autoShrinkJMenuItem);
        this.menuJMenuBar.add(this.generateJMenu);
        this.jMenu1.setText("Help");
        this.menuJMenuBar.add(this.jMenu1);
        this.setJMenuBar(this.menuJMenuBar);
        this.pack();
        }
    

        public void explodeAllJMenuItemMousePressed(MouseEvent evt)
        {
        {
            MyCanvasEventService.fire(new MyCanvasEvent(((Object)(new MyCanvasEventSource(MyCanvasEventService.EXPLODE, null)))));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "explodeAllJMenuItemMousePressed", e);
        }
        }
    

        public void autoExplodeJMenuItemMousePressed(MouseEvent evt)
        {
        {
            MyCanvasEventService.fire(new MyCanvasEvent(((Object)(new MyCanvasEventSource(MyCanvasEventService.AUTOEXPLODE, null)))));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "autoExplodeJMenuItemMousePressed", e);
        }
        }
    

        public void stopJjButtonMousePressed(MouseEvent evt)
        {
        this.getSelectedWorkArea().stop();
        }
    

        public void playJButtonMousePressed(MouseEvent evt)
        {
        this.getSelectedWorkArea().play();
        }
    

        public void autoRotateGenerationJMenuItemMousePressed(MouseEvent evt)
        {
        this.rotateJDialog.setVisible(true);
        }
    

        public void zoomOutJMenuItemMousePressed(MouseEvent evt)
        {
        this.getSelectedWorkArea().changeZoom(-1);
        }
    

        public void zoomInJMenuItemMousePressed(MouseEvent evt)
        {
        this.getSelectedWorkArea().changeZoom(1);
        }
    

        public void openJMenuItemActionPerformed(ActionEvent evt)
        {
        this.openGraphics();
        }
    

        public void exportJMenuItem1ActionPerformed(ActionEvent evt)
        {
        this.export();
        }
    

        public void saveJMenuItemMousePressed(MouseEvent evt)
        {
        this.save();
        }
    

        public void jTabbedPaneStateChanged(ChangeEvent evt)
        {
        this.updateSelectedWorkArea();
        }
    

        public void frameJMenuActionPerformed(ActionEvent evt)
        {
        }
    

        public void exitJMenuItemActionPerformed(ActionEvent evt)
        {
        JSystem.exit(0);
        }
    

        public void newJMenuItemActionPerformed(ActionEvent evt)
        {
        this.newGraphics();
        }
    

        public void fileJMenuActionPerformed(ActionEvent evt)
        {
        }
    

        public void exitForm(WindowEvent evt)
        {
        JSystem.exit(0);
        }
    

        public void openJButtonActionPerformed(ActionEvent evt)
        {
        this.openGraphics();
        }
    

        public void jButton2ActionPerformed(ActionEvent evt)
        {
        this.newGraphics();
        }
    

        public void centerJMenuItemActionPerformed(ActionEvent evt)
        {
        {
            MyCanvasEventService.fire(new MyCanvasEvent(((Object)(new MyCanvasEventSource(MyCanvasEventService.CENTER, null)))));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "centerJMenuItemActionPerformed", e);
        }
        }
    

        public void saveJButtonActionPerformed(ActionEvent evt)
        {
        this.save();
        }
    

        public void jButton1ActionPerformed(ActionEvent evt)
        {
        this.export();
        }
    

        public void jMenuItem1ActionPerformed(ActionEvent evt)
        {
        {
            this.getSelectedWorkArea().autoMirror();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "centerJMenuItemActionPerformed", e);
        }
        }
    

        public virtual void onFiles(File[] files)
        {
        {
            this.logUtil.putF(JR.cat("Reading: ", JR.str(files)), this, "onFiles");
            for (int32 index = 0; index < ((int32)files.Count); index++)
            {
                Document document = DomHelper.getInstance().createDocument(files[index]);
                WorkAreaJPanel workAreaJPanel = new WorkAreaJPanel(new WorkAreaDom(document), this.getSize());
                workAreaJPanel.setLayout(new GridLayout(1, 1));
                this.add(((WorkAreaJPanelInterface)(Object)(workAreaJPanel)));
            }
            this.fileJDialog.setVisible(false);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onFiles", e);
        }
        }
    

        public void newGraphics()
        {
        {
            String newName = JR.cat("graphic", JR.str(MyFrame.numberOfWorkAreas));
            Dimension dim = this.getSize();
            NewWorkAreaJDialog newDialog = new NewWorkAreaJDialog(this, false, dim, newName);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LOGGING.contains(LOGGING.MENUEVENT))
            {
                this.guiLog.put(this.commonStrings.EXCEPTION, this, "newJMenuItemActionPerformed", e);
            }
        }
        }
    

        public void openGraphics()
        {
        {
            this.logUtil.putF("Starting", this, "openImageJMenuItemActionPerformed");
            this.fileJDialog.setVisible(true);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LOGGING.contains(LOGGING.MENUEVENT))
            {
                this.guiLog.put(this.commonStrings.EXCEPTION, this, "open", e);
            }
        }
        }
    

        public void export()
        {
        {
            WorkAreaJPanelInterface workAreaJPanel = ((WorkAreaJPanelInterface)(Object)(this.jTabbedPane.getSelectedComponent()));
            File file = new File(JR.cat(JR.cat(JR.cat(JR.str(MyFrame.SAVE_PATH), "/"), JR.str(workAreaJPanel.getName())), JR.str(this.JAVAEXTENSION)));
            Document document = workAreaJPanel.toDocument();
            this.logUtil.putF(JR.cat("Export: ", JR.str(DomHelper.getInstance().toString(document))), this, "exportJMenuItem1ActionPerformed");
            this.xslHelper.export(file, JR.cat(JR.cat(JR.str(MyFrame.TEMPLATE_EXPORT_PATH), "/"), JR.str(this.JAVA_TEMPLATE)), document);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LOGGING.contains(LOGGING.MENUEVENT))
            {
                this.guiLog.put(this.commonStrings.EXCEPTION, this, "export", e);
            }
        }
        }
    

        public void save()
        {
        {
            WorkAreaJPanelInterface workAreaJPanel = ((WorkAreaJPanelInterface)(Object)(this.jTabbedPane.getSelectedComponent()));
            DomHelper.getInstance().save(new File(JR.cat(JR.cat(JR.cat(JR.str(MyFrame.SAVE_PATH), "/"), JR.str(workAreaJPanel.getName())), JR.str(this.SAVEEXTENSION))), workAreaJPanel.toDocument());
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LOGGING.contains(LOGGING.MENUEVENT))
            {
                this.guiLog.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
            }
        }
        }
    

        public virtual void onHashMap(HashMap hashMap)
        {
        Object angleIncrementInteger = ((Object)(hashMap.get(JInteger.valueOf(0))));
        Object totalRotationInteger = ((Object)(hashMap.get(JInteger.valueOf(1))));
        this.getSelectedWorkArea().autoRotate(JR.intValue(angleIncrementInteger), JR.intValue(totalRotationInteger));
        }
    

        public WorkAreaJPanelInterface getSelectedWorkArea()
        {
        return ((WorkAreaJPanelInterface)(Object)(this.jTabbedPane.getSelectedComponent()));
        }
    

        public virtual void updateSelectedWorkArea()
        {
        int32 numberOfTabs = this.jTabbedPane.getTabCount();
        for (int32 index = 0; index < numberOfTabs; index++)
        {
            WorkAreaJPanelInterface workAreaJPanel = ((WorkAreaJPanelInterface)(Object)(this.jTabbedPane.getComponentAt(index)));
            workAreaJPanel.deselect();
        }
        WorkAreaJPanelInterface workAreaJPanel = ((WorkAreaJPanelInterface)(Object)(this.jTabbedPane.getSelectedComponent()));
        if (workAreaJPanel != null)
        {
            workAreaJPanel.select();
        }
        }
    

        public virtual void add(WorkAreaJPanelInterface newCanvasInterface)
        {
        {
            MyFrame.numberOfWorkAreas++;
            if (MyFrame.numberOfWorkAreas == MyFrame.MAXWORKAREAS)
            {
                { JR.Throw(new JException()); return; }
            }
            this.jTabbedPane.addTab(newCanvasInterface.getName(), ((JPanel)(Object)(newCanvasInterface)));
            this.jTabbedPane.setSelectedComponent(((JPanel)(Object)(newCanvasInterface)));
            Thread animationThread = new Thread(((Runnable)(Object)(newCanvasInterface)));
            animationThread.start();
            this.updateSelectedWorkArea();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LOGGING.contains(LOGGING.GRAPHICSCREATION))
            {
                this.guiLog.put(this.commonStrings.EXCEPTION, this, "addNewCanvas", e);
            }
        }
        }
    

        public virtual void keyPressed(KeyEvent keyEvent)
        {
        this.getSelectedWorkArea().keyPressed(keyEvent);
        }
    

        public virtual void keyReleased(KeyEvent keyEvent)
        {
        }
    

        public virtual void keyTyped(KeyEvent keyEvent)
        {
        }
    

        public static void main(String[] args)
        {
        {
            AngleFactory.getInstance();
            SmallIntegerSingletonFactory.getInstance().init();
            new MyFrame().show();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            LogUtil logUtil = LogUtil.getInstance();
            logUtil.put(CommonStrings.getInstance().EXCEPTION, null, "main", e);
        }
        }
    }

    public class MyFrame_jAnon1 : WindowAdapter
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void windowClosing(WindowEvent evt)
        {
                this.jouter.exitForm(evt);
        }
    }

    public class MyFrame_jAnon2 : ActionListener
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.jButton2ActionPerformed(evt);
        }
    }

    public class MyFrame_jAnon3 : ActionListener
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.saveJButtonActionPerformed(evt);
        }
    }

    public class MyFrame_jAnon4 : ActionListener
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.jButton1ActionPerformed(evt);
        }
    }

    public class MyFrame_jAnon5 : ActionListener
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.openJButtonActionPerformed(evt);
        }
    }

    public class MyFrame_jAnon6 : MouseAdapter
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.playJButtonMousePressed(evt);
        }
    }

    public class MyFrame_jAnon7 : MouseAdapter
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.stopJjButtonMousePressed(evt);
        }
    }

    public class MyFrame_jAnon8 : ChangeListener
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void stateChanged(ChangeEvent evt)
        {
                this.jouter.jTabbedPaneStateChanged(evt);
        }
    }

    public class MyFrame_jAnon9 : ActionListener
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.fileJMenuActionPerformed(evt);
        }
    }

    public class MyFrame_jAnon10 : ActionListener
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.newJMenuItemActionPerformed(evt);
        }
    }

    public class MyFrame_jAnon11 : ActionListener
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.openJMenuItemActionPerformed(evt);
        }
    }

    public class MyFrame_jAnon12 : MouseAdapter
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.saveJMenuItemMousePressed(evt);
        }
    }

    public class MyFrame_jAnon13 : ActionListener
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.exportJMenuItem1ActionPerformed(evt);
        }
    }

    public class MyFrame_jAnon14 : ActionListener
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.exitJMenuItemActionPerformed(evt);
        }
    }

    public class MyFrame_jAnon15 : MouseAdapter
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.zoomInJMenuItemMousePressed(evt);
        }
    }

    public class MyFrame_jAnon16 : MouseAdapter
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.zoomOutJMenuItemMousePressed(evt);
        }
    }

    public class MyFrame_jAnon17 : MouseAdapter
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.explodeAllJMenuItemMousePressed(evt);
        }
    }

    public class MyFrame_jAnon18 : ActionListener
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.frameJMenuActionPerformed(evt);
        }
    }

    public class MyFrame_jAnon19 : ActionListener
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.centerJMenuItemActionPerformed(evt);
        }
    }

    public class MyFrame_jAnon20 : MouseAdapter
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.autoExplodeJMenuItemMousePressed(evt);
        }
    }

    public class MyFrame_jAnon21 : ActionListener
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.jMenuItem1ActionPerformed(evt);
        }
    }

    public class MyFrame_jAnon22 : MouseAdapter
    {
        public MyFrame jouter;

        public this(MyFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.autoRotateGenerationJMenuItemMousePressed(evt);
        }
    }
}

