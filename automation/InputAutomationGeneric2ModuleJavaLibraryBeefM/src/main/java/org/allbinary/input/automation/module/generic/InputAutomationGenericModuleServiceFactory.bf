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

    public class InputAutomationGenericModuleServiceFactory : InputAutomationModuleServiceFactory
    {
        public LogUtil logUtil;
        public static InputAutomationGenericModuleServiceFactory inputAutomationGenericModuleServiceFactory;

        static this()
        {
            InputAutomationGenericModuleServiceFactory.inputAutomationGenericModuleServiceFactory = new InputAutomationGenericModuleServiceFactory();
        }

        public void jfields_InputAutomationGenericModuleServiceFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_InputAutomationGenericModuleServiceFactory();
        {
            InputAutomationModuleFactoryInterface[] inputAutomationModuleInterfaceArray = new InputAutomationModuleFactoryInterface[1];
            inputAutomationModuleInterfaceArray[0] = new GenericModuleFactory();
            this.setInputAutomationModuleInterfaceArray(inputAutomationModuleInterfaceArray);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        }
    

        public static InputAutomationGenericModuleServiceFactory getInstance()
        {
        return InputAutomationGenericModuleServiceFactory.inputAutomationGenericModuleServiceFactory;
        }
    }
}

