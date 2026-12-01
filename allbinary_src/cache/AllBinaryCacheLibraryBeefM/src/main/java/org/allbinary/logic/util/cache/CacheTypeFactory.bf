// Generated Code Do Not Modify
namespace AllBinary
{

    public class CacheTypeFactory
    {
        public CacheType NO_CACHE;
        public CacheType CACHE;
        public CacheType SET;
        public CacheType CACHE_VECTOR;
        public static CacheTypeFactory instance;

        static this()
        {
            CacheTypeFactory.instance = new CacheTypeFactory();
        }

        public this()
        {
            this.jfields_CacheTypeFactory();
        }

        public void jfields_CacheTypeFactory()
        {
            this.NO_CACHE = new CacheType(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING);
            this.CACHE = new CacheType(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING);
            this.SET = new CacheType(StringUtil.getInstance().EMPTY_STRING, "Set");
            this.CACHE_VECTOR = new CacheType(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING);
        }
    

        public static CacheTypeFactory getInstance()
        {
        return CacheTypeFactory.instance;
        }
    }
}

