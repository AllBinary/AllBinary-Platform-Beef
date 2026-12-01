// Generated Code Do Not Modify
namespace AllBinary
{

    public class XmlRpcClient : XmlRpcHandler
    {
        public URL url;
    

        public this(String url)
        {
        this.url = new URL(url);
        }
    

        public virtual URL getURL()
        {
        return this.url;
        }
    

        public virtual void setBasicAuthentication(String user, String password)
        {
        }
    

        public virtual Object execute(String method, BasicArrayList params_)
        {
        return NullUtil.getInstance().NULL_OBJECT;
        }
    

        public virtual Object executeWithCrypt(String method, BasicArrayList params_, CryptInterface cryptInterface)
        {
        return NullUtil.getInstance().NULL_OBJECT;
        }
    }
}

