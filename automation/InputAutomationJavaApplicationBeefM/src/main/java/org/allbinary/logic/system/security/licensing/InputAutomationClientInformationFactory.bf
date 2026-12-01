// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class InputAutomationClientInformationFactory
    {
        public static InputAutomationClientInformation instance;

        static this()
        {
            InputAutomationClientInformationFactory.instance = new InputAutomationClientInformation();
        }

        public this()
        {
        }
    

        public static InputAutomationClientInformation getInstance()
        {
        return InputAutomationClientInformationFactory.instance;
        }
    }
}

