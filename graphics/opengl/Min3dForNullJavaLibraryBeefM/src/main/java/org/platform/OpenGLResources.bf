// Generated Code Do Not Modify
namespace AllBinary
{

    public class OpenGLResources
    {
        public static OpenGLResources instance;

        static this()
        {
            OpenGLResources.instance = new OpenGLResources();
        }

        public this()
        {
        }
    

        public static OpenGLResources getInstance()
        {
        return OpenGLResources.instance;
        }
    

        public virtual void init()
        {
        }
    

        public virtual bool isExcluded(String name)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getIdentifier(String name, String defType, String defPackage)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual InputStream openRawResource(int32 id)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual InputStream openRawResourceFromName(String resourceName)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual InputStream getResourceAsStream(String resourceName)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual String getPackageName()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

