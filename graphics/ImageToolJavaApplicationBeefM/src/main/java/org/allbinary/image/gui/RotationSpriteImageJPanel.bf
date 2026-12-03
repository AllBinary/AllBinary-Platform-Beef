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

    public class RotationSpriteImageJPanel : JPanel, ImageProcessorInputCompositeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ImageStrings imageStrings;
        public ImageProcessorInput imageProcessorInput;
        public BufferedImage result;
        public JButton generateJButton;
        public JLabel jLabel1;
        public JLabel jLabel2;
        public JLabel jLabel3;
        public JPanel jPanel1;
        public JPanel jPanel2;
        public JPanel jPanel3;
        public JComboBox totalAngleJComboBox;
        public JComboBox totalFramesJComboBox;
        public JCheckBox writeOverOriginalJCheckBox;

        public void jfields_RotationSpriteImageJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.imageStrings = ImageStrings.getInstance();
        }
    

        public this(ImageProcessorInput imageProcessorInput) : base()
        {
            this.jfields_RotationSpriteImageJPanel();
        
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
        }
    

        public virtual void process()
        {
        new RotationSpriteImageJPanel_jAnon1(this).start();
        }
    

        public void initComponents()
        {
        this.jPanel1 = new RotationSpriteImageJPanel_jAnon2(this);
        this.jPanel2 = new JPanel();
        this.totalFramesJComboBox = new JComboBox();
        this.jLabel1 = new JLabel();
        this.generateJButton = new JButton();
        this.totalAngleJComboBox = new JComboBox();
        this.jLabel3 = new JLabel();
        this.writeOverOriginalJCheckBox = new JCheckBox();
        this.jPanel3 = new JPanel();
        this.jLabel2 = new JLabel();
        GroupLayout jPanel1Layout = new GroupLayout(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(0, 436, JShort.MAX_VALUE));
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(0, 227, JShort.MAX_VALUE));
        this.totalFramesJComboBox.setModel(new DefaultComboBoxModel(new String[] (CommonPhoneStrings.getInstance().FOUR, CommonPhoneStrings.getInstance().NINE, "18", "20", "36")));
        this.jLabel1.setText("Total Frames:");
        this.generateJButton.setText("Generate");
        this.generateJButton.addActionListener(new RotationSpriteImageJPanel_jAnon3(this));
        this.totalAngleJComboBox.setModel(new DefaultComboBoxModel(new String[] ("360", "90")));
        this.totalAngleJComboBox.addActionListener(new RotationSpriteImageJPanel_jAnon4(this));
        this.jLabel3.setText("Total Angle:");
        this.writeOverOriginalJCheckBox.setText("Write Over Original");
        GroupLayout jPanel2Layout = new GroupLayout(this.jPanel2);
        this.jPanel2.setLayout(jPanel2Layout);
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(8, 8, 8).add(this.jLabel1).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.totalFramesJComboBox, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.jLabel3).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.totalAngleJComboBox, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.writeOverOriginalJCheckBox).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.generateJButton).addContainerGap(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)));
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.BASELINE).add(this.jLabel1).add(this.totalFramesJComboBox, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(this.generateJButton).add(this.totalAngleJComboBox, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(this.jLabel3).add(this.writeOverOriginalJCheckBox)));
        this.jLabel2.setText("Results:");
        GroupLayout jPanel3Layout = new GroupLayout(this.jPanel3);
        this.jPanel3.setLayout(jPanel3Layout);
        jPanel3Layout.setHorizontalGroup(jPanel3Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel3Layout.createSequentialGroup().add(this.jLabel2).addContainerGap(377, JShort.MAX_VALUE)));
        jPanel3Layout.setVerticalGroup(jPanel3Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(this.jLabel2));
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(org.jdesktop.layout.GroupLayout.TRAILING, this.jPanel2, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).add(layout.createSequentialGroup().addContainerGap().add(this.jPanel3, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).addContainerGap()).add(this.jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE));
        layout.setVerticalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(layout.createSequentialGroup().add(this.jPanel2, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.UNRELATED).add(this.jPanel3, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)));
        }
    

        public void generateJButtonActionPerformed(ActionEvent evt)
        {
        this.process();
        }
    

        public void totalAngleJComboBoxActionPerformed(ActionEvent evt)
        {
        }
    

        public virtual ImageProcessorInput getImageProcessorInput()
        {
        return this.imageProcessorInput;
        }
    

        public virtual void setImageProcessorInput(ImageProcessorInput imageProcessorInput)
        {
        this.imageProcessorInput = imageProcessorInput;
        }
    }

    public class RotationSpriteImageJPanel_jAnon1 : Thread
    {
        public RotationSpriteImageJPanel jouter;

        public this(RotationSpriteImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void run()
        {
                LogUtil logUtil = LogUtil.getInstance();
                {
                    BufferedImage[] generatedBufferedImageArray = null;
                    ImageProcessorInput imageProcessorInput = this.jouter.getImageProcessorInput();
                    BufferedImage[] bufferedImageArray = imageProcessorInput.getBufferedImageArray();
                    for (int32 index = 0; index < ((int32)bufferedImageArray.Count); index++)
                    {
                        Object totalFrames = JInteger.valueOf(((String)(Object)(this.jouter.totalFramesJComboBox.getSelectedItem())));
                        Object totalAngle = JInteger.valueOf(((String)(Object)(this.jouter.totalAngleJComboBox.getSelectedItem())));
                        generatedBufferedImageArray = ImageJ2SERotationUtil.getInstance().getRotatedImages(bufferedImageArray[index], totalFrames, totalAngle);
                        this.jouter.result = ImageJ2SERotationUtil.getInstance().createSpriteImage(generatedBufferedImageArray);
                        this.jouter.getParent().repaint();
                        File file = imageProcessorInput.getFiles()[index];
                        if (!(this.jouter.writeOverOriginalJCheckBox.isSelected()))
                        {
                            String filePath = file.getAbsolutePath();
                            int32 extensionIndex = JString.indexOf(filePath, this.jouter.imageStrings.PNG_EXTENSION);
                            filePath = JR.toString(new StringMaker().append_(JString.substring(filePath, 0, extensionIndex)).append_(CommonSeps.getInstance().UNDERSCORE).append_("sprite").append_(this.jouter.imageStrings.PNG_EXTENSION));
                            logUtil.putF(JR.cat("New File Path: ", JR.str(filePath)), this, this.jouter.commonStrings.RUN);
                            file = new File(filePath);
                        }
                        bool isWritten = ImageIO.write(((RenderedImage)(Object)(this.jouter.result)), this.jouter.imageStrings.PNG, file);
                        logUtil.putF(JR.cat(JR.cat(JR.cat("File: ", JR.str(file)), " Wrote: "), JR.str(isWritten)), this, this.jouter.commonStrings.RUN);
                    }
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e);
                }
        }
    }

    public class RotationSpriteImageJPanel_jAnon2 : JPanel
    {
        public RotationSpriteImageJPanel jouter;

        public this(RotationSpriteImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void paint(Graphics graphics)
        {
                if (this.jouter.result != null)
                {
                    graphics.drawImage(this.jouter.result, 0, 0, this.jouter.result.getWidth(null), this.jouter.result.getHeight(null), null);
                }
        }
    }

    public class RotationSpriteImageJPanel_jAnon3 : ActionListener
    {
        public RotationSpriteImageJPanel jouter;

        public this(RotationSpriteImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.generateJButtonActionPerformed(evt);
        }
    }

    public class RotationSpriteImageJPanel_jAnon4 : ActionListener
    {
        public RotationSpriteImageJPanel jouter;

        public this(RotationSpriteImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.totalAngleJComboBoxActionPerformed(evt);
        }
    }
}

