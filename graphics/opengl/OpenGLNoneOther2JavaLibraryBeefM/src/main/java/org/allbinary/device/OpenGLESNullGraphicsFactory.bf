// Generated Code Do Not Modify
namespace AllBinary
{

    public class OpenGLESNullGraphicsFactory
    {
        public static OpenGLESGraphics instance;

        static this()
        {
            OpenGLESNullGraphicsFactory.instance = new OpenGLESGraphics();
        }

        public this()
        {
        }
    

        public static OpenGLESGraphics getInstance()
        {
        return OpenGLESNullGraphicsFactory.instance;
        }
    }
}

