// Generated Code Do Not Modify
namespace AllBinary
{

    public class NullCanvas : Canvas
    {
        public static NullCanvas NULL_CANVAS;

        static this()
        {
            NullCanvas.NULL_CANVAS = new NullCanvas();
        }
    

        public this()
        {
        }
    

        public override void setFullScreenMode(bool mode)
        {
        }
    

        public override void sizeChanged(int32 w, int32 h)
        {
        }
    

        public virtual Stack getCommandStack()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool isCommand(Command command)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public override void addCommand(Command command)
        {
        }
    

        public override void removeCommand(Command command)
        {
        }
    

        public virtual void removeAllCommands()
        {
        }
    

        public override void setCommandListener(CommandListener l)
        {
        }
    

        public virtual CommandListener getCustomCommandListener()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool isPaused()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void removePauseCommand()
        {
        }
    

        public virtual void pause()
        {
        }
    

        public virtual void unPause()
        {
        }
    

        public virtual void process()
        {
        }
    

        public override void paint(Graphics graphics)
        {
        }
    

        public virtual void destroy()
        {
        }
    

        public virtual void setPaused(bool isPaused)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public override void pointerDragged(int32 x, int32 y)
        {
        }
    

        public override void pointerPressed(int32 x, int32 y)
        {
        }
    

        public override void pointerReleased(int32 x, int32 y)
        {
        }
    }
}

