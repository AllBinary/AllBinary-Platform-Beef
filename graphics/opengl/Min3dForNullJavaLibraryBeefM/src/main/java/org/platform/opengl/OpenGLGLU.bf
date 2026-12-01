// Generated Code Do Not Modify
namespace AllBinary
{

    public class OpenGLGLU
    {
        public static OpenGLGLU instance;

        static this()
        {
            OpenGLGLU.instance = new OpenGLGLU();
        }

        public this()
        {
        }
    

        public static OpenGLGLU getInstance()
        {
        return OpenGLGLU.instance;
        }
    

        public virtual void gluLookAt(GL10 gl, float eyeX, float eyeY, float eyeZ, float centerX, float centerY, float centerZ, float upX, float upY, float upZ)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual int32 gluProject(GL10 gl, float objX, float objY, float objZ, float[] model, int32 modelOffset, float[] project, int32 projectOffset, int32[] view, int32 viewOffset, float[] win, int32 winOffset)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 gluUnProject(GL10 gl, float winX, float winY, float winZ, float[] model, int32 modelOffset, float[] project, int32 projectOffset, int32[] view, int32 viewOffset, float[] obj, int32 objOffset)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void glFrustumf(GL10 gl, float lt, float rt, float btm, float top, float zNear, float zFar)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    }
}

