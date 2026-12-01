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

    public class CreateIconImagesJPanel : JPanel, ImageProcessorInputCompositeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ImageProcessorInput imageProcessorInput;
        public JButton aboveJButton;

        public void jfields_CreateIconImagesJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(ImageProcessorInput imageProcessorInput) : base()
        {
            this.jfields_CreateIconImagesJPanel();
        
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
        String[] numberStringArray = new String[101];
        numberStringArray[0] = JInteger.toString(-1);
        for (int32 index = 1; index < 100; index++)
        {
            numberStringArray[index] = JInteger.toString(index);
        }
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
        new CreateIconImagesJPanel_jAnon1(this).start();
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
        this.aboveJButton = new JButton();
        this.aboveJButton.setText("Process");
        this.aboveJButton.addActionListener(new CreateIconImagesJPanel_jAnon2(this));
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.aboveJButton).addGap(0, 335, JShort.MAX_VALUE)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(this.aboveJButton).addContainerGap(286, JShort.MAX_VALUE)));
        }
    

        public void aboveJButtonActionPerformed(ActionEvent evt)
        {
        this.process();
        }
    }

    public class CreateIconImagesJPanel_jAnon1 : Thread
    {
        public CreateIconImagesJPanel jouter;

        public this(CreateIconImagesJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void run()
        {
                LogUtil logUtil = LogUtil.getInstance();
                {
                    ImageUtil imageUtil = ImageUtil.getInstance();
                    StringMaker stringMaker = new StringMaker();
                    ImageProcessorInput imageProcessorInput = this.jouter.getImageProcessorInput();
                    File[] files = imageProcessorInput.getFiles();
                    BasicArrayList iconWidthList = new BasicArrayListD();
                    BasicArrayList iconHeightList = new BasicArrayListD();
                    iconWidthList.add(864);
                    iconHeightList.add(864);
                    String ANDROID = "android-icon-";
                    String IOS = "ios-icon-";
                    int32 size = iconWidthList.size();
                    int32 width = 0;
                    int32 height = 0;
                    for (int32 index2 = 0; index2 < size; index2++)
                    {
                        width = JR.intValue((((Object)(iconWidthList.get(index2)))));
                        height = JR.intValue((((Object)(iconHeightList.get(index2)))));
                        BufferedImage[] generatedBufferedImageArray = imageUtil.createBufferedImage3(imageProcessorInput.getBufferedImageArray(), width, height, true);
                        ImagePersistanceUtil imagePersistanceUtil = ImagePersistanceUtil.getInstance();
                        for (int32 index = 0; index < ((int32)generatedBufferedImageArray.Count); index++)
                        {
                            String filePath = files[index].getAbsolutePath();
                            int32 endIndex = JString.lastIndexOf(filePath, (int32)(((char16)'\\')));
                            String path = JString.substring(filePath, 0, endIndex + 1);
                            stringMaker.delete_(0, stringMaker.length());
                            stringMaker.append_(path).append_(ANDROID).appendint(width).append_(CanvasStrings.getInstance()._PNG);
                            String newFilePath = JR.toString(stringMaker);
                            imagePersistanceUtil.saveWithBatik(AbFile.createAbFile(newFilePath), generatedBufferedImageArray[index]);
                            stringMaker.delete_(0, stringMaker.length());
                            stringMaker.append_(path).append_(IOS).appendint(width).append_(CanvasStrings.getInstance()._PNG);
                            newFilePath = JR.toString(stringMaker);
                            imagePersistanceUtil.saveWithBatik(AbFile.createAbFile(newFilePath), generatedBufferedImageArray[index]);
                        }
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

    public class CreateIconImagesJPanel_jAnon2 : ActionListener
    {
        public CreateIconImagesJPanel jouter;

        public this(CreateIconImagesJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.aboveJButtonActionPerformed(evt);
        }
    }
}

