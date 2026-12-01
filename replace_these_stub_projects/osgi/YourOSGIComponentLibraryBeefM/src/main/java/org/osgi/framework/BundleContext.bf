// Generated Code Do Not Modify
namespace AllBinary
{

    public interface BundleContext
    {
        Bundle[] getBundles();
        Bundle installBundle(String location);
        ServiceRegistration registerService(String clazz, Object service, Dictionary properties);
        Object getService(ServiceReference reference);
        ServiceReference[] getServiceReferences(String clazz, String filter);
        ServiceReference getServiceReference(String clazz);
    }
}

