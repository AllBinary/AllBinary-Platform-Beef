// Generated Code Do Not Modify
namespace AllBinary
{

    public class BouncyCastleProvider : Provider
    {
        public static String info;
        public static String PROVIDER_NAME;

        static this()
        {
            BouncyCastleProvider.info = "BouncyCastle Security Provider v1.41";
            BouncyCastleProvider.PROVIDER_NAME = "BC";
        }
    

        public this() : base(BouncyCastleProvider.PROVIDER_NAME, 1.41, BouncyCastleProvider.info)
        {
        
        }
    

        public void setParameter(String parameterName, Object parameter)
        {
        }
    }
}

