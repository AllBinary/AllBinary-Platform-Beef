// Generated Code Do Not Modify
namespace AllBinary
{

    public class OpenGLLogUtil
    {
        public String MAX_TEXTURE;
        public String LOG_ERROR;
        public String IMAGE;
        public static OpenGLLogUtil instance;

        static this()
        {
            OpenGLLogUtil.instance = new OpenGLLogUtil();
        }

        public this()
        {
            this.jfields_OpenGLLogUtil();
        }

        public void jfields_OpenGLLogUtil()
        {
            this.MAX_TEXTURE = " Max Texture Size: ";
            this.LOG_ERROR = "logError";
            this.IMAGE = " Image: ";
        }
    

        public static OpenGLLogUtil getInstance()
        {
        return OpenGLLogUtil.instance;
        }
    

        public virtual void logError(GL10 gl)
        {
        int32 error = gl.glGetError();
        if (error != GL10.JStatic.GL_NO_ERROR)
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(OpenGLStrings.getInstance().GL_ERROR_LABEL);
            stringBuffer.appendint(error);
            if (error == 1281)
            {
                stringBuffer.append_(this.MAX_TEXTURE);
                int32[] maxTextureSize = new int32[1];
                gl.glGetIntegerv(GL10.JStatic.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0);
                stringBuffer.appendint(maxTextureSize[0]);
            }
            if (error == 1280)
            {
                PreLogUtil.put(JR.toString(stringBuffer), this, OpenGLStrings.getInstance().SET);
            }
            else
            {
                ForcedLogUtil.log(JR.toString(stringBuffer), this);
            }
        }
        }
    

        public virtual void logError(GL10 gl, Image image)
        {
        int32 error = gl.glGetError();
        if (error != GL10.JStatic.GL_NO_ERROR)
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(OpenGLStrings.getInstance().GL_ERROR_LABEL);
            stringBuffer.appendint(error);
            if (error == 1281)
            {
                stringBuffer.append_(this.MAX_TEXTURE);
                int32[] maxTextureSize = new int32[1];
                gl.glGetIntegerv(GL10.JStatic.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0);
                stringBuffer.appendint(maxTextureSize[0]);
            }
            stringBuffer.append_(this.IMAGE);
            stringBuffer.append_(JR.toString(image));
            PreLogUtil.put(JR.toString(stringBuffer), this, this.LOG_ERROR);
        }
        }
    }
}

