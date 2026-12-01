// Generated Code Do Not Modify
namespace AllBinary
{

    public class NullOpenGLProcessorFactory
    {
        public static OpenGLProcessor instance;

        static this()
        {
            NullOpenGLProcessorFactory.instance = new OpenGLProcessor();
        }

        public this()
        {
        }
    

        public static OpenGLProcessor getInstance()
        {
        return NullOpenGLProcessorFactory.instance;
        }
    }
}

