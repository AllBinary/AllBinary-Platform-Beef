// Generated Code Do Not Modify
namespace AllBinary
{

    public class OpenGLTextureFactory : PlatformTextureBaseFactory
    {
        public OpenGLGLUUtils gluUtils;
        public static OpenGLTextureFactory instance;

        static this()
        {
            OpenGLTextureFactory.instance = new OpenGLTextureFactory();
        }

        public void jfields_OpenGLTextureFactory()
        {
            this.gluUtils = OpenGLGLUUtils.getInstance();
        }
    

        public static OpenGLTextureFactory getInstance()
        {
        return OpenGLTextureFactory.instance;
        }
    

        public this()
        {
            this.jfields_OpenGLTextureFactory();
        }
    

        public override void load(GL10 gl, int32 target, int32 level, Image image, int32 border, bool flip)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    }
}

