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

    public class OSGIServiceUtil
    {
        public LogUtil logUtil;
        public static OSGIServiceUtil instance;

        static this()
        {
            OSGIServiceUtil.instance = new OSGIServiceUtil();
        }

        public void jfields_OSGIServiceUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static OSGIServiceUtil getInstance()
        {
        return OSGIServiceUtil.instance;
        }
    

        public this()
        {
            this.jfields_OSGIServiceUtil();
        }
    

        public virtual BasicArrayList getServicesObjectVector(BundleContext bundleContext, ServiceReference[] serviceReferences)
        {
        BasicArrayList vector = new BasicArrayListD();
        if (serviceReferences != null)
        {
            int32 size = ((int32)serviceReferences.Count);
            this.logUtil.putF(JR.cat("Service References: ", JR.str(size)), this, "getServicesObjectVector");
            for (int32 index = 0; index < size; index++)
            {
                ServiceReference serviceReference = serviceReferences[index];
                if (serviceReference != null)
                {
                    OSGIServiceInterface osgiServiceInterface = ((OSGIServiceInterface)(Object)(bundleContext.getService(serviceReference)));
                    if (osgiServiceInterface == null)
                    {
                        { JR.Throw(new JException("No Service For Reference")); return default; }
                    }
                    vector.add(osgiServiceInterface);
                }
            }
        }
        return vector;
        }
    }
}

