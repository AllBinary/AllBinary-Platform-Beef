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

    public class AllBinaryPreloaderActivator : BundleActivator
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public static BundleContext context;
        public const String CRYPT_REGISTRY_NAME = "bundle.abcs.logic.system.loader.CryptService";

        public void jfields_AllBinaryPreloaderActivator()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_AllBinaryPreloaderActivator();
        }
    

        public static BundleContext getBundleContext()
        {
        return AllBinaryPreloaderActivator.context;
        }
    

        public virtual void start(BundleContext context)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "start");
            AllBinaryPreloaderActivator.context = context;
            this.registerAsService();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "start", e);
            { JR.Throw(e); return; }
        }
        }
    

        public virtual void registerAsService()
        {
        ABHashtable properties = StdUtil.getInstance().createHashtable();
        ServiceRegistration serviceRegistration = AllBinaryPreloaderActivator.context.registerService(AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME, new CryptServiceFactory(), properties);
        ServiceReference serviceReference = serviceRegistration.getReference();
        serviceReference = AllBinaryPreloaderActivator.context.getServiceReference(AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME);
        if (serviceReference == null)
        {
            { JR.Throw(new JException("No Such Service Reference")); return; }
        }
        }
    

        public virtual void stop(BundleContext context)
        {
        this.logUtil.putF(this.commonStrings.START, this, "stop");
        }
    }
}

