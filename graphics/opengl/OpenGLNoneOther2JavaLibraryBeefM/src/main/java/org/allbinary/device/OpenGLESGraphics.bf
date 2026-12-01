// Generated Code Do Not Modify
namespace AllBinary
{

    public class OpenGLESGraphics : Graphics, OpenGLSurfaceChangedInterface, GraphicsInterface
    {
        public CommonStrings commonStrings;
        public GL10 gl;

        public void jfields_OpenGLESGraphics()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.gl = NullGL10.NULL_GL10;
        }
    

        public this()
        {
            this.jfields_OpenGLESGraphics();
        }
    

        public virtual void updateGL(GL gl)
        {
        }
    

        public virtual void set(GL gl)
        {
        }
    

        public virtual void init()
        {
        }
    

        public virtual void update()
        {
        }
    

        public virtual void setOrthoginalMode()
        {
        }
    

        public virtual void setCameraMode()
        {
        }
    

        public virtual GL10 getGl10()
        {
        return this.gl;
        }
    

        public virtual void setFontDebug(Font font, FontDebugBase fontDebug)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    }
}

