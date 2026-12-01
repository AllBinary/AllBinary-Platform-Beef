// Generated Code Do Not Modify
namespace AllBinary
{

    public class OpenGLBitmapFactory : PlatformBitmapBaseFactory
    {
        public OpenGLBitmapConfig ARGB_8888;
        public static OpenGLBitmapFactory instance;

        static this()
        {
            OpenGLBitmapFactory.instance = new OpenGLBitmapFactory();
        }

        public this()
        {
            this.jfields_OpenGLBitmapFactory();
        }

        public void jfields_OpenGLBitmapFactory()
        {
            this.ARGB_8888 = new OpenGLBitmapConfig(NullUtil.getInstance().NULL_OBJECT);
        }
    

        public static OpenGLBitmapFactory getInstance()
        {
        return OpenGLBitmapFactory.instance;
        }
    

        public virtual OpenGLBitmap createBitmap(int32 width, int32 height, OpenGLBitmapConfig config)
        {
        return new OpenGLBitmap(NullUtil.getInstance().NULL_OBJECT);
        }
    

        public virtual OpenGLBitmap decodeStream(InputStream inputStream)
        {
        return new OpenGLBitmap(NullUtil.getInstance().NULL_OBJECT);
        }
    

        public override PlatformBitmapBase createBitmap(Image image)
        {
        return new OpenGLBitmap(NullUtil.getInstance().NULL_OBJECT);
        }
    }
}

