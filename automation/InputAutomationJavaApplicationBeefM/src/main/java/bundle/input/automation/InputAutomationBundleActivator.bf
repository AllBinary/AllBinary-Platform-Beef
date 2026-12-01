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

    public class InputAutomationBundleActivator : BundleActivator, InputAutomationBundleActivatorListenerInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public static Thread moduleManagementThread;
        public static BundleContext bundleContext;

        public this()
        {
            this.jfields_InputAutomationBundleActivator();
        }

        public void jfields_InputAutomationBundleActivator()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public static BundleContext getBundleContext()
        {
        return InputAutomationBundleActivator.bundleContext;
        }
    

        public virtual void start(BundleContext bundleContext)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START);
            InputAutomationBundleActivator.bundleContext = bundleContext;
            InputAutomationBundleActivator.moduleManagementThread = new Thread(new InputAutomationNewBundleRunnable(this));
            InputAutomationBundleActivator.moduleManagementThread.start();
            InputAutomationJFrame.create(this);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START, e);
            { JR.Throw(e); return; }
        }
        }
    

        public virtual void registerAsService()
        {
        OSGIActivatorUtil.registerAsService(this.getBundleContext(), InputAutomationServiceFactory.getInstance(), "InputAutomationConfigurationModuleChangeListener");
        OSGIActivatorUtil.registerAsService(this.getBundleContext(), InputAutomationServiceFactory.getInstance(), "InputAutomationRobotChangeListener");
        }
    

        public virtual void useServices()
        {
        new InputAutomationRobotServiceConsumer(this.getBundleContext()).process();
        new InputAutomationModuleServiceConsumer(this.getBundleContext()).process();
        }
    

        public virtual void stop(BundleContext context)
        {
        this.logUtil.putF(this.commonStrings.START, this, "stop");
        if (InputAutomationJFrame.getInstance() != null)
        {
            InputAutomationJFrame.destroy();
        }
        else
        {
            this.logUtil.putF("Nothing to stop", this, "stop");
        }
        }
    }
}

