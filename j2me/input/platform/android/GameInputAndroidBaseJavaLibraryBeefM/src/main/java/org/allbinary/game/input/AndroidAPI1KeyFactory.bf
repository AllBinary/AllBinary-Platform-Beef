// Generated Code Do Not Modify
namespace AllBinary
{

    public class AndroidAPI1KeyFactory : AndroidKeyFactory
    {
        public static Object instance;

        static this()
        {
            AndroidAPI1KeyFactory.instance = NullUtil.getInstance().NULL_OBJECT;
        }
    

        public static AndroidAPI1KeyFactory getInstance()
        {
        if (JR.same(AndroidAPI1KeyFactory.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            AndroidAPI1KeyFactory.instance = new AndroidAPI1KeyFactory();
        }
        return ((AndroidAPI1KeyFactory)(Object)(AndroidAPI1KeyFactory.instance));
        }
    

        public this()
        {
        }
    }
}

