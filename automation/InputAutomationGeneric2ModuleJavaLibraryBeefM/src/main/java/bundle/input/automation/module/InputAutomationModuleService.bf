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

    public class InputAutomationModuleService : InputAutomationModuleServiceInterface
    {
        public InputAutomationModuleFactoryInterface[] inputAutomationModuleInterfaceArray;
    

        public this(InputAutomationModuleFactoryInterface[] inputAutomationModuleInterfaceArray)
        {
        this.setInputAutomationModuleInterfaceArray(inputAutomationModuleInterfaceArray);
        }
    

        public virtual InputAutomationModuleFactoryInterface[] getInputAutomationModuleInterfaceArray()
        {
        return this.inputAutomationModuleInterfaceArray;
        }
    

        public virtual void setInputAutomationModuleInterfaceArray(InputAutomationModuleFactoryInterface[] inputAutomationModuleInterfaceArray)
        {
        this.inputAutomationModuleInterfaceArray = inputAutomationModuleInterfaceArray;
        }
    }
}

