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

    public class BasicProfileActionScriptProcessor : ProfileActionScriptItem, ProfileActionScriptProcessorInterface
    {
    

        public this(String label, Node node) : base(label, node)
        {
        
        }
    

        public this(String label) : base(label)
        {
        
        }
    

        public override void actionPerformed(ActionEvent actionEvent)
        {
        base.actionPerformed(actionEvent);
        if (actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.DELETE) == 0)
        {
            if ((this.getParent() is ProfileActionScriptConditionInterface))
            {
                ProfileActionScriptConditionInterface profileActionScriptConditionInterface = ((ProfileActionScriptConditionInterface)(Object)(this.getParent()));
                profileActionScriptConditionInterface.removeProcessor(((ProfileActionScriptProcessorInterface)(Object)(this)));
                JTreeInterfaceFactory.getInstance().getJTreeInterface().updateJTree();
            }
        }
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = document.createElement(GenericProfileActionScriptProcessorData.NAME);
        return node;
        }
    }
}

