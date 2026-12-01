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

    public class InputAutomationTypeJPanel : JPanel
    {
        public JComboBox inputAutomationTypeJComboBox;
        public JLabel jLabel1;
    

        public this()
        {
        this.initComponents();
        }
    

        public virtual JComboBox getInputAutomationTypeJComboBox()
        {
        return this.inputAutomationTypeJComboBox;
        }
    

        public virtual void setInputAutomationTypeJComboBox(JComboBox inputAutomationTypeJComboBox)
        {
        this.inputAutomationTypeJComboBox = inputAutomationTypeJComboBox;
        }
    

        public void initComponents()
        {
        this.inputAutomationTypeJComboBox = new JComboBox();
        this.jLabel1 = new JLabel();
        this.inputAutomationTypeJComboBox.setModel(new DefaultComboBoxModel(new String[] ("DirectX", "DirectX 8", "Low Level", "Java Robot")));
        this.jLabel1.setText("Input Type:");
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(this.inputAutomationTypeJComboBox, 0, 98, JShort.MAX_VALUE)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.inputAutomationTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)));
        }
    }
}

