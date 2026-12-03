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

    public class InputAutomationModuleBundleActivator : BundleActivator
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public InputAutomationModuleFactoryInterface[] inputAutomationModuleInterface;
        public ServiceFactory serviceFactory;

        public void jfields_InputAutomationModuleBundleActivator()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_InputAutomationModuleBundleActivator();
        this.init();
        }
    

        public virtual void init()
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public InputAutomationConfigurationModuleChangeListener getInputAutomationConfigurationModuleChangeListener(BundleContext context)
        {
        ServiceReference serviceReference = context.getServiceReference("InputAutomationConfigurationModuleChangeListener");
        if (serviceReference != null)
        {
            InputAutomationConfigurationModuleChangeListener inputAutomationConfigurationModuleChangeListener = ((InputAutomationConfigurationModuleChangeListener)(Object)(context.getService(serviceReference)));
            if (inputAutomationConfigurationModuleChangeListener == null)
            {
                { JR.Throw(new JException("No Service For ServiceReference")); return default; }
            }
            return inputAutomationConfigurationModuleChangeListener;
        }
        else
        {
            this.logUtil.putF(JR.cat("No ServiceReference: ", "InputAutomationConfigurationModuleChangeListener"), this, "addModules");
            return null;
        }
        }
    

        public void addModules(BundleContext context)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "addModules");
            InputAutomationConfigurationModuleChangeListener inputAutomationConfigurationModuleChangeListener = this.getInputAutomationConfigurationModuleChangeListener(context);
            if (inputAutomationConfigurationModuleChangeListener != null)
            {
                for (int32 index = 0; index < ((int32)this.getInputAutomationModuleInterface().Count); index++)
                {
                    InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationModuleChangeEvent = InputAutomationConfigurationUtil.getChangeEvent(this.getInputAutomationModuleInterface()[index]);
                    inputAutomationConfigurationModuleChangeListener.onAdd(inputAutomationConfigurationModuleChangeEvent);
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, "addModules");
        }
        }
    

        public virtual void registerAsService(BundleContext bundleContext)
        {
        OSGIActivatorUtil.registerAsService(bundleContext, this.getServiceFactory(), "InputAutomationModuleServiceInterface");
        }
    

        public void removeModules(BundleContext context)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "removeModules");
            InputAutomationConfigurationModuleChangeListener inputAutomationConfigurationModuleChangeListener = this.getInputAutomationConfigurationModuleChangeListener(context);
            if (inputAutomationConfigurationModuleChangeListener != null)
            {
                for (int32 index = 0; index < ((int32)this.getInputAutomationModuleInterface().Count); index++)
                {
                    InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationModuleChangeEvent = InputAutomationConfigurationUtil.getChangeEvent(this.getInputAutomationModuleInterface()[index]);
                    inputAutomationConfigurationModuleChangeListener.onRemove(inputAutomationConfigurationModuleChangeEvent);
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, "removeModules");
        }
        }
    

        public virtual void start(BundleContext context)
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START);
        this.addModules(context);
        this.registerAsService(context);
        }
    

        public virtual void stop(BundleContext context)
        {
        this.logUtil.putF(this.commonStrings.START, this, "stop");
        this.removeModules(context);
        }
    

        public virtual InputAutomationModuleFactoryInterface[] getInputAutomationModuleInterface()
        {
        return this.inputAutomationModuleInterface;
        }
    

        public virtual void setInputAutomationModuleInterface(InputAutomationModuleFactoryInterface[] inputAutomationModuleInterface)
        {
        this.inputAutomationModuleInterface = inputAutomationModuleInterface;
        }
    

        public virtual Object getServiceFactory()
        {
        return this.serviceFactory;
        }
    

        public virtual void setServiceFactory(ServiceFactory serviceObject)
        {
        this.serviceFactory = serviceObject;
        }
    }
}

