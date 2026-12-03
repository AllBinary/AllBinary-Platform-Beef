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

    public class MirrorSpriteImageJPanel : JPanel, ImageProcessorInputCompositeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ImageStrings imageStrings;
        public ImageProcessorInput imageProcessorInput;
        public BufferedImage result;
        public JButton generateJButton;
        public JCheckBox horizontalJCheckBox;
        public JCheckBox imageHeightIsFrameSizeJCheckBox;
        public JLabel jLabel2;
        public JLayeredPane jLayeredPane1;
        public JPanel jPanel1;
        public JPanel jPanel2;
        public JPanel jPanel3;
        public JCheckBox verticleJCheckBox;
        public JCheckBox writeOverOriginalJCheckBox;

        public void jfields_MirrorSpriteImageJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.imageStrings = ImageStrings.getInstance();
        }
    

        public this(ImageProcessorInput imageProcessorInput) : base()
        {
            this.jfields_MirrorSpriteImageJPanel();
        
        this.logUtil.putF("Starting", this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
        }
    

        public virtual void process()
        {
        new MirrorSpriteImageJPanel_jAnon1(this).start();
        }
    

        public void initComponents()
        {
        this.jLayeredPane1 = new JLayeredPane();
        this.jPanel1 = new MirrorSpriteImageJPanel_jAnon2(this);
        this.jPanel2 = new JPanel();
        this.imageHeightIsFrameSizeJCheckBox = new JCheckBox();
        this.horizontalJCheckBox = new JCheckBox();
        this.verticleJCheckBox = new JCheckBox();
        this.writeOverOriginalJCheckBox = new JCheckBox();
        this.generateJButton = new JButton();
        this.jPanel3 = new JPanel();
        this.jLabel2 = new JLabel();
        GroupLayout jPanel1Layout = new GroupLayout(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(0, 507, JShort.MAX_VALUE));
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(0, 230, JShort.MAX_VALUE));
        this.imageHeightIsFrameSizeJCheckBox.setSelected(true);
        this.imageHeightIsFrameSizeJCheckBox.setText("Image Height Is Frame Size");
        this.imageHeightIsFrameSizeJCheckBox.setEnabled(false);
        this.imageHeightIsFrameSizeJCheckBox.addActionListener(new MirrorSpriteImageJPanel_jAnon3(this));
        this.horizontalJCheckBox.setSelected(true);
        this.horizontalJCheckBox.setText("Horizontal");
        this.horizontalJCheckBox.setEnabled(false);
        this.verticleJCheckBox.setText("Verticle");
        this.verticleJCheckBox.setEnabled(false);
        this.writeOverOriginalJCheckBox.setText("Write Over Original");
        this.generateJButton.setText("Generate");
        this.generateJButton.addActionListener(new MirrorSpriteImageJPanel_jAnon4(this));
        GroupLayout jPanel2Layout = new GroupLayout(this.jPanel2);
        this.jPanel2.setLayout(jPanel2Layout);
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().addContainerGap(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).add(this.verticleJCheckBox).addPreferredGap(org.jdesktop.layout.LayoutStyle.UNRELATED).add(this.horizontalJCheckBox).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.imageHeightIsFrameSizeJCheckBox).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.writeOverOriginalJCheckBox).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.generateJButton)));
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.BASELINE).add(this.imageHeightIsFrameSizeJCheckBox, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).add(this.horizontalJCheckBox).add(this.verticleJCheckBox).add(this.writeOverOriginalJCheckBox).add(this.generateJButton, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, 25, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE)).addContainerGap()));
        this.jLabel2.setText("Results:");
        GroupLayout jPanel3Layout = new GroupLayout(this.jPanel3);
        this.jPanel3.setLayout(jPanel3Layout);
        jPanel3Layout.setHorizontalGroup(jPanel3Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel3Layout.createSequentialGroup().add(this.jLabel2).addContainerGap(448, JShort.MAX_VALUE)));
        jPanel3Layout.setVerticalGroup(jPanel3Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(this.jLabel2));
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(org.jdesktop.layout.GroupLayout.TRAILING, layout.createSequentialGroup().addContainerGap().add(this.jPanel3, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).addContainerGap()).add(this.jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).add(layout.createSequentialGroup().add(this.jPanel2, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)));
        layout.setVerticalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(layout.createSequentialGroup().add(this.jPanel2, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, 25, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.jPanel3, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(this.jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)));
        }
    

        public void generateJButtonActionPerformed(ActionEvent evt)
        {
        this.process();
        }
    

        public void imageHeightIsFrameSizeJCheckBoxActionPerformed(ActionEvent evt)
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

    public class MirrorSpriteImageJPanel_jAnon1 : Thread
    {
        public MirrorSpriteImageJPanel jouter;

        public this(MirrorSpriteImageJPanel jouter) : base()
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
                        generatedBufferedImageArray = MirrorImageUtil.getInstance().getImages(bufferedImageArray[index], this.jouter.verticleJCheckBox.isSelected(), this.jouter.horizontalJCheckBox.isSelected());
                        this.jouter.result = BufferedImageUtil2.getInstance().createSpriteImage(generatedBufferedImageArray);
                        this.jouter.getParent().repaint();
                        File file = imageProcessorInput.getFiles()[index];
                        if (!(this.jouter.writeOverOriginalJCheckBox.isSelected()))
                        {
                            String filePath = file.getAbsolutePath();
                            int32 extensionIndex = JString.indexOf(filePath, this.jouter.imageStrings.PNG_EXTENSION);
                            filePath = JR.cat(JR.cat(JR.str(JString.substring(filePath, 0, extensionIndex)), "_mirror"), JR.str(this.jouter.imageStrings.PNG_EXTENSION));
                            logUtil.putF(JR.cat("Renamed File: ", JR.str(filePath)), this, this.jouter.commonStrings.RUN);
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

    public class MirrorSpriteImageJPanel_jAnon2 : JPanel
    {
        public MirrorSpriteImageJPanel jouter;

        public this(MirrorSpriteImageJPanel jouter) : base()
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

    public class MirrorSpriteImageJPanel_jAnon3 : ActionListener
    {
        public MirrorSpriteImageJPanel jouter;

        public this(MirrorSpriteImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.imageHeightIsFrameSizeJCheckBoxActionPerformed(evt);
        }
    }

    public class MirrorSpriteImageJPanel_jAnon4 : ActionListener
    {
        public MirrorSpriteImageJPanel jouter;

        public this(MirrorSpriteImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.generateJButtonActionPerformed(evt);
        }
    }
}

