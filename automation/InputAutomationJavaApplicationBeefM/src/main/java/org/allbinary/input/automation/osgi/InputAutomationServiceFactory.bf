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

    public class InputAutomationServiceFactory : ServiceFactory
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public static InputAutomationServiceFactory inputAutomationServiceFactory;

        static this()
        {
            InputAutomationServiceFactory.inputAutomationServiceFactory = new InputAutomationServiceFactory();
        }

        public void jfields_InputAutomationServiceFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_InputAutomationServiceFactory();
        }
    

        public static InputAutomationServiceFactory getInstance()
        {
        return InputAutomationServiceFactory.inputAutomationServiceFactory;
        }
    

        public virtual Object getService(Bundle bundle, ServiceRegistration registration)
        {
        this.logUtil.putF(this.commonStrings.START, this, "getService");
        return InputAutomationJFrame.getInstance();
        }
    

        public virtual void ungetService(Bundle bundle, ServiceRegistration registration, Object service)
        {
        }
    }
}

