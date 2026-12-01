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

    public class ProfileActionScriptItem : DefaultMutableTreeNode, ProfileActionScriptItemInterface, ActionListener
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public JPopupMenu jPopupMenu;
        public const String EDIT = "Edit";
        public const String DELETE = "Delete";
        public const String NEW_CONDITION = "New Condition";
        public const String NEW_INPUT = "New Input";
        public const String NEW_OUTPUT = "New Output";
        public const String NEW_COLOR_AT = "Color At";
        public const String NEW_TIME_INTERVAL = "Time Interval";
        public const String NEW_ALWAYS = "Always On/Off";
        public const String NEW_KEY_INPUT = "Key";
        public const String NEW_MOUSE_INPUT = "Mouse";
        public const String NEW_JOYSTICK_INPUT = "Joystick";
        public const String NEW_IMAGE_OUTPUT = "Image";

        public void jfields_ProfileActionScriptItem()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(String label, Node node) : base(label)
        {
            this.jfields_ProfileActionScriptItem();
        
        this.init();
        this.logUtil.putF(JR.cat("Label: ", JR.str(label)), this, this.commonStrings.CONSTRUCTOR);
        }
    

        public this(String label) : base(label)
        {
            this.jfields_ProfileActionScriptItem();
        
        this.init();
        this.logUtil.putF(JR.cat("Label: ", JR.str(label)), this, this.commonStrings.CONSTRUCTOR);
        }
    

        public void init()
        {
        this.setJPopupMenu(new JPopupMenu());
        JMenuItem jMenuItemEdit = new JMenuItem(ProfileActionScriptItem.EDIT);
        JMenuItem jMenuItemDelete = new JMenuItem(ProfileActionScriptItem.DELETE);
        jMenuItemEdit.addActionListener(this);
        jMenuItemDelete.addActionListener(this);
        this.getJPopupMenu().add(jMenuItemEdit);
        this.getJPopupMenu().add(jMenuItemDelete);
        }
    

        public virtual void process(Object frame)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual JPopupMenu getJPopupMenu()
        {
        return this.jPopupMenu;
        }
    

        public virtual void showDialog()
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void actionPerformed(ActionEvent actionEvent)
        {
        if (actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.EDIT) == 0)
        {
            this.showDialog();
        }
        }
    

        public virtual void setJPopupMenu(JPopupMenu jPopupMenu)
        {
        this.jPopupMenu = jPopupMenu;
        }
    }
}

