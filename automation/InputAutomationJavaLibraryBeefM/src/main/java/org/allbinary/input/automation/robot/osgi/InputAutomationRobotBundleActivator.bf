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

    public class InputAutomationRobotBundleActivator : BundleActivator
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public InputRobotInterface[] inputRobotInterface;
        public ServiceFactory serviceFactory;

        public void jfields_InputAutomationRobotBundleActivator()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_InputAutomationRobotBundleActivator();
        this.init();
        }
    

        public virtual void init()
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void registerAsService(BundleContext bundleContext)
        {
        OSGIActivatorUtil.registerAsService(bundleContext, this.getServiceFactory(), "InputAutomationRobotServiceInterface");
        }
    

        public InputAutomationRobotChangeListener getInputAutomationRobotChangeListener(BundleContext context)
        {
        ServiceReference serviceReference = context.getServiceReference("InputAutomationRobotChangeListener");
        if (serviceReference != null)
        {
            InputAutomationRobotChangeListener inputAutomationRobotChangeListener = ((InputAutomationRobotChangeListener)(Object)(context.getService(serviceReference)));
            if (inputAutomationRobotChangeListener == null)
            {
                { JR.Throw(new JException("No Service For ServiceReference")); return default; }
            }
            return inputAutomationRobotChangeListener;
        }
        else
        {
            this.logUtil.putF(JR.cat("No ServiceReference: ", "InputAutomationRobotChangeListener"), this, "getInputAutomationRobotChangeListener");
            return null;
        }
        }
    

        public void addRobots(BundleContext context)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "addRobots");
            InputAutomationRobotChangeListener inputAutomationRobotChangeListener = this.getInputAutomationRobotChangeListener(context);
            if (inputAutomationRobotChangeListener != null)
            {
                for (int32 index = 0; index < ((int32)this.getInputRobotInterface().Count); index++)
                {
                    InputAutomationRobotChangeEvent inputAutomationRobotChangeEvent = InputAutomationRobotUtil.getChangeEvent(this.getInputRobotInterface()[index]);
                    inputAutomationRobotChangeListener.onAdd(inputAutomationRobotChangeEvent);
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, "addModules");
        }
        }
    

        public void removeRobots(BundleContext context)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "removeRobots");
            InputAutomationRobotChangeListener inputAutomationRobotChangeListener = this.getInputAutomationRobotChangeListener(context);
            if (inputAutomationRobotChangeListener != null)
            {
                for (int32 index = 0; index < ((int32)this.getInputRobotInterface().Count); index++)
                {
                    InputAutomationRobotChangeEvent inputAutomationRobotChangeEvent = InputAutomationRobotUtil.getChangeEvent(this.getInputRobotInterface()[index]);
                    inputAutomationRobotChangeListener.onRemove(inputAutomationRobotChangeEvent);
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, "removeRobots");
        }
        }
    

        public virtual void start(BundleContext context)
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START);
        this.addRobots(context);
        this.registerAsService(context);
        }
    

        public virtual void stop(BundleContext context)
        {
        this.logUtil.putF("Stop", this, this.commonStrings.START);
        this.removeRobots(context);
        }
    

        public virtual Object getServiceFactory()
        {
        return this.serviceFactory;
        }
    

        public virtual void setServiceFactory(ServiceFactory serviceObject)
        {
        this.serviceFactory = serviceObject;
        }
    

        public virtual InputRobotInterface[] getInputRobotInterface()
        {
        return this.inputRobotInterface;
        }
    

        public virtual void setInputRobotInterface(InputRobotInterface[] inputRobotInterface)
        {
        this.inputRobotInterface = inputRobotInterface;
        }
    }
}

