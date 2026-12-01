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

    public class KeyCharDefaultComboBoxModelFactory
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
            Object nextKey = keyArray[index];
            KeyStroke keyStroke = KeyStroke.getKeyStroke(JR.intValue(nextKey), 0);
            char16 keyChar = KeyStrokeMap.getChar(keyStroke);
            defaultComboBoxModel.addElement(JCharacter.toString(keyChar));
        }
        return defaultComboBoxModel;
        }
    }
}

