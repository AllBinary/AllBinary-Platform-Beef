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

    public class SpriteSplitterImageJPanel : JPanel, ImageProcessedVisitor
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public CommonSeps commonSeps;
        public ImageStrings imageStrings;
        public ImageProcessorInput imageProcessorInput;
        public BufferedImage result;
        public JButton generateJButton;
        public JTextField heightReductionTextField;
        public JTextField increaseHeightTextField;
        public JTextField increaseWidthTextField;
        public JLabel jLabel1;
        public JLabel jLabel2;
        public JLabel jLabel3;
        public JLabel jLabel4;
        public JLabel jLabel5;
        public JLabel jLabel6;
        public JLabel jLabel7;
        public JLabel jLabel8;
        public JPanel jPanel1;
        public JPanel jPanel2;
        public JComboBox spriteTypeJComboBox;
        public JComboBox totalAnimationsJComboBox;
        public JComboBox totalFramesJComboBox;
        public JTextField widthReductionTextField;
        public JCheckBox writeOverOriginalJCheckBox;

        public void jfields_SpriteSplitterImageJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.imageStrings = ImageStrings.getInstance();
        }
    

        public this(ImageProcessorInput imageProcessorInput) : base()
        {
            this.jfields_SpriteSplitterImageJPanel();
        
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
        }
    

        public virtual void process()
        {
        new SpriteSplitterImageJPanel_jAnon1(this).start();
        }
    

        public void initComponents()
        {
        this.writeOverOriginalJCheckBox = new JCheckBox();
        this.widthReductionTextField = new JTextField();
        this.jLabel5 = new JLabel();
        this.jPanel1 = new SpriteSplitterImageJPanel_jAnon2(this);
        this.jLabel4 = new JLabel();
        this.jLabel6 = new JLabel();
        this.heightReductionTextField = new JTextField();
        this.generateJButton = new JButton();
        this.jPanel2 = new JPanel();
        this.jLabel1 = new JLabel();
        this.totalFramesJComboBox = new JComboBox();
        int32 size = 70;
        String[] animationStringArray2 = new String[size - 1];
        for (int32 index = 1; index < size; index++)
        {
            animationStringArray2[index - 1] = JInteger.toString(index);
        }
        this.totalFramesJComboBox.setModel(new DefaultComboBoxModel(animationStringArray2));
        this.jLabel2 = new JLabel();
        this.totalAnimationsJComboBox = new JComboBox();
        String[] animationStringArray = new String[size - 1];
        for (int32 index = 1; index < size; index++)
        {
            animationStringArray[index - 1] = JInteger.toString(index);
        }
        this.totalAnimationsJComboBox.setModel(new DefaultComboBoxModel(animationStringArray));
        this.jLabel3 = new JLabel();
        this.spriteTypeJComboBox = new JComboBox();
        this.spriteTypeJComboBox.setModel(new DefaultComboBoxModel(new String[] (SpriteSplitterUtil.getInstance().DIRECTIONAL_ANIMATIONS, SpriteSplitterUtil.getInstance().HORIZONTAL_ANIMATIONS, SpriteSplitterUtil.getInstance().HORIZONTAL_SPRITE)));
        this.jLabel7 = new JLabel();
        this.increaseWidthTextField = new JTextField();
        this.jLabel8 = new JLabel();
        this.increaseHeightTextField = new JTextField();
        this.writeOverOriginalJCheckBox.setText("Write Over Original");
        this.writeOverOriginalJCheckBox.addActionListener(new SpriteSplitterImageJPanel_jAnon3(this));
        this.widthReductionTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.widthReductionTextField.addActionListener(new SpriteSplitterImageJPanel_jAnon4(this));
        this.jLabel5.setText("Less Width:");
        this.jLabel4.setText("Results:");
        GroupLayout jPanel1Layout = new GroupLayout(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addComponent(this.jLabel4).addGap(0, 0, JShort.MAX_VALUE)));
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addComponent(this.jLabel4).addGap(0, 184, JShort.MAX_VALUE)));
        this.jLabel6.setText("Less Height:");
        this.heightReductionTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.generateJButton.setText("Generate");
        this.generateJButton.addActionListener(new SpriteSplitterImageJPanel_jAnon5(this));
        this.jLabel1.setText("Row Total:");
        this.totalFramesJComboBox.setSelectedIndex(1);
        this.totalFramesJComboBox.addActionListener(new SpriteSplitterImageJPanel_jAnon6(this));
        this.jLabel2.setText("Column Total :");
        this.totalAnimationsJComboBox.setSelectedIndex(3);
        this.totalAnimationsJComboBox.addActionListener(new SpriteSplitterImageJPanel_jAnon7(this));
        this.jLabel3.setText("Type:");
        this.spriteTypeJComboBox.addActionListener(new SpriteSplitterImageJPanel_jAnon8(this));
        GroupLayout jPanel2Layout = new GroupLayout(this.jPanel2);
        this.jPanel2.setLayout(jPanel2Layout);
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, jPanel2Layout.createSequentialGroup().addContainerGap().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.totalFramesJComboBox, GroupLayout.PREFERRED_SIZE, 48, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel2).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.totalAnimationsJComboBox, GroupLayout.PREFERRED_SIZE, 39, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel3).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.spriteTypeJComboBox, GroupLayout.PREFERRED_SIZE, 172, GroupLayout.PREFERRED_SIZE).addContainerGap(GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)));
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel2Layout.createSequentialGroup().addContainerGap(GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).addGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.totalFramesJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel2).addComponent(this.totalAnimationsJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel3).addComponent(this.spriteTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))));
        this.jLabel7.setText("More Width:");
        this.increaseWidthTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.increaseWidthTextField.addActionListener(new SpriteSplitterImageJPanel_jAnon9(this));
        this.jLabel8.setText("More Height:");
        this.increaseHeightTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jPanel2, GroupLayout.PREFERRED_SIZE, 415, JShort.MAX_VALUE).addGap(78, 78, 78)).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.writeOverOriginalJCheckBox).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.generateJButton)).addGroup(layout.createSequentialGroup().addComponent(this.jLabel5).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.widthReductionTextField, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel6).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.heightReductionTextField, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel7).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.increaseWidthTextField, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel8).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.increaseHeightTextField, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE))).addGap(0, 0, JShort.MAX_VALUE))).addContainerGap()));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jPanel2, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel7).addComponent(this.increaseWidthTextField, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel8).addComponent(this.increaseHeightTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel5).addComponent(this.widthReductionTextField, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel6).addComponent(this.heightReductionTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.writeOverOriginalJCheckBox).addComponent(this.generateJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)));
        }
    

        public void writeOverOriginalJCheckBoxActionPerformed(ActionEvent evt)
        {
        }
    

        public void generateJButtonActionPerformed(ActionEvent evt)
        {
        this.process();
        }
    

        public void spriteTypeJComboBoxActionPerformed(ActionEvent evt)
        {
        SpriteSplitterUtil spriteSplitterUtil = SpriteSplitterUtil.getInstance();
        this.jLabel1.setText(spriteSplitterUtil.ANIMATIONS_LABELS[this.spriteTypeJComboBox.getSelectedIndex()]);
        this.jLabel2.setText(spriteSplitterUtil.ANIMATIONS_LABELS[this.spriteTypeJComboBox.getSelectedIndex() + 1]);
        }
    

        public void totalAnimationsJComboBoxActionPerformed(ActionEvent evt)
        {
        }
    

        public void totalFramesJComboBoxActionPerformed(ActionEvent evt)
        {
        }
    

        public void widthReductionTextFieldActionPerformed(ActionEvent evt)
        {
        }
    

        public void increaseWidthTextFieldActionPerformed(ActionEvent evt)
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

    public class SpriteSplitterImageJPanel_jAnon1 : Thread
    {
        public SpriteSplitterImageJPanel jouter;

        public this(SpriteSplitterImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void run()
        {
                LogUtil logUtil = LogUtil.getInstance();
                {
                    SpriteSplitterUtil spriteSplitterUtil = SpriteSplitterUtil.getInstance();
                    String spriteType = ((String)(Object)(this.jouter.spriteTypeJComboBox.getSelectedItem()));
                    Object totalFrames = JInteger.valueOf(((String)(Object)(this.jouter.totalFramesJComboBox.getSelectedItem())));
                    Object totalAnimations = JInteger.valueOf(((String)(Object)(this.jouter.totalAnimationsJComboBox.getSelectedItem())));
                    int32 widthReduction = JInteger.valueOf(this.jouter.widthReductionTextField.getText());
                    int32 heightReduction = JInteger.valueOf(this.jouter.heightReductionTextField.getText());
                    int32 increaseWidth = JInteger.valueOf(this.jouter.increaseWidthTextField.getText());
                    int32 increaseHeight = JInteger.valueOf(this.jouter.increaseHeightTextField.getText());
                    spriteSplitterUtil.process(this.jouter.getImageProcessorInput(), totalFrames, totalAnimations, widthReduction, heightReduction, increaseWidth, increaseHeight, spriteType, this.jouter);
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e);
                }
        }
    }

    public class SpriteSplitterImageJPanel_jAnon2 : JPanel
    {
        public SpriteSplitterImageJPanel jouter;

        public this(SpriteSplitterImageJPanel jouter) : base()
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

    public class SpriteSplitterImageJPanel_jAnon3 : ActionListener
    {
        public SpriteSplitterImageJPanel jouter;

        public this(SpriteSplitterImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.writeOverOriginalJCheckBoxActionPerformed(evt);
        }
    }

    public class SpriteSplitterImageJPanel_jAnon4 : ActionListener
    {
        public SpriteSplitterImageJPanel jouter;

        public this(SpriteSplitterImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.widthReductionTextFieldActionPerformed(evt);
        }
    }

    public class SpriteSplitterImageJPanel_jAnon5 : ActionListener
    {
        public SpriteSplitterImageJPanel jouter;

        public this(SpriteSplitterImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.generateJButtonActionPerformed(evt);
        }
    }

    public class SpriteSplitterImageJPanel_jAnon6 : ActionListener
    {
        public SpriteSplitterImageJPanel jouter;

        public this(SpriteSplitterImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.totalFramesJComboBoxActionPerformed(evt);
        }
    }

    public class SpriteSplitterImageJPanel_jAnon7 : ActionListener
    {
        public SpriteSplitterImageJPanel jouter;

        public this(SpriteSplitterImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.totalAnimationsJComboBoxActionPerformed(evt);
        }
    }

    public class SpriteSplitterImageJPanel_jAnon8 : ActionListener
    {
        public SpriteSplitterImageJPanel jouter;

        public this(SpriteSplitterImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.spriteTypeJComboBoxActionPerformed(evt);
        }
    }

    public class SpriteSplitterImageJPanel_jAnon9 : ActionListener
    {
        public SpriteSplitterImageJPanel jouter;

        public this(SpriteSplitterImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.increaseWidthTextFieldActionPerformed(evt);
        }
    }
}

