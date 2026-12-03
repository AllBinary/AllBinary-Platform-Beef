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

    public class InputAutomationServiceConsumer
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public OSGIServiceUtil osgiServiceUtil;
        public String registryName;
        public BundleContext bundleContext;
        public OSGIServiceVisitorInterface osgiServiceVisitorInterface;

        public void jfields_InputAutomationServiceConsumer()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.osgiServiceUtil = OSGIServiceUtil.getInstance();
        }
    

        public this(String registryName, BundleContext bundleContext, OSGIServiceVisitorInterface osgiServiceVisitorInterface)
        {
            this.jfields_InputAutomationServiceConsumer();
        this.setRegistryName(registryName);
        this.setBundleContext(bundleContext);
        this.setOsgiServiceVisitorInterface(osgiServiceVisitorInterface);
        }
    

        public virtual void process()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
        BasicArrayList vector = this.osgiServiceUtil.getServicesObjectVector(this.getBundleContext(), this.getServiceReferences());
        this.logUtil.putF(JR.cat(JR.cat("Processing ", JR.str(vector.size())), " Services"), this, this.commonStrings.PROCESS);
        int32 size = vector.size();
        OSGIServiceInterface osgiServiceInterface = null;
        for (int32 index = 0; index < size; index++)
        {
            osgiServiceInterface = ((OSGIServiceInterface)(Object)(vector.get(index)));
            if (!(this.getOsgiServiceVisitorInterface().visit(osgiServiceInterface)))
            {
                { JR.Throw(new JException(JR.cat("Unable to process service: ", JR.str(osgiServiceInterface)))); return; }
            }
        }
        }
    

        public ServiceReference[] getServiceReferences()
        {
        return this.getBundleContext().getServiceReferences(this.getRegistryName(), null);
        }
    

        public virtual BundleContext getBundleContext()
        {
        return this.bundleContext;
        }
    

        public virtual void setBundleContext(BundleContext aBundleContext)
        {
        this.bundleContext = aBundleContext;
        }
    

        public virtual String getRegistryName()
        {
        return this.registryName;
        }
    

        public virtual void setRegistryName(String registryName)
        {
        this.registryName = registryName;
        }
    

        public virtual OSGIServiceVisitorInterface getOsgiServiceVisitorInterface()
        {
        return this.osgiServiceVisitorInterface;
        }
    

        public virtual void setOsgiServiceVisitorInterface(OSGIServiceVisitorInterface osgiServiceVisitorInterface)
        {
        this.osgiServiceVisitorInterface = osgiServiceVisitorInterface;
        }
    }
}

