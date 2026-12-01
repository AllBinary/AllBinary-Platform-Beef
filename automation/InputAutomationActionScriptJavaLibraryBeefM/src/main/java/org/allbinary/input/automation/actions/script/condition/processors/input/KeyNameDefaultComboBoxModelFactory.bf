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

    public class KeyNameDefaultComboBoxModelFactory
    {
    

        public this()
        {
        }
    

        public static DefaultComboBoxModel getInstance()
        {
        DefaultComboBoxModel defaultComboBoxModel = new DefaultComboBoxModel();
        Object[] keyArray = KeySingletonFactory.getArray();
        for (int32 index = 0; index < ((int32)keyArray.Count); index++)
        {
            String keyAsString = KeyEvent.getKeyText(keyArray[index]);
            defaultComboBoxModel.addElement(keyAsString);
        }
        return defaultComboBoxModel;
        }
    }
}

