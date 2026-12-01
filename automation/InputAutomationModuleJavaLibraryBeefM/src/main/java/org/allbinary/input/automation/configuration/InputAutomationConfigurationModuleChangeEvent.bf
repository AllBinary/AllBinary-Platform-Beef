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

    public class InputAutomationConfigurationModuleChangeEvent
    {
        public InputAutomationModuleConfiguration inputAutomationModuleConfiguration;
    

        public this(InputAutomationModuleConfiguration inputAutomationModuleConfiguration)
        {
        this.setInputAutomationModuleConfiguration(inputAutomationModuleConfiguration);
        }
    

        public virtual InputAutomationModuleConfiguration getInputAutomationModuleConfiguration()
        {
        return this.inputAutomationModuleConfiguration;
        }
    

        public void setInputAutomationModuleConfiguration(InputAutomationModuleConfiguration inputAutomationModuleConfiguration)
        {
        this.inputAutomationModuleConfiguration = inputAutomationModuleConfiguration;
        }
    }
}

