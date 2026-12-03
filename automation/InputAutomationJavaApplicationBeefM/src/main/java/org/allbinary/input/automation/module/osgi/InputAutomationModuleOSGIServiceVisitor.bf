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

    public class InputAutomationModuleOSGIServiceVisitor : OSGIServiceVisitorInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;

        public void jfields_InputAutomationModuleOSGIServiceVisitor()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_InputAutomationModuleOSGIServiceVisitor();
        }
    

        public virtual Object visit(Object anyType)
        {
        return this.visit(((OSGIServiceInterface)(Object)(anyType)));
        }
    

        public virtual Object visit(OSGIServiceInterface osgiServiceInterface)
        {
        {
            InputAutomationModuleService inputAutomationModuleService = ((InputAutomationModuleService)(Object)(osgiServiceInterface));
            InputAutomationModuleFactoryInterface[] inputAutomationModuleInterfaceArray = inputAutomationModuleService.getInputAutomationModuleInterfaceArray();
            for (int32 index = 0; index < ((int32)inputAutomationModuleInterfaceArray.Count); index++)
            {
                InputAutomationJFrame.getInstance().onAdd(InputAutomationConfigurationUtil.getChangeEvent(inputAutomationModuleInterfaceArray[index]));
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "visit", e);
            return false;
        }
        }
    }
}

