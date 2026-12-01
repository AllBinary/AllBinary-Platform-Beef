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

    public class BlankModuleConfigurationJPanel : JPanel
    {
        public JLabel jLabel1;
    

        public this()
        {
        this.initComponents();
        }
    

        public void initComponents()
        {
        this.jLabel1 = new JLabel();
        this.jLabel1.setText("No Configuration Available");
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, layout.createSequentialGroup().addContainerGap(231, JShort.MAX_VALUE).addComponent(this.jLabel1).addGap(225, 225, 225)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(this.jLabel1).addContainerGap(362, JShort.MAX_VALUE)));
        }
    }
}

