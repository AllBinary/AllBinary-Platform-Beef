// Generated Code Do Not Modify
namespace AllBinary
{

    public class PoolTypeFactory
    {
        public PoolType VECTOR_POOL;
        public static PoolTypeFactory instance;

        static this()
        {
            PoolTypeFactory.instance = new PoolTypeFactory();
        }

        public this()
        {
            this.jfields_PoolTypeFactory();
        }

        public void jfields_PoolTypeFactory()
        {
            this.VECTOR_POOL = new PoolType(CacheTypeFactory.getInstance().NO_CACHE);
        }
    

        public static PoolTypeFactory getInstance()
        {
        return PoolTypeFactory.instance;
        }
    }
}

