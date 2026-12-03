// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class CanvasImageJPanel : JPanel, ImageProcessedVisitor
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public CommonSeps commonSeps;
        public ImageStrings imageStrings;
        public ImageProcessorInput imageProcessorInput;
        public BufferedImage result;
        public JButton generateJButton;
        public JTextField heightReductionTextField;
        public JTextField heightReductionTextField1;
        public JLabel jLabel4;
        public JLabel jLabel5;
        public JLabel jLabel6;
        public JLabel jLabel7;
        public JLabel jLabel8;
        public JPanel jPanel1;
        public JPanel jPanel2;
        public JTextField widthReductionTextField;
        public JTextField widthReductionTextField1;
        public JCheckBox writeOverOriginalJCheckBox;

        public void jfields_CanvasImageJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.imageStrings = ImageStrings.getInstance();
        }
    

        public this(ImageProcessorInput imageProcessorInput) : base()
        {
            this.jfields_CanvasImageJPanel();
        
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
        }
    

        public virtual void process()
        {
        new CanvasImageJPanel_jAnon1(this).start();
        }
    

        public void initComponents()
        {
        this.writeOverOriginalJCheckBox = new JCheckBox();
        this.jPanel1 = new CanvasImageJPanel_jAnon2(this);
        this.generateJButton = new JButton();
        this.jLabel4 = new JLabel();
        this.jPanel2 = new JPanel();
        this.jLabel5 = new JLabel();
        this.widthReductionTextField = new JTextField();
        this.jLabel6 = new JLabel();
        this.heightReductionTextField = new JTextField();
        this.widthReductionTextField1 = new JTextField();
        this.jLabel7 = new JLabel();
        this.jLabel8 = new JLabel();
        this.heightReductionTextField1 = new JTextField();
        this.writeOverOriginalJCheckBox.setSelected(true);
        this.writeOverOriginalJCheckBox.setText("Write Over Original");
        this.writeOverOriginalJCheckBox.addActionListener(new CanvasImageJPanel_jAnon3(this));
        GroupLayout jPanel1Layout = new GroupLayout(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 0, JShort.MAX_VALUE));
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 196, JShort.MAX_VALUE));
        this.generateJButton.setText("Generate");
        this.generateJButton.addActionListener(new CanvasImageJPanel_jAnon4(this));
        this.jLabel4.setText("Results:");
        this.jLabel5.setText("Right:");
        this.widthReductionTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.widthReductionTextField.addActionListener(new CanvasImageJPanel_jAnon5(this));
        this.jLabel6.setText("Bottom");
        this.heightReductionTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.widthReductionTextField1.setText(CommonPhoneStrings.getInstance().ZERO);
        this.widthReductionTextField1.addActionListener(new CanvasImageJPanel_jAnon6(this));
        this.jLabel7.setText("Top");
        this.jLabel8.setText("Left:");
        this.heightReductionTextField1.setText(CommonPhoneStrings.getInstance().ZERO);
        GroupLayout jPanel2Layout = new GroupLayout(this.jPanel2);
        this.jPanel2.setLayout(jPanel2Layout);
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel2Layout.createSequentialGroup().addContainerGap().addComponent(this.jLabel8).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.widthReductionTextField1, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel5).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.widthReductionTextField, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel7).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.heightReductionTextField1, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel6).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.heightReductionTextField, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE).addContainerGap(140, JShort.MAX_VALUE)));
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, jPanel2Layout.createSequentialGroup().addGap(0, 16, JShort.MAX_VALUE).addGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel6).addComponent(this.heightReductionTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel8).addComponent(this.widthReductionTextField1, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel7).addComponent(this.heightReductionTextField1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel5).addComponent(this.widthReductionTextField, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE)))));
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jPanel2, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).addGap(78, 78, 78)).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(this.jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jLabel4).addGroup(layout.createSequentialGroup().addComponent(this.writeOverOriginalJCheckBox).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.generateJButton))).addGap(0, 0, JShort.MAX_VALUE))).addContainerGap()));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jPanel2, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.generateJButton).addComponent(this.writeOverOriginalJCheckBox)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel4).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)));
        }
    

        public void writeOverOriginalJCheckBoxActionPerformed(ActionEvent evt)
        {
        }
    

        public void generateJButtonActionPerformed(ActionEvent evt)
        {
        this.process();
        }
    

        public void widthReductionTextFieldActionPerformed(ActionEvent evt)
        {
        }
    

        public void widthReductionTextField1ActionPerformed(ActionEvent evt)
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
    

        public virtual void visit(BufferedImage generatedBufferedImage, String name, int32 index)
        {
        this.logUtil.putF(this.commonStrings.VISIT, this, this.commonStrings.VISIT);
        this.result = generatedBufferedImage;
        this.getParent().repaint();
        File file = this.imageProcessorInput.getFiles()[index];
        if (!(this.writeOverOriginalJCheckBox.isSelected()))
        {
            String filePath = file.getAbsolutePath();
            int32 extensionIndex = JString.indexOf(filePath, this.imageStrings.PNG_EXTENSION);
            filePath = JR.toString(new StringMaker().append_(JString.substring(filePath, 0, extensionIndex)).append_(this.commonSeps.UNDERSCORE).append_(name).append_(this.imageStrings.PNG_EXTENSION));
            file = new File(filePath);
        }
        bool isWritten = ImageIO.write(((RenderedImage)(Object)(this.result)), this.imageStrings.PNG, file);
        this.logUtil.putF(JR.toString(new StringMaker().append_("File: ").append_(StringUtil.getInstance().toString(file)).append_(" Wrote: ").appendboolean(isWritten)), this, this.commonStrings.RUN);
        }
    }

    public class CanvasImageJPanel_jAnon1 : Thread
    {
        public CanvasImageJPanel jouter;

        public this(CanvasImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void run()
        {
                LogUtil logUtil = LogUtil.getInstance();
                {
                    CanvasTrimUtil canvasTrimUtil = CanvasTrimUtil.getInstance();
                    CanvasExpandUtil canvasExpandUtil = CanvasExpandUtil.getInstance();
                    int32 leftReduction = JInteger.valueOf(this.jouter.widthReductionTextField1.getText());
                    int32 topReduction = JInteger.valueOf(this.jouter.heightReductionTextField1.getText());
                    int32 widthReduction = JInteger.valueOf(this.jouter.widthReductionTextField.getText());
                    int32 heightReduction = JInteger.valueOf(this.jouter.heightReductionTextField.getText());
                    if ((((leftReduction <= 0) || (topReduction <= 0)) || (widthReduction <= 0)) || (heightReduction <= 0))
                    {
                        canvasTrimUtil.process(this.jouter.getImageProcessorInput(), -((leftReduction)), -((topReduction)), -((widthReduction)), -((heightReduction)), this.jouter);
                    }
                    else
                    {
                        canvasExpandUtil.process(this.jouter.getImageProcessorInput(), leftReduction, topReduction, this.jouter);
                    }
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e);
                }
        }
    }

    public class CanvasImageJPanel_jAnon2 : JPanel
    {
        public CanvasImageJPanel jouter;

        public this(CanvasImageJPanel jouter) : base()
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

    public class CanvasImageJPanel_jAnon3 : ActionListener
    {
        public CanvasImageJPanel jouter;

        public this(CanvasImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.writeOverOriginalJCheckBoxActionPerformed(evt);
        }
    }

    public class CanvasImageJPanel_jAnon4 : ActionListener
    {
        public CanvasImageJPanel jouter;

        public this(CanvasImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.generateJButtonActionPerformed(evt);
        }
    }

    public class CanvasImageJPanel_jAnon5 : ActionListener
    {
        public CanvasImageJPanel jouter;

        public this(CanvasImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.widthReductionTextFieldActionPerformed(evt);
        }
    }

    public class CanvasImageJPanel_jAnon6 : ActionListener
    {
        public CanvasImageJPanel jouter;

        public this(CanvasImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.widthReductionTextField1ActionPerformed(evt);
        }
    }
}

