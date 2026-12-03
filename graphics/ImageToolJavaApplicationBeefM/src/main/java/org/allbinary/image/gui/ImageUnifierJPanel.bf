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

    public class ImageUnifierJPanel : JPanel, ImageProcessorInputCompositeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ImageStrings imageStrings;
        public ImagesRatioUtil imagesRatioUtil;
        public ImageProcessorInput imageProcessorInput;
        public ImageIconUnique[] icon;
        public ImageUnifierProperties imageUnifierProperties;
        public BufferedImage result;
        public bool isImageFillIn;
        public JTextField avgRatioJTextField;
        public JTextField cellHeightJTextField;
        public JTextField cellRatioJTextField;
        public JTextField cellWidthJTextField;
        public JTextField columnsJTextField;
        public JButton downJButton;
        public JButton fudgeItJButton;
        public JList imageJList;
        public JButton jButton1;
        public JButton jButton2;
        public JButton jButtonOrder;
        public JLabel jLabel1;
        public JLabel jLabel2;
        public JLabel jLabel3;
        public JLabel jLabel4;
        public JLabel jLabel5;
        public JLabel jLabel6;
        public JPanel jPanel1;
        public JScrollPane jScrollPane1;
        public JScrollPane jScrollPane2;
        public JTextField rowsJTextField;
        public JButton upJButton;

        public void jfields_ImageUnifierJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.imageStrings = ImageStrings.getInstance();
            this.imagesRatioUtil = ImagesRatioUtil.getInstance();
            this.isImageFillIn = true;
        }
    

        public this(ImageProcessorInput imageProcessorInput)
        {
            this.jfields_ImageUnifierJPanel();
        this.initComponents();
        this.setImageProcessorInput(imageProcessorInput);
        }
    

        public virtual void init()
        {
        {
            ImageProcessorInput imageProcessorInput = this.getImageProcessorInput();
            BufferedImage[] bufferedImageArray = imageProcessorInput.getBufferedImageArray();
            this.icon = new ImageIconUnique[((int32)bufferedImageArray.Count)];
            DefaultListModel defaultListModel = new DefaultListModel();
            for (int32 index = 0; index < ((int32)bufferedImageArray.Count); index++)
            {
                double width = bufferedImageArray[index].getWidth();
                double height = bufferedImageArray[index].getHeight();
                int32 newWidth = 52;
                double oldRatio = width / height;
                int32 newHeight = JR.d2i((newWidth / oldRatio));
                BufferedImage iconBufferedImage = ImageUtil.getInstance().createBufferedImage(bufferedImageArray[index], newWidth, newHeight, true);
                this.icon[index] = new ImageIconUnique(iconBufferedImage, index);
                defaultListModel.addElement(this.icon[index]);
            }
            this.imageJList.setModel(defaultListModel);
            this.updateOnPropertiesChange();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
        }
        }
    

        public void updateImage()
        {
        {
            BufferedImage[] bufferedImageArray = this.getImageProcessorInput().getBufferedImageArray();
            BufferedImage[] tempBufferedImageArray = new BufferedImage[((int32)bufferedImageArray.Count)];
            for (int32 index = 0; index < ((int32)bufferedImageArray.Count); index++)
            {
                ImageIconUnique indexedImageIcon = ((ImageIconUnique)(Object)(this.imageJList.getModel().getElementAt(index)));
                BufferedImage bufferedImage = ImageUtil.getInstance().createBufferedImage(bufferedImageArray[indexedImageIcon.getId()], this.imageUnifierProperties.getImageUnifierCell().getWidth(), this.imageUnifierProperties.getImageUnifierCell().getHeight(), false);
                tempBufferedImageArray[index] = bufferedImage;
            }
            int32 totalImages = this.imageUnifierProperties.getRows() * this.imageUnifierProperties.getColumns();
            double averageRatio = this.imagesRatioUtil.getAverage(tempBufferedImageArray, totalImages);
            String averageRatioString = JR.toString(JR.boxDouble(averageRatio));
            if (JString.length(averageRatioString) > 4)
            {
                averageRatioString = JString.substring(averageRatioString, 0, 4);
            }
            this.avgRatioJTextField.setText(averageRatioString);
            this.fudgeItJButton.setEnabled(false);
            if (!(this.imagesRatioUtil.isEqual(tempBufferedImageArray, totalImages)))
            {
                if (this.isImageFillIn)
                {
                    this.fudgeItJButton.setEnabled(true);
                }
            }
            this.updateImage(tempBufferedImageArray);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "updateImage", e);
        }
        }
    

        public void updateImageWithFudgedImages()
        {
        {
            BufferedImage[] bufferedImageArray = this.getImageProcessorInput().getBufferedImageArray();
            BufferedImage[] tempBufferedImageArray = new BufferedImage[((int32)bufferedImageArray.Count)];
            for (int32 index = 0; index < ((int32)bufferedImageArray.Count); index++)
            {
                ImageIconUnique indexedImageIcon = ((ImageIconUnique)(Object)(this.imageJList.getModel().getElementAt(index)));
                BufferedImage bufferedImage = ImageUtil.getInstance().createBufferedImage(bufferedImageArray[indexedImageIcon.getId()], this.imageUnifierProperties.getImageUnifierCell().getWidth(), this.imageUnifierProperties.getImageUnifierCell().getHeight(), false);
                tempBufferedImageArray[index] = bufferedImage;
            }
            int32 totalImages = this.imageUnifierProperties.getRows() * this.imageUnifierProperties.getColumns();
            double averageRatio = this.imagesRatioUtil.getAverage(tempBufferedImageArray, totalImages);
            BufferedImage[] fudgedBufferedImageArray = this.imagesRatioUtil.fudge(tempBufferedImageArray, totalImages, averageRatio);
            this.updateImage(fudgedBufferedImageArray);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "updateImageWithFudgedImages", e);
        }
        }
    

        public void updateImage(BufferedImage[] tempBufferedImageArray)
        {
        this.result = ImageUnifierUtil.getInstance().getImage(tempBufferedImageArray, this.imageUnifierProperties);
        Icon image = new ImageIcon(this.result);
        JLabel label = new JLabel(image);
        this.jScrollPane2.getViewport().add(label);
        this.updateUI();
        }
    

        public void updateOnPropertiesChange()
        {
        if ((((this.rowsJTextField.getText().length() > 0) && (this.columnsJTextField.getText().length() > 0)) && (this.cellWidthJTextField.getText().length() > 0)) && (this.cellHeightJTextField.getText().length() > 0))
        {
            this.imageUnifierProperties = new ImageUnifierProperties();
            this.imageUnifierProperties.setRows(JR.boxInteger(this.rowsJTextField.getText()));
            this.imageUnifierProperties.setColumns(JR.boxInteger(this.columnsJTextField.getText()));
            ImageUnifierCell imageUnifierCell = new ImageUnifierCell(JR.boxInteger(this.cellWidthJTextField.getText()), JR.boxInteger(this.cellHeightJTextField.getText()));
            this.imageUnifierProperties.setImageUnifierCell(imageUnifierCell);
            double cellRatio = ((((double)(imageUnifierCell.getWidth()))) / imageUnifierCell.getHeight());
            String cellRatioString = JR.toString(JR.boxDouble(cellRatio));
            if (JString.length(cellRatioString) > 4)
            {
                cellRatioString = JString.substring(cellRatioString, 0, 4);
            }
            this.cellRatioJTextField.setText(cellRatioString);
            this.updateImage();
        }
        }
    

        public void initComponents()
        {
        CommonPhoneStrings commonPhoneStrings = CommonPhoneStrings.getInstance();
        this.jScrollPane1 = new JScrollPane();
        this.imageJList = new JList();
        this.jScrollPane2 = new JScrollPane();
        this.jPanel1 = new JPanel();
        this.jButton1 = new JButton();
        this.upJButton = new JButton();
        this.downJButton = new JButton();
        this.fudgeItJButton = new JButton();
        this.jLabel2 = new JLabel();
        this.columnsJTextField = new JTextField();
        this.jLabel1 = new JLabel();
        this.rowsJTextField = new JTextField();
        this.jLabel3 = new JLabel();
        this.cellWidthJTextField = new JTextField();
        this.jLabel4 = new JLabel();
        this.cellHeightJTextField = new JTextField();
        this.jLabel5 = new JLabel();
        this.cellRatioJTextField = new JTextField();
        this.jLabel6 = new JLabel();
        this.avgRatioJTextField = new JTextField();
        this.jButton2 = new JButton();
        this.jButtonOrder = new JButton();
        this.setMinimumSize(new Dimension(500, 375));
        this.setPreferredSize(new Dimension(0, 0));
        this.imageJList.setMinimumSize(new Dimension(50, 0));
        this.jScrollPane1.setViewportView(this.imageJList);
        this.jButton1.setText("Save");
        this.jButton1.addActionListener(new ImageUnifierJPanel_jAnon1(this));
        this.upJButton.setText("Up");
        this.upJButton.addActionListener(new ImageUnifierJPanel_jAnon2(this));
        this.downJButton.setText("Down");
        this.downJButton.addActionListener(new ImageUnifierJPanel_jAnon3(this));
        this.fudgeItJButton.setText("Fudge It!");
        this.fudgeItJButton.addActionListener(new ImageUnifierJPanel_jAnon4(this));
        this.jLabel2.setText("Columns:");
        this.columnsJTextField.setText(commonPhoneStrings.TWO);
        this.columnsJTextField.addActionListener(new ImageUnifierJPanel_jAnon5(this));
        this.columnsJTextField.addPropertyChangeListener(new ImageUnifierJPanel_jAnon6(this));
        this.columnsJTextField.addKeyListener(new ImageUnifierJPanel_jAnon7(this));
        this.jLabel1.setText("Rows:");
        this.rowsJTextField.setText(commonPhoneStrings.TWO);
        this.rowsJTextField.addActionListener(new ImageUnifierJPanel_jAnon8(this));
        this.jLabel3.setText("Cell Width:");
        this.cellWidthJTextField.setText("200");
        this.cellWidthJTextField.addActionListener(new ImageUnifierJPanel_jAnon9(this));
        this.jLabel4.setText("Cell Height:");
        this.cellHeightJTextField.setText("150");
        this.cellHeightJTextField.addActionListener(new ImageUnifierJPanel_jAnon10(this));
        this.jLabel5.setText("Cell Ratio:");
        this.cellRatioJTextField.setEditable(false);
        this.jLabel6.setText("Avg Image Ratio:");
        this.avgRatioJTextField.setEditable(false);
        this.jButton2.setText(this.commonStrings.UPDATE);
        this.jButton2.addActionListener(new ImageUnifierJPanel_jAnon11(this));
        this.jButtonOrder.setText("Order");
        this.jButtonOrder.addActionListener(new ImageUnifierJPanel_jAnon12(this));
        GroupLayout jPanel1Layout = new GroupLayout(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, jPanel1Layout.createSequentialGroup().addContainerGap().addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(this.jButton1, GroupLayout.DEFAULT_SIZE, 151, JShort.MAX_VALUE).addGroup(jPanel1Layout.createSequentialGroup().addComponent(this.upJButton, GroupLayout.PREFERRED_SIZE, 71, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 10, JShort.MAX_VALUE).addComponent(this.downJButton, GroupLayout.PREFERRED_SIZE, 70, GroupLayout.PREFERRED_SIZE)).addComponent(this.fudgeItJButton, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, JShort.MAX_VALUE).addGroup(GroupLayout.Alignment.LEADING, jPanel1Layout.createSequentialGroup().addComponent(this.jLabel3).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 99, GroupLayout.PREFERRED_SIZE)).addGroup(GroupLayout.Alignment.LEADING, jPanel1Layout.createSequentialGroup().addComponent(this.jLabel4).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 96, GroupLayout.PREFERRED_SIZE)).addComponent(this.avgRatioJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, JShort.MAX_VALUE).addComponent(this.jLabel6, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, JShort.MAX_VALUE).addComponent(this.cellRatioJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, JShort.MAX_VALUE).addComponent(this.jLabel5, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, JShort.MAX_VALUE).addComponent(this.cellHeightJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, JShort.MAX_VALUE).addComponent(this.cellWidthJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, JShort.MAX_VALUE).addComponent(this.jButton2, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, JShort.MAX_VALUE).addGroup(GroupLayout.Alignment.LEADING, jPanel1Layout.createSequentialGroup().addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jLabel2).addComponent(this.jLabel1)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.rowsJTextField, GroupLayout.DEFAULT_SIZE, 103, JShort.MAX_VALUE).addGroup(jPanel1Layout.createSequentialGroup().addComponent(this.columnsJTextField, GroupLayout.DEFAULT_SIZE, 102, JShort.MAX_VALUE).addGap(1, 1, 1)))).addComponent(this.jButtonOrder, GroupLayout.DEFAULT_SIZE, 151, JShort.MAX_VALUE)).addContainerGap()));
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addContainerGap().addComponent(this.jButton1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.upJButton).addComponent(this.downJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jButtonOrder).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.fudgeItJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel2).addComponent(this.columnsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.rowsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel3).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.cellWidthJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel4).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.cellHeightJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jButton2).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jLabel5).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).addComponent(this.cellRatioJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addGap(7, 7, 7).addComponent(this.jLabel6).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.avgRatioJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addGap(66, 66, 66)));
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jScrollPane1, GroupLayout.PREFERRED_SIZE, 84, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jPanel1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.jScrollPane2, GroupLayout.DEFAULT_SIZE, 527, JShort.MAX_VALUE)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(this.jPanel1, GroupLayout.Alignment.LEADING, 0, 445, JShort.MAX_VALUE).addComponent(this.jScrollPane2, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 445, JShort.MAX_VALUE).addComponent(this.jScrollPane1, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 445, JShort.MAX_VALUE)).addContainerGap()));
        }
    

        public void jButton2ActionPerformed(ActionEvent evt)
        {
        this.updateOnPropertiesChange();
        }
    

        public void columnsJTextFieldKeyPressed(KeyEvent evt)
        {
        }
    

        public void columnsJTextFieldKeyTyped(KeyEvent evt)
        {
        }
    

        public void columnsJTextFieldPropertyChange(PropertyChangeEvent evt)
        {
        }
    

        public void fudgeItJButtonActionPerformed(ActionEvent evt)
        {
        this.updateImageWithFudgedImages();
        }
    

        public void cellHeightJTextFieldActionPerformed(ActionEvent evt)
        {
        this.updateOnPropertiesChange();
        }
    

        public void cellWidthJTextFieldActionPerformed(ActionEvent evt)
        {
        this.updateOnPropertiesChange();
        }
    

        public void columnsJTextFieldActionPerformed(ActionEvent evt)
        {
        this.updateOnPropertiesChange();
        }
    

        public void rowsJTextFieldActionPerformed(ActionEvent evt)
        {
        this.updateOnPropertiesChange();
        }
    

        public void jButton1ActionPerformed(ActionEvent evt)
        {
        {
            File[] fileArray = this.imageProcessorInput.getFiles();
            File file = fileArray[0];
            String filePath = file.getAbsolutePath();
            int32 extensionIndex = JString.indexOf(filePath, this.imageStrings.PNG_EXTENSION);
            filePath = JR.toString(new StringMaker().append_(JString.substring(filePath, 0, extensionIndex)).append_(CommonSeps.getInstance().UNDERSCORE).appendint(((int32)(this.imageUnifierProperties.getColumns()))).append_("_By_").appendint(((int32)(this.imageUnifierProperties.getRows()))).append_("_Unified").append_(this.imageStrings.PNG_EXTENSION));
            this.logUtil.putF(JR.cat("New File Path: ", JR.str(filePath)), this, StringUtil.getInstance().EMPTY_STRING);
            File outputFile = new File(filePath);
            ImagePersistanceUtil.getInstance().saveWithBatik(FileWrapperUtil.wrapFile(outputFile), this.result);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "jButton1ActionPerformed", e);
        }
        }
    

        public void downJButtonActionPerformed(ActionEvent evt)
        {
        int32 index = this.imageJList.getSelectedIndex();
        DefaultListModel defaultListModel = ((DefaultListModel)(Object)(this.imageJList.getModel()));
        if ((index >= 0) && ((index + 1) < defaultListModel.size()))
        {
            ImageIconUnique indexedImageIcon = ((ImageIconUnique)(Object)(defaultListModel.remove(index)));
            defaultListModel.insertElementAt(indexedImageIcon, index + 1);
            this.imageJList.setSelectedIndex(index + 1);
            this.updateImage();
        }
        }
    

        public void upJButtonActionPerformed(ActionEvent evt)
        {
        int32 index = this.imageJList.getSelectedIndex();
        if (index > 0)
        {
            DefaultListModel defaultListModel = ((DefaultListModel)(Object)(this.imageJList.getModel()));
            ImageIconUnique indexedImageIcon = ((ImageIconUnique)(Object)(defaultListModel.remove(index)));
            defaultListModel.insertElementAt(indexedImageIcon, index - 1);
            this.imageJList.setSelectedIndex(index - 1);
            this.updateImage();
        }
        }
    

        public void jButtonOrderActionPerformed(ActionEvent evt)
        {
        DefaultListModel defaultListModel = ((DefaultListModel)(Object)(this.imageJList.getModel()));
        int32 size = defaultListModel.size();
        int32 last = size - 1;
        for (int32 index = last; index >= 0; index--)
        {
            ImageIconUnique indexedImageIcon = ((ImageIconUnique)(Object)(defaultListModel.remove(last)));
            defaultListModel.insertElementAt(indexedImageIcon, last - index);
        }
        if (size > 0)
        {
            this.imageJList.setSelectedIndex(0);
            this.updateImage();
        }
        }
    

        public virtual ImageProcessorInput getImageProcessorInput()
        {
        return this.imageProcessorInput;
        }
    

        public virtual void setImageProcessorInput(ImageProcessorInput imageProcessorInput)
        {
        this.imageProcessorInput = imageProcessorInput;
        this.init();
        }
    }

    public class ImageUnifierJPanel_jAnon1 : ActionListener
    {
        public ImageUnifierJPanel jouter;

        public this(ImageUnifierJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.jButton1ActionPerformed(evt);
        }
    }

    public class ImageUnifierJPanel_jAnon2 : ActionListener
    {
        public ImageUnifierJPanel jouter;

        public this(ImageUnifierJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.upJButtonActionPerformed(evt);
        }
    }

    public class ImageUnifierJPanel_jAnon3 : ActionListener
    {
        public ImageUnifierJPanel jouter;

        public this(ImageUnifierJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.downJButtonActionPerformed(evt);
        }
    }

    public class ImageUnifierJPanel_jAnon4 : ActionListener
    {
        public ImageUnifierJPanel jouter;

        public this(ImageUnifierJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.fudgeItJButtonActionPerformed(evt);
        }
    }

    public class ImageUnifierJPanel_jAnon5 : ActionListener
    {
        public ImageUnifierJPanel jouter;

        public this(ImageUnifierJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.columnsJTextFieldActionPerformed(evt);
        }
    }

    public class ImageUnifierJPanel_jAnon6 : PropertyChangeListener
    {
        public ImageUnifierJPanel jouter;

        public this(ImageUnifierJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void propertyChange(PropertyChangeEvent evt)
        {
                this.jouter.columnsJTextFieldPropertyChange(evt);
        }
    }

    public class ImageUnifierJPanel_jAnon7 : KeyAdapter
    {
        public ImageUnifierJPanel jouter;

        public this(ImageUnifierJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void keyPressed(KeyEvent evt)
        {
                this.jouter.columnsJTextFieldKeyPressed(evt);
        }

        public void keyTyped(KeyEvent evt)
        {
                this.jouter.columnsJTextFieldKeyTyped(evt);
        }
    }

    public class ImageUnifierJPanel_jAnon8 : ActionListener
    {
        public ImageUnifierJPanel jouter;

        public this(ImageUnifierJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.rowsJTextFieldActionPerformed(evt);
        }
    }

    public class ImageUnifierJPanel_jAnon9 : ActionListener
    {
        public ImageUnifierJPanel jouter;

        public this(ImageUnifierJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.cellWidthJTextFieldActionPerformed(evt);
        }
    }

    public class ImageUnifierJPanel_jAnon10 : ActionListener
    {
        public ImageUnifierJPanel jouter;

        public this(ImageUnifierJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.cellHeightJTextFieldActionPerformed(evt);
        }
    }

    public class ImageUnifierJPanel_jAnon11 : ActionListener
    {
        public ImageUnifierJPanel jouter;

        public this(ImageUnifierJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.jButton2ActionPerformed(evt);
        }
    }

    public class ImageUnifierJPanel_jAnon12 : ActionListener
    {
        public ImageUnifierJPanel jouter;

        public this(ImageUnifierJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.jButtonOrderActionPerformed(evt);
        }
    }
}

