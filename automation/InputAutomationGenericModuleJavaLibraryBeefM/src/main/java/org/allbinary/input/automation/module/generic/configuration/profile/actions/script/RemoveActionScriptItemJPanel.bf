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

    public class RemoveActionScriptItemJPanel : Panel
    {
        public LogUtil logUtil;
        public GenericProfileActionJPanel genericProfileActionJPanel;
        public ProfileActionScriptConditionInterface profileActionScriptConditionInterface;
        public JButton removeJButton;

        public void jfields_RemoveActionScriptItemJPanel()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(GenericProfileActionJPanel genericProfileActionJPanel, ProfileActionScriptConditionInterface profileActionScriptConditionInterface)
        {
            this.jfields_RemoveActionScriptItemJPanel();
        this.initComponents();
        this.genericProfileActionJPanel = genericProfileActionJPanel;
        this.profileActionScriptConditionInterface = profileActionScriptConditionInterface;
        }
    

        public void initComponents()
        {
        this.removeJButton = new JButton();
        this.setLayout(new GridLayout());
        this.removeJButton.setText("Remove");
        this.removeJButton.addActionListener(new RemoveActionScriptItemJPanel_jAnon1(this));
        this.add(this.removeJButton);
        }
    

        public void removeJButtonActionPerformed(ActionEvent evt)
        {
        GenericProfileAction genericProfileAction = this.genericProfileActionJPanel.getGenericProfileAction();
        if (genericProfileAction == null)
        {
            this.logUtil.putF("GenericProfileAction was null", this, "removeJButtonActionPerformed");
            return;
        }
        genericProfileAction.getGenericProfileActionScript().removeCondition(this.profileActionScriptConditionInterface);
        this.genericProfileActionJPanel.updateProfileActionUI();
        }
    }

    public class RemoveActionScriptItemJPanel_jAnon1 : ActionListener
    {
        public RemoveActionScriptItemJPanel jouter;

        public this(RemoveActionScriptItemJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.removeJButtonActionPerformed(evt);
        }
    }
}

