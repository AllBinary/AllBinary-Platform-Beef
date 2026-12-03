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

    public class InputAutomationTypeDefaultComboBoxModelFactory
    {
    

        public this()
        {
        }
    

        public static DefaultComboBoxModel getInstance()
        {
        DefaultComboBoxModel defaultComboBoxModel = new DefaultComboBoxModel();
        Set set = InputRobotFactory.getInstance().get().keySet();
        Object[] nameArray = set.toArray();
        int32 size = ((int32)nameArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            defaultComboBoxModel.addElement(((String)(Object)(nameArray[index])));
        }
        return defaultComboBoxModel;
        }
    }
}

