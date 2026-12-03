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

    public class ImageActionScriptOutputJPanel : JPanel
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ImageActionScriptOutputInterface capturedImageActionScriptOutputInterface;
        public JButton capturedImageActionJButton;
        public JDialog capturedImageActionJDialog;
        public JCheckBox displayJCheckBox;
        public JList itemTypesJList;
        public JLabel jLabel1;
        public JScrollPane jScrollPane1;
        public JButton okJButton;
        public JCheckBox saveJCheckBox;
        public JLabel titleJLabel;

        public void jfields_ImageActionScriptOutputJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(ImageActionScriptOutputInterface capturedImageActionScriptOutputInterface)
        {
            this.jfields_ImageActionScriptOutputJPanel();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.capturedImageActionScriptOutputInterface = capturedImageActionScriptOutputInterface;
        this.set();
        }
    

        public void set()
        {
        this.setImageTypeJlistModel();
        ImageTypes imageTypes = this.capturedImageActionScriptOutputInterface.getImageTypes();
        BasicArrayList vector = imageTypes.getVector();
        int32[] selectedArray = new int32[vector.size()];
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            InputImageType imageType = ((InputImageType)(Object)(vector.get(index)));
            selectedArray[index++] = imageType.getIndex();
        }
        this.itemTypesJList.setSelectedIndices(selectedArray);
        if (this.capturedImageActionScriptOutputInterface.isSaved())
        {
            this.saveJCheckBox.setSelected(true);
        }
        if (this.capturedImageActionScriptOutputInterface.isSaved())
        {
            this.displayJCheckBox.setSelected(true);
        }
        this.capturedImageActionScriptOutputInterface.log();
        }
    

        public void update()
        {
        Object[] anyType = this.itemTypesJList.getSelectedValues();
        ImageTypes imageTypes = ImageTypes.valueOf(anyType);
        this.capturedImageActionScriptOutputInterface.setImageTypes(imageTypes);
        if (this.saveJCheckBox.isSelected())
        {
            this.capturedImageActionScriptOutputInterface.setSaved(true);
        }
        else
        {
            this.capturedImageActionScriptOutputInterface.setSaved(false);
        }
        if (this.displayJCheckBox.isSelected())
        {
            this.capturedImageActionScriptOutputInterface.setDisplay(true);
        }
        else
        {
            this.capturedImageActionScriptOutputInterface.setDisplay(false);
        }
        this.capturedImageActionScriptOutputInterface.log();
        }
    

        public void setImageTypeJlistModel()
        {
        DefaultListModel defaultListModel = new DefaultListModel();
        BasicArrayList vector = InputImageType.getAllAsVector();
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            InputImageType imageType = ((InputImageType)(Object)(vector.get(index)));
            defaultListModel.addElement(imageType.getName());
        }
        this.itemTypesJList.setModel(defaultListModel);
        }
    

        public virtual JDialog getCapturedImageActionJDialog()
        {
        return this.capturedImageActionJDialog;
        }
    

        public virtual void setCapturedImageActionJDialog(JDialog capturedImageActionJDialog)
        {
        this.capturedImageActionJDialog = capturedImageActionJDialog;
        }
    

        public void initComponents()
        {
        this.capturedImageActionJDialog = new JDialog();
        this.titleJLabel = new JLabel();
        this.okJButton = new JButton();
        this.saveJCheckBox = new JCheckBox();
        this.displayJCheckBox = new JCheckBox();
        this.jScrollPane1 = new JScrollPane();
        this.itemTypesJList = new JList();
        this.capturedImageActionJButton = new JButton();
        this.jLabel1 = new JLabel();
        this.capturedImageActionJDialog.setMinimumSize(new Dimension(250, 250));
        this.titleJLabel.setText("Image Output Options");
        this.okJButton.setText("OK");
        this.okJButton.addActionListener(new ImageActionScriptOutputJPanel_jAnon1(this));
        this.saveJCheckBox.setText("Save To File");
        this.saveJCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.saveJCheckBox.setMargin(new Insets(0, 0, 0, 0));
        this.displayJCheckBox.setText("Display");
        this.displayJCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.displayJCheckBox.setMargin(new Insets(0, 0, 0, 0));
        this.displayJCheckBox.addActionListener(new ImageActionScriptOutputJPanel_jAnon2(this));
        this.itemTypesJList.setModel(new ImageActionScriptOutputJPanel_jAnon3(this));
        this.jScrollPane1.setViewportView(this.itemTypesJList);
        GroupLayout capturedImageActionJDialogLayout = new GroupLayout(this.capturedImageActionJDialog.getContentPane());
        this.capturedImageActionJDialog.getContentPane().setLayout(capturedImageActionJDialogLayout);
        capturedImageActionJDialogLayout.setHorizontalGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addGap(61, 61, 61).addComponent(this.titleJLabel)).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.displayJCheckBox).addComponent(this.saveJCheckBox, GroupLayout.Alignment.TRAILING)).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addGap(84, 84, 84).addComponent(this.okJButton)))).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.jScrollPane1, GroupLayout.DEFAULT_SIZE, 216, JShort.MAX_VALUE))).addContainerGap()));
        capturedImageActionJDialogLayout.setVerticalGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addComponent(this.titleJLabel).addGap(5, 5, 5).addComponent(this.jScrollPane1, GroupLayout.DEFAULT_SIZE, 105, JShort.MAX_VALUE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.saveJCheckBox).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.displayJCheckBox).addGap(9, 9, 9).addComponent(this.okJButton).addContainerGap()));
        this.setMinimumSize(new Dimension(100, 0));
        this.capturedImageActionJButton.setText("Edit");
        this.capturedImageActionJButton.addActionListener(new ImageActionScriptOutputJPanel_jAnon4(this));
        this.jLabel1.setText("Capture Image:");
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).addComponent(this.capturedImageActionJButton)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.capturedImageActionJButton)));
        }
    

        public void displayJCheckBoxActionPerformed(ActionEvent evt)
        {
        }
    

        public void okJButtonActionPerformed(ActionEvent evt)
        {
        this.update();
        this.getCapturedImageActionJDialog().setVisible(false);
        }
    

        public void capturedImageActionJButtonActionPerformed(ActionEvent evt)
        {
        this.getCapturedImageActionJDialog().setVisible(true);
        }
    }

    public class ImageActionScriptOutputJPanel_jAnon1 : ActionListener
    {
        public ImageActionScriptOutputJPanel jouter;

        public this(ImageActionScriptOutputJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.okJButtonActionPerformed(evt);
        }
    }

    public class ImageActionScriptOutputJPanel_jAnon2 : ActionListener
    {
        public ImageActionScriptOutputJPanel jouter;

        public this(ImageActionScriptOutputJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.displayJCheckBoxActionPerformed(evt);
        }
    }

    public class ImageActionScriptOutputJPanel_jAnon3 : AbstractListModel
    {
        public ImageActionScriptOutputJPanel jouter;
        public String[] strings;

        public this(ImageActionScriptOutputJPanel jouter) : base()
        {
            this.jouter = jouter;
            this.strings = new String[] ("Item 1", "Item 2", "Item 3", "Item 4", "Item 5");
        }

        public int32 getSize()
        {
                return ((int32)this.strings.Count);
        }

        public Object getElementAt(int32 i)
        {
                return this.strings[i];
        }
    }

    public class ImageActionScriptOutputJPanel_jAnon4 : ActionListener
    {
        public ImageActionScriptOutputJPanel jouter;

        public this(ImageActionScriptOutputJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.capturedImageActionJButtonActionPerformed(evt);
        }
    }
}

