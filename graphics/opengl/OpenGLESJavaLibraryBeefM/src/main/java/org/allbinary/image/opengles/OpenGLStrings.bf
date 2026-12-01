// Generated Code Do Not Modify
namespace AllBinary
{

    public class OpenGLStrings
    {
        public String GL_ERROR_LABEL;
        public String SET;
        public static OpenGLStrings instance;

        static this()
        {
            OpenGLStrings.instance = new OpenGLStrings();
        }

        public this()
        {
            this.jfields_OpenGLStrings();
        }

        public void jfields_OpenGLStrings()
        {
            this.GL_ERROR_LABEL = "GLError: ";
            this.SET = "set(GL10)";
        }
    

        public static OpenGLStrings getInstance()
        {
        return OpenGLStrings.instance;
        }
    }
}

