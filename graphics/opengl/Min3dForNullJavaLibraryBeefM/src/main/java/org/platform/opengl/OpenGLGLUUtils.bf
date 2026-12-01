// Generated Code Do Not Modify
namespace AllBinary
{

    public class OpenGLGLUUtils
    {
        public static OpenGLGLUUtils instance;

        static this()
        {
            OpenGLGLUUtils.instance = new OpenGLGLUUtils();
        }

        public this()
        {
        }
    

        public static OpenGLGLUUtils getInstance()
        {
        return OpenGLGLUUtils.instance;
        }
    

        public virtual ByteBuffer makeByteBuffer(OpenGLBitmap bmp, bool flip)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void texImage2D(GL10 gl, String glVersion, int32 target, int32 level, bool generateMipMap, OpenGLESImage openGLESImage, int32 border, bool flip)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void texImage2D(GL10 gl, String glVersion, int32 target, int32 level, bool generateMipMap, OpenGLBitmap bitmap, int32 border, bool flip)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    }
}

