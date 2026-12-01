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

    public class OSGIActivatorUtil
    {
    

        public this()
        {
        }
    

        public static void registerAsService(BundleContext bundleContext, Object anyType, String serviceName)
        {
        OSGIActivatorUtil.registerAsService(bundleContext, anyType, serviceName, StdUtil.getInstance().createHashtable());
        }
    

        public static void registerAsService(BundleContext bundleContext, Object anyType, String serviceName, ABHashtable properties)
        {
        ServiceRegistration serviceRegistration = bundleContext.registerService(serviceName, anyType, properties);
        ServiceReference serviceReference = serviceRegistration.getReference();
        serviceReference = bundleContext.getServiceReference(serviceName);
        if (JR.same(serviceReference, NullServiceReferenceFactory.getInstance().NULL_SERVICE_REFERENCE))
        {
            { JR.Throw(new JException("No Such Service Reference")); return; }
        }
        }
    }
}

