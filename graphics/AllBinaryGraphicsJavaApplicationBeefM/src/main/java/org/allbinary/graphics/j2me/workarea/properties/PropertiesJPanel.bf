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

    public class PropertiesJPanel : JPanel
    {
        public JButton rotateJButton;
        public JButton copyVerticalJButton;
        public JButton leftJButton;
        public JPanel rotateJPanel;
        public JTextField angleJTextField;
        public JPanel workAreaPropertiesJPanel;
        public JPanel modifierJPanel;
        public JButton upJButton;
        public JPanel jPanel8;
        public JButton downJButton;
        public JPanel jPanel7;
        public JButton rightJButton;
        public JButton copyHorizontalJButton;
    

        public this()
        {
        this.initComponents();
        }
    

        public virtual void set(JPanel panel)
        {
        this.workAreaPropertiesJPanel.add(panel);
        this.repaint();
        }
    

        public void initComponents()
        {
        this.workAreaPropertiesJPanel = new JPanel();
        this.modifierJPanel = new JPanel();
        this.copyVerticalJButton = new JButton();
        this.copyHorizontalJButton = new JButton();
        this.rotateJPanel = new JPanel();
        this.rotateJButton = new JButton();
        this.angleJTextField = new JTextField();
        this.jPanel7 = new JPanel();
        this.upJButton = new JButton();
        this.downJButton = new JButton();
        this.jPanel8 = new JPanel();
        this.leftJButton = new JButton();
        this.rightJButton = new JButton();
        this.setLayout(new GridLayout(2, 1));
        this.workAreaPropertiesJPanel.setLayout(new GridLayout());
        this.add(this.workAreaPropertiesJPanel);
        this.modifierJPanel.setLayout(new GridLayout(6, 0));
        this.copyVerticalJButton.setFont(new Font("Dialog", 0, 10));
        this.copyVerticalJButton.setText("Copy Vertical");
        this.modifierJPanel.add(this.copyVerticalJButton);
        this.copyHorizontalJButton.setFont(new Font("Dialog", 0, 10));
        this.copyHorizontalJButton.setText("Copy Horizontal");
        this.modifierJPanel.add(this.copyHorizontalJButton);
        this.rotateJPanel.setLayout(new GridLayout(1, 2));
        this.rotateJButton.setFont(new Font("Dialog", 0, 10));
        this.rotateJButton.setText("Rotate");
        this.rotateJPanel.add(this.rotateJButton);
        this.angleJTextField.setText("Angle");
        this.rotateJPanel.add(this.angleJTextField);
        this.modifierJPanel.add(this.rotateJPanel);
        this.jPanel7.setLayout(new GridLayout(1, 2));
        this.upJButton.setFont(new Font("Dialog", 0, 10));
        this.upJButton.setText("Up");
        this.jPanel7.add(this.upJButton);
        this.downJButton.setFont(new Font("Dialog", 0, 10));
        this.downJButton.setText("Down");
        this.jPanel7.add(this.downJButton);
        this.modifierJPanel.add(this.jPanel7);
        this.jPanel8.setLayout(new GridLayout(1, 2));
        this.leftJButton.setFont(new Font("Dialog", 0, 10));
        this.leftJButton.setText("Left");
        this.jPanel8.add(this.leftJButton);
        this.rightJButton.setFont(new Font("Dialog", 0, 10));
        this.rightJButton.setText("Right");
        this.jPanel8.add(this.rightJButton);
        this.modifierJPanel.add(this.jPanel8);
        this.add(this.modifierJPanel);
        }
    }
}

