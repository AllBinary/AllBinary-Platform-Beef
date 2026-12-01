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

    public class ColorAtActionScriptConditionJPanel : JPanel
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ColorAtActionScriptConditionInterface colorAtActionScriptConditionInterface;
        public JLabel blueJLabel;
        public JButton colorAtActionJButton;
        public JDialog colorAtActionJDialog;
        public JTextField colorAtXJTextField;
        public JTextField colorAtYJTextField;
        public JLabel colorRangeJLabel;
        public JLabel greenJLabel;
        public JLabel jLabel1;
        public JLabel locationJLabel;
        public JTextField maxBlueJTextField;
        public JTextField maxGreenJTextField;
        public JLabel maxJLabel;
        public JTextField maxRedJTextField;
        public JTextField minBlueJTextField;
        public JTextField minGreenJTextField;
        public JLabel minJLabel;
        public JTextField minRedJTextField;
        public JButton okJButton;
        public JLabel redJLabel;
        public JLabel titleJLabel;
        public JLabel xJLabel;
        public JLabel yJLabel;

        public void jfields_ColorAtActionScriptConditionJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(ColorAtActionScriptConditionInterface colorAtActionScriptConditionInterface)
        {
            this.jfields_ColorAtActionScriptConditionJPanel();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.colorAtActionScriptConditionInterface = colorAtActionScriptConditionInterface;
        this.set();
        }
    

        public void set()
        {
        ColorRangeInterface colorRangeInterface = this.colorAtActionScriptConditionInterface.getColorRangeInterface();
        this.getMinRedJTextField().setText(JInteger.toString(colorRangeInterface.getMinRed()));
        this.getMaxRedJTextField().setText(JInteger.toString(colorRangeInterface.getMaxRed()));
        this.getMinGreenJTextField().setText(JInteger.toString(colorRangeInterface.getMinGreen()));
        this.getMaxGreenJTextField().setText(JInteger.toString(colorRangeInterface.getMaxGreen()));
        this.getMinBlueJTextField().setText(JInteger.toString(colorRangeInterface.getMinBlue()));
        this.getMaxBlueJTextField().setText(JInteger.toString(colorRangeInterface.getMaxBlue()));
        this.getColorAtXJTextField().setText(JInteger.toString(this.colorAtActionScriptConditionInterface.getPoint().x));
        this.getColorAtYJTextField().setText(JInteger.toString(this.colorAtActionScriptConditionInterface.getPoint().y));
        this.colorAtActionScriptConditionInterface.log();
        }
    

        public void update()
        {
        ColorRangeInterface colorRangeInterface = this.colorAtActionScriptConditionInterface.getColorRangeInterface();
        colorRangeInterface.setMinRed(JInteger.valueOf(this.getMinRedJTextField().getText()).intValue());
        colorRangeInterface.setMaxRed(JInteger.valueOf(this.getMaxRedJTextField().getText()).intValue());
        colorRangeInterface.setMinGreen(JInteger.valueOf(this.getMinGreenJTextField().getText()).intValue());
        colorRangeInterface.setMaxGreen(JInteger.valueOf(this.getMaxGreenJTextField().getText()).intValue());
        colorRangeInterface.setMinBlue(JInteger.valueOf(this.getMinBlueJTextField().getText()).intValue());
        colorRangeInterface.setMaxBlue(JInteger.valueOf(this.getMaxBlueJTextField().getText()).intValue());
        String xString = this.getColorAtXJTextField().getText();
        if ((!(StringValidationUtil.getInstance().isEmpty(xString))) && StringValidationUtil.getInstance().isNumber(xString))
        {
            this.colorAtActionScriptConditionInterface.getPoint().x = JInteger.parseInt(xString);
        }
        String yString = this.getColorAtYJTextField().getText();
        if ((!(StringValidationUtil.getInstance().isEmpty(yString))) && StringValidationUtil.getInstance().isNumber(yString))
        {
            this.colorAtActionScriptConditionInterface.getPoint().y = JInteger.parseInt(xString);
        }
        this.colorAtActionScriptConditionInterface.log();
        }
    

        public virtual JTextField getColorAtXJTextField()
        {
        return this.colorAtXJTextField;
        }
    

        public virtual void setColorAtXJTextField(JTextField colorAtXJTextField)
        {
        this.colorAtXJTextField = colorAtXJTextField;
        }
    

        public virtual JTextField getColorAtYJTextField()
        {
        return this.colorAtYJTextField;
        }
    

        public virtual void setColorAtYJTextField(JTextField colorAtYJTextField)
        {
        this.colorAtYJTextField = colorAtYJTextField;
        }
    

        public virtual JTextField getMaxBlueJTextField()
        {
        return this.maxBlueJTextField;
        }
    

        public virtual void setMaxBlueJTextField(JTextField maxBlueJTextField)
        {
        this.maxBlueJTextField = maxBlueJTextField;
        }
    

        public virtual JTextField getMaxGreenJTextField()
        {
        return this.maxGreenJTextField;
        }
    

        public virtual void setMaxGreenJTextField(JTextField maxGreenJTextField)
        {
        this.maxGreenJTextField = maxGreenJTextField;
        }
    

        public virtual JTextField getMaxRedJTextField()
        {
        return this.maxRedJTextField;
        }
    

        public virtual void setMaxRedJTextField(JTextField maxRedJTextField)
        {
        this.maxRedJTextField = maxRedJTextField;
        }
    

        public virtual JTextField getMinBlueJTextField()
        {
        return this.minBlueJTextField;
        }
    

        public virtual void setMinBlueJTextField(JTextField minBlueJTextField)
        {
        this.minBlueJTextField = minBlueJTextField;
        }
    

        public virtual JTextField getMinGreenJTextField()
        {
        return this.minGreenJTextField;
        }
    

        public virtual void setMinGreenJTextField(JTextField minGreenJTextField)
        {
        this.minGreenJTextField = minGreenJTextField;
        }
    

        public virtual JTextField getMinRedJTextField()
        {
        return this.minRedJTextField;
        }
    

        public virtual void setMinRedJTextField(JTextField minRedJTextField)
        {
        this.minRedJTextField = minRedJTextField;
        }
    

        public virtual JLabel getYJLabel()
        {
        return this.yJLabel;
        }
    

        public virtual void setYJLabel(JLabel yJLabel)
        {
        this.yJLabel = yJLabel;
        }
    

        public virtual JDialog getColorAtActionJDialog()
        {
        return this.colorAtActionJDialog;
        }
    

        public virtual void setColorAtActionJDialog(JDialog colorAtActionJDialog)
        {
        this.colorAtActionJDialog = colorAtActionJDialog;
        }
    

        public void initComponents()
        {
        this.colorAtActionJDialog = new JDialog();
        this.titleJLabel = new JLabel();
        this.locationJLabel = new JLabel();
        this.colorAtXJTextField = new JTextField();
        this.xJLabel = new JLabel();
        this.yJLabel = new JLabel();
        this.colorAtYJTextField = new JTextField();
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
        this.colorAtActionJButton = new JButton();
        this.jLabel1 = new JLabel();
        this.colorAtActionJDialog.setMinimumSize(new Dimension(350, 250));
        this.titleJLabel.setText("              Color At Action Options            ");
        this.locationJLabel.setText("Location:");
        this.xJLabel.setText("X:");
        this.yJLabel.setText("Y:");
        this.colorRangeJLabel.setText("Color Range");
        this.redJLabel.setText("Red:");
        this.minJLabel.setText("Minimum");
        this.maxJLabel.setText("Maximum");
        this.greenJLabel.setText("Green:");
        this.blueJLabel.setText("Blue:");
        this.okJButton.setText("OK");
        this.okJButton.addActionListener(new ColorAtActionScriptConditionJPanel_jAnon1(this));
        GroupLayout colorAtActionJDialogLayout = new GroupLayout(this.colorAtActionJDialog.getContentPane());
        this.colorAtActionJDialog.getContentPane().setLayout(colorAtActionJDialogLayout);
        colorAtActionJDialogLayout.setHorizontalGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(this.okJButton).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.blueJLabel).addComponent(this.greenJLabel).addComponent(this.redJLabel).addComponent(this.colorRangeJLabel)).addGap(29, 29, 29)).addGroup(GroupLayout.Alignment.TRAILING, colorAtActionJDialogLayout.createSequentialGroup().addComponent(this.locationJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).addComponent(this.xJLabel).addGap(18, 18, 18))).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.minBlueJTextField, GroupLayout.DEFAULT_SIZE, 40, JShort.MAX_VALUE).addComponent(this.minGreenJTextField, GroupLayout.DEFAULT_SIZE, 40, JShort.MAX_VALUE).addComponent(this.minJLabel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).addComponent(this.minRedJTextField, GroupLayout.DEFAULT_SIZE, 40, JShort.MAX_VALUE).addComponent(this.colorAtXJTextField, GroupLayout.DEFAULT_SIZE, 40, JShort.MAX_VALUE)).addGap(16, 16, 16))).addGap(6, 6, 6).addComponent(this.yJLabel).addGap(24, 24, 24).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(this.maxJLabel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).addGroup(GroupLayout.Alignment.LEADING, colorAtActionJDialogLayout.createSequentialGroup().addGap(1, 1, 1).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addComponent(this.maxBlueJTextField, GroupLayout.Alignment.TRAILING).addComponent(this.maxRedJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 43, JShort.MAX_VALUE).addComponent(this.maxGreenJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.PREFERRED_SIZE, 43, GroupLayout.PREFERRED_SIZE))).addComponent(this.colorAtYJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 44, JShort.MAX_VALUE)).addGap(22, 22, 22)).addGroup(GroupLayout.Alignment.TRAILING, colorAtActionJDialogLayout.createSequentialGroup().addComponent(this.titleJLabel).addGap(33, 33, 33)))));
        colorAtActionJDialogLayout.setVerticalGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.titleJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGap(15, 15, 15).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.xJLabel).addComponent(this.locationJLabel).addComponent(this.colorAtXJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.yJLabel)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.minJLabel).addComponent(this.colorRangeJLabel)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.minRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.redJLabel)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.greenJLabel).addComponent(this.minGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.blueJLabel).addComponent(this.minBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 17, JShort.MAX_VALUE).addComponent(this.okJButton)).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGap(14, 14, 14).addComponent(this.colorAtYJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.maxJLabel).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.maxRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.maxGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.maxBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))).addContainerGap()));
        this.setPreferredSize(new Dimension(100, 0));
        this.colorAtActionJButton.setText("Edit");
        this.colorAtActionJButton.addActionListener(new ColorAtActionScriptConditionJPanel_jAnon2(this));
        this.jLabel1.setText("Color At:");
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 15, JShort.MAX_VALUE).addComponent(this.colorAtActionJButton)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.colorAtActionJButton)));
        }
    

        public void okJButtonActionPerformed(ActionEvent evt)
        {
        this.update();
        this.getColorAtActionJDialog().setVisible(false);
        }
    

        public void colorAtActionJButtonActionPerformed(ActionEvent evt)
        {
        this.getColorAtActionJDialog().setVisible(true);
        }
    }

    public class ColorAtActionScriptConditionJPanel_jAnon1 : ActionListener
    {
        public ColorAtActionScriptConditionJPanel jouter;

        public this(ColorAtActionScriptConditionJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.okJButtonActionPerformed(evt);
        }
    }

    public class ColorAtActionScriptConditionJPanel_jAnon2 : ActionListener
    {
        public ColorAtActionScriptConditionJPanel jouter;

        public this(ColorAtActionScriptConditionJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.colorAtActionJButtonActionPerformed(evt);
        }
    }
}

