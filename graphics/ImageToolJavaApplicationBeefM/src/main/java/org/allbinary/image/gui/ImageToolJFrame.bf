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

    public class ImageToolJFrame : JFrame, FileJDialogListenerInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public FileJDialog fileJDialog;
        public ImageProcessorInput imageProcessorInput;
        public JDialog analysisActionJDialog;
        public JMenuItem analyzeJMenuItem;
        public JLabel blueJLabel;
        public JLabel colorRangeJLabel;
        public JMenuItem createStripImageJMenuItem;
        public JMenu fileJMenu;
        public JMenuItem generateSpriteSplitterMenuItem;
        public JMenuItem generateRotationMenuItem;
        public JMenuItem generateMirrorSpriteMenuItem;
        public JMenuItem generateRotationSpriteJMenuItem;
        public JLabel greenJLabel;
        public JPanel jPanel1;
        public JMenuBar mainJMenuBar;
        public JTextField maxBlueJTextField;
        public JTextField maxGreenJTextField;
        public JLabel maxJLabel;
        public JTextField maxRedJTextField;
        public JTextField minBlueJTextField;
        public JTextField minGreenJTextField;
        public JLabel minJLabel;
        public JTextField minRedJTextField;
        public JMenuItem mirrorJMenuItem;
        public JButton okJButton;
        public JMenuItem openImageJMenuItem;
        public JMenu processingJMenu;
        public JLabel redJLabel;
        public JMenuItem scaleImagesJMenuItem;
        public JMenuItem canvasImagesJMenuItem;
        public JMenuItem createIconImagesJMenuItem;
        public JLabel titleJLabel;
        public static ImageProcessorInputCompositeInterface imageProcessorInputCompositeInterface;

        public void jfields_ImageToolJFrame()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_ImageToolJFrame();
        this.initComponents();
        CommonPhoneStrings commonPhoneStrings = CommonPhoneStrings.getInstance();
        this.setSize(640, 480);
        this.getMaxRedJTextField().setText("255");
        this.getMaxGreenJTextField().setText("255");
        this.getMaxBlueJTextField().setText("255");
        this.getMinRedJTextField().setText(commonPhoneStrings.ZERO);
        this.getMinGreenJTextField().setText(commonPhoneStrings.ZERO);
        this.getMinBlueJTextField().setText(commonPhoneStrings.ZERO);
        this.fileJDialog = new FileJDialog();
        this.fileJDialog.addFinishedListener(this);
        }
    

        public void initComponents()
        {
        this.analysisActionJDialog = new JDialog();
        this.titleJLabel = new JLabel();
        this.colorRangeJLabel = new JLabel();
        this.redJLabel = new JLabel();
        this.minJLabel = new JLabel();
        this.maxJLabel = new JLabel();
        this.greenJLabel = new JLabel();
        this.blueJLabel = new JLabel();
        this.minRedJTextField = new JTextField();
        this.maxRedJTextField = new JTextField();
        this.maxGreenJTextField = new JTextField();
        this.minBlueJTextField = new JTextField();
        this.maxBlueJTextField = new JTextField();
        this.okJButton = new JButton();
        this.minGreenJTextField = new JTextField();
        this.jPanel1 = new JPanel();
        this.mainJMenuBar = new JMenuBar();
        this.fileJMenu = new JMenu();
        this.openImageJMenuItem = new JMenuItem();
        this.processingJMenu = new JMenu();
        this.analyzeJMenuItem = new JMenuItem();
        this.generateSpriteSplitterMenuItem = new JMenuItem();
        this.generateRotationMenuItem = new JMenuItem();
        this.generateMirrorSpriteMenuItem = new JMenuItem();
        this.generateRotationSpriteJMenuItem = new JMenuItem();
        this.createStripImageJMenuItem = new JMenuItem();
        this.mirrorJMenuItem = new JMenuItem();
        this.scaleImagesJMenuItem = new JMenuItem();
        this.canvasImagesJMenuItem = new JMenuItem();
        this.createIconImagesJMenuItem = new JMenuItem();
        this.analysisActionJDialog.setMinimumSize(new Dimension(350, 250));
        this.titleJLabel.setText("              Color At Action Options            ");
        this.colorRangeJLabel.setText("Color Range");
        this.redJLabel.setText("Red:");
        this.minJLabel.setText("Minimum");
        this.maxJLabel.setText("Maximum");
        this.greenJLabel.setText("Green:");
        this.blueJLabel.setText("Blue:");
        this.okJButton.setText("OK");
        this.okJButton.addActionListener(new ImageToolJFrame_jAnon1(this));
        GroupLayout analysisActionJDialogLayout = new GroupLayout(this.analysisActionJDialog.getContentPane());
        this.analysisActionJDialog.getContentPane().setLayout(analysisActionJDialogLayout);
        analysisActionJDialogLayout.setHorizontalGroup(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(analysisActionJDialogLayout.createSequentialGroup().addContainerGap().add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(analysisActionJDialogLayout.createSequentialGroup().add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(this.blueJLabel).add(this.greenJLabel).add(this.redJLabel).add(this.colorRangeJLabel)).add(29, 29, 29).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(org.jdesktop.layout.GroupLayout.TRAILING, this.minJLabel, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, 58, JShort.MAX_VALUE).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.TRAILING, false).add(org.jdesktop.layout.GroupLayout.LEADING, this.minBlueJTextField).add(org.jdesktop.layout.GroupLayout.LEADING, this.minGreenJTextField).add(org.jdesktop.layout.GroupLayout.LEADING, this.minRedJTextField, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, 42, JShort.MAX_VALUE).add(org.jdesktop.layout.GroupLayout.LEADING, this.okJButton))).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.TRAILING).add(org.jdesktop.layout.GroupLayout.LEADING, analysisActionJDialogLayout.createSequentialGroup().add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.TRAILING, false).add(org.jdesktop.layout.GroupLayout.LEADING, this.maxRedJTextField).add(org.jdesktop.layout.GroupLayout.LEADING, analysisActionJDialogLayout.createSequentialGroup().add(1, 1, 1).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(this.maxBlueJTextField).add(this.maxGreenJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, 43, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE)))).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED, 17, JShort.MAX_VALUE)).add(org.jdesktop.layout.GroupLayout.LEADING, this.maxJLabel, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, 61, JShort.MAX_VALUE)).addContainerGap()).add(org.jdesktop.layout.GroupLayout.TRAILING, analysisActionJDialogLayout.createSequentialGroup().add(this.titleJLabel).add(25, 25, 25)))));
        analysisActionJDialogLayout.setVerticalGroup(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(analysisActionJDialogLayout.createSequentialGroup().add(this.titleJLabel).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.BASELINE).add(this.minJLabel).add(this.colorRangeJLabel).add(this.maxJLabel)).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.TRAILING).add(this.redJLabel).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.BASELINE).add(this.minRedJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(this.maxRedJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE))).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.TRAILING).add(this.greenJLabel).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.BASELINE).add(this.minGreenJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(this.maxGreenJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE))).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.TRAILING).add(this.blueJLabel).add(analysisActionJDialogLayout.createParallelGroup(org.jdesktop.layout.GroupLayout.BASELINE).add(this.minBlueJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(this.maxBlueJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE))).add(16, 16, 16).add(this.okJButton).addContainerGap(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)));
        this.setDefaultCloseOperation(WindowConstants.EXIT_ON_CLOSE);
        this.getContentPane().setLayout(new GridLayout(1, 0));
        this.jPanel1.setLayout(new GridLayout(1, 0));
        this.getContentPane().add(this.jPanel1);
        this.fileJMenu.setText("File");
        this.fileJMenu.addActionListener(new ImageToolJFrame_jAnon2(this));
        this.openImageJMenuItem.setText("Open");
        this.openImageJMenuItem.addActionListener(new ImageToolJFrame_jAnon3(this));
        this.fileJMenu.add(this.openImageJMenuItem);
        this.mainJMenuBar.add(this.fileJMenu);
        this.processingJMenu.setText("Processing");
        this.processingJMenu.addActionListener(new ImageToolJFrame_jAnon4(this));
        this.analyzeJMenuItem.setText("Image Analyze");
        this.analyzeJMenuItem.addActionListener(new ImageToolJFrame_jAnon5(this));
        this.processingJMenu.add(this.analyzeJMenuItem);
        this.generateMirrorSpriteMenuItem.setText("Mirror Sprite Generator");
        this.generateMirrorSpriteMenuItem.addActionListener(new ImageToolJFrame_jAnon6(this));
        this.processingJMenu.add(this.generateMirrorSpriteMenuItem);
        this.generateRotationSpriteJMenuItem.setText("Rotation Sprite Generator");
        this.generateRotationSpriteJMenuItem.addActionListener(new ImageToolJFrame_jAnon7(this));
        this.processingJMenu.add(this.generateRotationSpriteJMenuItem);
        this.generateSpriteSplitterMenuItem.setText("Sprite Splitter Generator");
        this.generateSpriteSplitterMenuItem.addActionListener(new ImageToolJFrame_jAnon8(this));
        this.processingJMenu.add(this.generateSpriteSplitterMenuItem);
        this.generateRotationMenuItem.setText("Rotate Image Generator");
        this.generateRotationMenuItem.addActionListener(new ImageToolJFrame_jAnon9(this));
        this.processingJMenu.add(this.generateRotationMenuItem);
        this.createStripImageJMenuItem.setText("Multi Image Unifier");
        this.createStripImageJMenuItem.addActionListener(new ImageToolJFrame_jAnon10(this));
        this.processingJMenu.add(this.createStripImageJMenuItem);
        this.mirrorJMenuItem.setText("Mirror Image(s)");
        this.mirrorJMenuItem.addActionListener(new ImageToolJFrame_jAnon11(this));
        this.processingJMenu.add(this.mirrorJMenuItem);
        this.scaleImagesJMenuItem.setText("Scale Image(s)");
        this.scaleImagesJMenuItem.addActionListener(new ImageToolJFrame_jAnon12(this));
        this.processingJMenu.add(this.scaleImagesJMenuItem);
        this.canvasImagesJMenuItem.setText("Canvas Image(s)");
        this.canvasImagesJMenuItem.addActionListener(new ImageToolJFrame_jAnon13(this));
        this.processingJMenu.add(this.canvasImagesJMenuItem);
        this.createIconImagesJMenuItem.setText("Create Icon Image(s)");
        this.createIconImagesJMenuItem.addActionListener(new ImageToolJFrame_jAnon14(this));
        this.processingJMenu.add(this.createIconImagesJMenuItem);
        this.mainJMenuBar.add(this.processingJMenu);
        this.setJMenuBar(this.mainJMenuBar);
        this.pack();
        }
    

        public void createStripImageJMenuItemActionPerformed(ActionEvent evt)
        {
        {
            ImageUnifierJPanel imageUnifierJPanel = new ImageUnifierJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(imageUnifierJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = imageUnifierJPanel;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "createStripImageJMenuItemActionPerformed", e);
        }
        }
    

        public void okJButtonActionPerformed(ActionEvent evt)
        {
        {
            this.logUtil.putF("Starting", this, "okJButtonActionPerformed");
            ImageAnalysisResults[] imageAnalysisResultsArray = ImageAnalysis.getInstance().process(this.imageProcessorInput.getBufferedImageArray(), this.getColorRangeInterface());
            this.jPanel1.removeAll();
            this.jPanel1.add(new ImageAnalysisResultsJPanel(imageAnalysisResultsArray));
            this.jPanel1.updateUI();
            this.analysisActionJDialog.setVisible(false);
            ImageToolJFrame.imageProcessorInputCompositeInterface = null;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "okJButtonActionPerformed", e);
        }
        }
    

        public void processingJMenuActionPerformed(ActionEvent evt)
        {
        }
    

        public void openImageJMenuItemActionPerformed(ActionEvent evt)
        {
        {
            this.logUtil.putF("Starting", this, "openImageJMenuItemActionPerformed");
            this.fileJDialog.setVisible(true);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "openImageJMenuItemActionPerformed", e);
        }
        }
    

        public virtual void onFiles(File[] files)
        {
        {
            this.logUtil.putF(JR.cat(JR.cat("Reading ", JR.str(((int32)files.Count))), " files."), this, "onFiles");
            Arrays.sort(files, new ImageToolJFrame_jAnon15(this));
            BufferedImage[] bufferedImageArray = new BufferedImage[((int32)files.Count)];
            for (int32 index = 0; index < ((int32)files.Count); index++)
            {
                bufferedImageArray[index] = ImageIO.read(files[index]);
                if (bufferedImageArray[index] == null)
                {
                    { JR.Throw(new JException(JR.cat("Unable to read file: ", JR.str(files[index].getPath())))); return; }
                }
            }
            this.imageProcessorInput = new ImageProcessorInput(files, bufferedImageArray);
            this.fileJDialog.setVisible(false);
            if (ImageToolJFrame.imageProcessorInputCompositeInterface != null)
            {
                ImageToolJFrame.imageProcessorInputCompositeInterface.setImageProcessorInput(this.imageProcessorInput);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onFiles", e);
        }
        }
    

        public void fileJMenuActionPerformed(ActionEvent evt)
        {
        }
    

        public void analyzeJMenuItemActionPerformed(ActionEvent evt)
        {
        {
            this.logUtil.putF("Starting", this, "analyzeJMenuItemActionPerformed");
            this.analysisActionJDialog.setVisible(true);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "analyzeJMenuItemActionPerformed", e);
        }
        }
    

        public void generateRotationSpriteJMenuItemActionPerformed(ActionEvent evt)
        {
        {
            this.logUtil.putF("Starting", this, "generateRotationSpriteJMenuItemActionPerformed");
            RotationSpriteImageJPanel spriteImageJPanel = new RotationSpriteImageJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(spriteImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = spriteImageJPanel;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateRotationSpriteJMenuItemActionPerformed", e);
        }
        }
    

        public void generateSpriteSplitterMenuItemActionPerformed(ActionEvent evt)
        {
        {
            this.logUtil.putF("Starting", this, "generateRotationSpriteJMenuItemActionPerformed");
            SpriteSplitterImageJPanel imageJPanel = new SpriteSplitterImageJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(imageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = imageJPanel;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateRotationMenuItemActionPerformed", e);
        }
        }
    

        public void generateRotationMenuItemActionPerformed(ActionEvent evt)
        {
        {
            this.logUtil.putF("Starting", this, "generateRotationSpriteJMenuItemActionPerformed");
            RotationImageJPanel rotationImageJPanel = new RotationImageJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(rotationImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = rotationImageJPanel;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateRotationMenuItemActionPerformed", e);
        }
        }
    

        public void scaleImagesJMenuItemActionPerformed(ActionEvent evt)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "scaleImagesJMenuItemActionPerformed");
            ResizeImageJPanel resizeImageJPanel = new ResizeImageJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(resizeImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = resizeImageJPanel;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "scaleImagesJMenuItemActionPerformed", e);
        }
        }
    

        public void createIconsJMenuItemActionPerformed(ActionEvent evt)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "createIconsJMenuItemActionPerformed");
            CreateIconImagesJPanel createIconImagesJPanel = new CreateIconImagesJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(createIconImagesJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = createIconImagesJPanel;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "scaleImagesJMenuItemActionPerformed", e);
        }
        }
    

        public void canvasImagesJMenuItemActionPerformed(ActionEvent evt)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "canvasImagesJMenuItemActionPerformed");
            CanvasImageJPanel resizeImageJPanel = new CanvasImageJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(resizeImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = resizeImageJPanel;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "scaleImagesJMenuItemActionPerformed", e);
        }
        }
    

        public void generateMirrorSpriteMenuItemActionPerformed(ActionEvent evt)
        {
        {
            this.logUtil.putF("Starting", this, "generateMirrorSpriteJMenuItemActionPerformed");
            MirrorSpriteImageJPanel spriteImageJPanel = new MirrorSpriteImageJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(spriteImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = spriteImageJPanel;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateMirrorSpriteJMenuItemActionPerformed", e);
        }
        }
    

        public void mirrorJMenuItemActionPerformed(ActionEvent evt)
        {
        {
            this.logUtil.putF("Starting", this, "generateMirrorJMenuItemActionPerformed");
            MirrorImageJPanel mirrorImageJPanel = new MirrorImageJPanel(this.imageProcessorInput);
            this.jPanel1.removeAll();
            this.jPanel1.add(mirrorImageJPanel);
            this.jPanel1.updateUI();
            ImageToolJFrame.imageProcessorInputCompositeInterface = mirrorImageJPanel;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateMirrorJMenuItemActionPerformed", e);
        }
        }
    

        public ColorRangeInterface getColorRangeInterface()
        {
        ColorRangeInterface colorRangeInterface = ((ColorRangeInterface)(Object)(new ColorRange()));
        colorRangeInterface.setMinRed(JR.intValue(JR.boxInteger(this.getMinRedJTextField().getText())));
        colorRangeInterface.setMaxRed(JR.intValue(JR.boxInteger(this.getMaxRedJTextField().getText())));
        colorRangeInterface.setMinGreen(JR.intValue(JR.boxInteger(this.getMinGreenJTextField().getText())));
        colorRangeInterface.setMaxGreen(JR.intValue(JR.boxInteger(this.getMaxGreenJTextField().getText())));
        colorRangeInterface.setMinBlue(JR.intValue(JR.boxInteger(this.getMinBlueJTextField().getText())));
        colorRangeInterface.setMaxBlue(JR.intValue(JR.boxInteger(this.getMaxBlueJTextField().getText())));
        return colorRangeInterface;
        }
    

        public virtual JTextField getMaxBlueJTextField()
        {
        return this.maxBlueJTextField;
        }
    

        public virtual void setMaxBlueJTextField(JTextField maxBlueJTextField)
        {
        this.maxBlueJTextField = this.maxBlueJTextField;
        }
    

        public virtual JTextField getMaxGreenJTextField()
        {
        return this.maxGreenJTextField;
        }
    

        public virtual void setMaxGreenJTextField(JTextField maxGreenJTextField)
        {
        this.maxGreenJTextField = this.maxGreenJTextField;
        }
    

        public virtual JTextField getMaxRedJTextField()
        {
        return this.maxRedJTextField;
        }
    

        public virtual void setMaxRedJTextField(JTextField maxRedJTextField)
        {
        this.maxRedJTextField = this.maxRedJTextField;
        }
    

        public virtual JTextField getMinBlueJTextField()
        {
        return this.minBlueJTextField;
        }
    

        public virtual void setMinBlueJTextField(JTextField minBlueJTextField)
        {
        this.minBlueJTextField = this.minBlueJTextField;
        }
    

        public virtual JTextField getMinGreenJTextField()
        {
        return this.minGreenJTextField;
        }
    

        public virtual void setMinGreenJTextField(JTextField minGreenJTextField)
        {
        this.minGreenJTextField = this.minGreenJTextField;
        }
    

        public virtual JTextField getMinRedJTextField()
        {
        return this.minRedJTextField;
        }
    

        public virtual void setMinRedJTextField(JTextField minRedJTextField)
        {
        this.minRedJTextField = this.minRedJTextField;
        }
    }

    public class ImageToolJFrame_jAnon1 : ActionListener
    {
        public ImageToolJFrame jouter;

        public this(ImageToolJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.okJButtonActionPerformed(evt);
        }
    }

    public class ImageToolJFrame_jAnon2 : ActionListener
    {
        public ImageToolJFrame jouter;

        public this(ImageToolJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.fileJMenuActionPerformed(evt);
        }
    }

    public class ImageToolJFrame_jAnon3 : ActionListener
    {
        public ImageToolJFrame jouter;

        public this(ImageToolJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.openImageJMenuItemActionPerformed(evt);
        }
    }

    public class ImageToolJFrame_jAnon4 : ActionListener
    {
        public ImageToolJFrame jouter;

        public this(ImageToolJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.processingJMenuActionPerformed(evt);
        }
    }

    public class ImageToolJFrame_jAnon5 : ActionListener
    {
        public ImageToolJFrame jouter;

        public this(ImageToolJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.analyzeJMenuItemActionPerformed(evt);
        }
    }

    public class ImageToolJFrame_jAnon6 : ActionListener
    {
        public ImageToolJFrame jouter;

        public this(ImageToolJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.generateMirrorSpriteMenuItemActionPerformed(evt);
        }
    }

    public class ImageToolJFrame_jAnon7 : ActionListener
    {
        public ImageToolJFrame jouter;

        public this(ImageToolJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.generateRotationSpriteJMenuItemActionPerformed(evt);
        }
    }

    public class ImageToolJFrame_jAnon8 : ActionListener
    {
        public ImageToolJFrame jouter;

        public this(ImageToolJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.generateSpriteSplitterMenuItemActionPerformed(evt);
        }
    }

    public class ImageToolJFrame_jAnon9 : ActionListener
    {
        public ImageToolJFrame jouter;

        public this(ImageToolJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.generateRotationMenuItemActionPerformed(evt);
        }
    }

    public class ImageToolJFrame_jAnon10 : ActionListener
    {
        public ImageToolJFrame jouter;

        public this(ImageToolJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.createStripImageJMenuItemActionPerformed(evt);
        }
    }

    public class ImageToolJFrame_jAnon11 : ActionListener
    {
        public ImageToolJFrame jouter;

        public this(ImageToolJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.mirrorJMenuItemActionPerformed(evt);
        }
    }

    public class ImageToolJFrame_jAnon12 : ActionListener
    {
        public ImageToolJFrame jouter;

        public this(ImageToolJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.scaleImagesJMenuItemActionPerformed(evt);
        }
    }

    public class ImageToolJFrame_jAnon13 : ActionListener
    {
        public ImageToolJFrame jouter;

        public this(ImageToolJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.canvasImagesJMenuItemActionPerformed(evt);
        }
    }

    public class ImageToolJFrame_jAnon14 : ActionListener
    {
        public ImageToolJFrame jouter;

        public this(ImageToolJFrame jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.createIconsJMenuItemActionPerformed(evt);
        }
    }

    public class ImageToolJFrame_jAnon15 : Comparator
    {
        public ImageToolJFrame jouter;

        public this(ImageToolJFrame jouter)
        {
            this.jouter = jouter;
        }

        public int32 compare(File file1, File file2)
        {
                    int32 fileNameIndexValue1 = this.extractIndexNumberIfAnyFromFileName(file1.getName());
                    int32 fileNameIndexValue2 = this.extractIndexNumberIfAnyFromFileName(file2.getName());
                    return fileNameIndexValue1 - fileNameIndexValue2;
        }

        public int32 extractIndexNumberIfAnyFromFileName(String name)
        {
                    int32 i = 0;
                    {
                        int32 start = JString.lastIndexOf(name, (int32)(((char16)'_'))) + 1;
                        int32 end = JString.lastIndexOf(name, (int32)(((char16)'.')));
                        String number = JString.substring(name, start, end);
                        i = JInteger.parseInt(number);
                    }
                    if (JR.jcatching)
                    {
                        JException e = (JException)(JR.jcaught);
                        i = 0;
                    }
                    return i;
        }
    }
}

