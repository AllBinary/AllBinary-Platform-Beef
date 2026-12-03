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

    public class ResizeImageJPanel : JPanel, ImageProcessorInputCompositeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ImageProcessorInput imageProcessorInput;
        public JButton aboveJButton;
        public JButton adjustFor16AboveJButton;
        public JButton adjustFor16BelowJButton;
        public JTextField floatPercentJTextField;
        public JComboBox jComboBox1;
        public JLabel jLabel1;
        public JLabel jLabel2;
        public JLabel jLabel3;
        public JTextField jTextField1;
        public JTextField jTextField2;
        public JButton updateJButton;

        public void jfields_ResizeImageJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(ImageProcessorInput imageProcessorInput) : base()
        {
            this.jfields_ResizeImageJPanel();
        
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
        String[] numberStringArray = new String[101];
        numberStringArray[0] = JInteger.toString(-1);
        for (int32 index = 1; index < 100; index++)
        {
            numberStringArray[index] = JInteger.toString(index);
        }
        this.jComboBox1.setModel(new DefaultComboBoxModel(numberStringArray));
        Raster araster = this.imageProcessorInput.getBufferedImageArray()[0].getAlphaRaster();
        if (araster == null)
        {
            JSystem.out_.println("there is no Alpha channel!!!!!!!!!");
        }
        else
        {
            JSystem.out_.println("Alpha channel found !");
        }
        }
    

        public virtual void process()
        {
        new ResizeImageJPanel_jAnon1(this).start();
        }
    

        public virtual void update()
        {
        new ResizeImageJPanel_jAnon2(this).start();
        }
    

        public virtual void updateFor16Above()
        {
        new ResizeImageJPanel_jAnon3(this).start();
        }
    

        public virtual void updateFor16Below()
        {
        new ResizeImageJPanel_jAnon4(this).start();
        }
    

        public virtual ImageProcessorInput getImageProcessorInput()
        {
        return this.imageProcessorInput;
        }
    

        public virtual void setImageProcessorInput(ImageProcessorInput imageProcessorInput)
        {
        this.imageProcessorInput = imageProcessorInput;
        }
    

        public void initComponents()
        {
        this.jLabel1 = new JLabel();
        this.jComboBox1 = new JComboBox();
        this.aboveJButton = new JButton();
        this.jTextField1 = new JTextField();
        this.jLabel2 = new JLabel();
        this.jLabel3 = new JLabel();
        this.jTextField2 = new JTextField();
        this.updateJButton = new JButton();
        this.floatPercentJTextField = new JTextField();
        this.adjustFor16AboveJButton = new JButton();
        this.adjustFor16BelowJButton = new JButton();
        this.jLabel1.setText("Percent:");
        this.jComboBox1.setModel(new DefaultComboBoxModel(new String[] ("Item 1", "Item 2", "Item 3", "Item 4")));
        this.aboveJButton.setText("Process");
        this.aboveJButton.addActionListener(new ResizeImageJPanel_jAnon5(this));
        this.jLabel2.setText("Width:");
        this.jLabel3.setText("Height:");
        this.updateJButton.setText("Update");
        this.updateJButton.addActionListener(new ResizeImageJPanel_jAnon6(this));
        this.floatPercentJTextField.setText("-1.000000");
        this.floatPercentJTextField.setMinimumSize(new Dimension(120, 22));
        this.adjustFor16AboveJButton.setText("Adjust for 16 Above");
        this.adjustFor16AboveJButton.addActionListener(new ResizeImageJPanel_jAnon7(this));
        this.adjustFor16BelowJButton.setText("Adjust for 16 Below");
        this.adjustFor16BelowJButton.addActionListener(new ResizeImageJPanel_jAnon8(this));
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jLabel1).addComponent(this.jLabel2).addComponent(this.jLabel3)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addComponent(this.jComboBox1, 0, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).addComponent(this.jTextField1).addComponent(this.jTextField2)).addPreferredGap(LayoutStyle.ComponentPlacement.UNRELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.floatPercentJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.adjustFor16AboveJButton).addComponent(this.adjustFor16BelowJButton)).addContainerGap(GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)).addGroup(layout.createSequentialGroup().addComponent(this.updateJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.aboveJButton).addGap(0, 250, JShort.MAX_VALUE)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.jComboBox1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.floatPercentJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jTextField1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel2).addComponent(this.adjustFor16AboveJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel3).addComponent(this.jTextField2, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.adjustFor16BelowJButton)).addGap(18, 18, 18).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.aboveJButton).addComponent(this.updateJButton)).addContainerGap(175, JShort.MAX_VALUE)));
        }
    

        public void aboveJButtonActionPerformed(ActionEvent evt)
        {
        this.process();
        }
    

        public void updateJButtonActionPerformed(ActionEvent evt)
        {
        this.update();
        }
    

        public void adjustFor16AboveJButtonActionPerformed(ActionEvent evt)
        {
        this.updateFor16Above();
        }
    

        public void adjustFor16BelowJButtonActionPerformed(ActionEvent evt)
        {
        this.updateFor16Below();
        }
    }

    public class ResizeImageJPanel_jAnon1 : Thread
    {
        public ResizeImageJPanel jouter;

        public this(ResizeImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void run()
        {
                LogUtil logUtil = LogUtil.getInstance();
                {
                    ImageUtil imageUtil = ImageUtil.getInstance();
                    Object percent = JInteger.valueOf(((String)(Object)(this.jouter.jComboBox1.getSelectedItem())));
                    Object percentAsFloat = JFloat.parseFloat(this.jouter.floatPercentJTextField.getText());
                    ImageProcessorInput imageProcessorInput = this.jouter.getImageProcessorInput();
                    File[] files = imageProcessorInput.getFiles();
                    BufferedImage[] generatedBufferedImageArray = null;
                    if (JR.intValue(percentAsFloat) != (-1))
                    {
                        generatedBufferedImageArray = imageUtil.createBufferedImage2(imageProcessorInput.getBufferedImageArray(), percentAsFloat, true);
                    }
                    else if (JR.intValue(percent) != (-1))
                    {
                        generatedBufferedImageArray = imageUtil.createBufferedImageForResize(imageProcessorInput.getBufferedImageArray(), percent, true);
                    }
                    else
                    {
                        Object width = JInteger.valueOf(((String)(Object)(this.jouter.jTextField1.getText())));
                        Object height = JInteger.valueOf(((String)(Object)(this.jouter.jTextField2.getText())));
                        generatedBufferedImageArray = imageUtil.createBufferedImage3(imageProcessorInput.getBufferedImageArray(), width, height, true);
                    }
                    Raster araster = generatedBufferedImageArray[0].getAlphaRaster();
                    if (araster == null)
                    {
                        JSystem.out_.println("No Alpha Channel In Result");
                    }
                    else
                    {
                        JSystem.out_.println("Found Alpha Channel In Result");
                    }
                    ImagePersistanceUtil imagePersistanceUtil = ImagePersistanceUtil.getInstance();
                    for (int32 index = 0; index < ((int32)generatedBufferedImageArray.Count); index++)
                    {
                        imagePersistanceUtil.saveWithBatik(FileWrapperUtil.wrapFile(files[index]), generatedBufferedImageArray[index]);
                    }
                    JString.repaint(this.jouter.getParent());
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e);
                }
        }
    }

    public class ResizeImageJPanel_jAnon2 : Thread
    {
        public ResizeImageJPanel jouter;

        public this(ResizeImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void run()
        {
                LogUtil logUtil = LogUtil.getInstance();
                {
                    ImageProcessorInput imageProcessorInput = this.jouter.getImageProcessorInput();
                    int32 size = ((int32)imageProcessorInput.getBufferedImageArray().Count);
                    BufferedImage[] bufferedImageArray = imageProcessorInput.getBufferedImageArray();
                    BufferedImage bufferedImage = null;
                    for (int32 index = 0; index < size; index++)
                    {
                        bufferedImage = bufferedImageArray[0];
                        this.jouter.jTextField1.setText(JInteger.toString(bufferedImage.getWidth()));
                        this.jouter.jTextField2.setText(JInteger.toString(bufferedImage.getHeight()));
                    }
                    JString.repaint(this.jouter.getParent());
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e);
                }
        }
    }

    public class ResizeImageJPanel_jAnon3 : Thread
    {
        public ResizeImageJPanel jouter;

        public this(ResizeImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void run()
        {
                LogUtil logUtil = LogUtil.getInstance();
                {
                    ImageProcessorInput imageProcessorInput = this.jouter.getImageProcessorInput();
                    int32 size = ((int32)imageProcessorInput.getBufferedImageArray().Count);
                    BufferedImage[] bufferedImageArray = imageProcessorInput.getBufferedImageArray();
                    BufferedImage bufferedImage = null;
                    for (int32 index = 0; index < size; index++)
                    {
                        bufferedImage = bufferedImageArray[0];
                        this.jouter.jTextField1.setText(JInteger.toString((bufferedImage.getWidth() / 16) * 16));
                        this.jouter.jTextField2.setText(JInteger.toString((bufferedImage.getHeight() / 16) * 16));
                    }
                    JString.repaint(this.jouter.getParent());
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e);
                }
        }
    }

    public class ResizeImageJPanel_jAnon4 : Thread
    {
        public ResizeImageJPanel jouter;

        public this(ResizeImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void run()
        {
                LogUtil logUtil = LogUtil.getInstance();
                {
                    ImageProcessorInput imageProcessorInput = this.jouter.getImageProcessorInput();
                    int32 size = ((int32)imageProcessorInput.getBufferedImageArray().Count);
                    BufferedImage[] bufferedImageArray = imageProcessorInput.getBufferedImageArray();
                    BufferedImage bufferedImage = null;
                    for (int32 index = 0; index < size; index++)
                    {
                        bufferedImage = bufferedImageArray[0];
                        this.jouter.jTextField1.setText(JInteger.toString(((bufferedImage.getWidth() / 16) + 1) * 16));
                        this.jouter.jTextField2.setText(JInteger.toString(((bufferedImage.getHeight() / 16) + 1) * 16));
                    }
                    JString.repaint(this.jouter.getParent());
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    logUtil.put(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e);
                }
        }
    }

    public class ResizeImageJPanel_jAnon5 : ActionListener
    {
        public ResizeImageJPanel jouter;

        public this(ResizeImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.aboveJButtonActionPerformed(evt);
        }
    }

    public class ResizeImageJPanel_jAnon6 : ActionListener
    {
        public ResizeImageJPanel jouter;

        public this(ResizeImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.updateJButtonActionPerformed(evt);
        }
    }

    public class ResizeImageJPanel_jAnon7 : ActionListener
    {
        public ResizeImageJPanel jouter;

        public this(ResizeImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.adjustFor16AboveJButtonActionPerformed(evt);
        }
    }

    public class ResizeImageJPanel_jAnon8 : ActionListener
    {
        public ResizeImageJPanel jouter;

        public this(ResizeImageJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.adjustFor16BelowJButtonActionPerformed(evt);
        }
    }
}

