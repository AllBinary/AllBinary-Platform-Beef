// Generated Code Do Not Modify
namespace AllBinary
{

    public class ActivityFractureControllerUtilFactory
    {

        public this()
        {
        }
    

        public static AndroidKeyFactory getInstance()
        {
        int32 SDK_VERSION = AndroidInfoFactory.getInstance().getVersion();
        if (SDK_VERSION <= 8)
        {
            return AndroidAPI1KeyFactory.getInstance();
        }
        else if (SDK_VERSION <= 11)
        {
            return AndroidAPI9KeyFactory.getInstance();
        }
        else
        {
            return AndroidAPI12KeyFactory.getAPI12Instance();
        }
        }
    }
}

