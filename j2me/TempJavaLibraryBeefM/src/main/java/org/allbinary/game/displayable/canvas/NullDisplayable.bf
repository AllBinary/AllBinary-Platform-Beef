// Generated Code Do Not Modify
namespace AllBinary
{

    public class NullDisplayable : Canvas
    {
        public static NullDisplayable SINGLETON;

        static this()
        {
            NullDisplayable.SINGLETON = new NullDisplayable();
        }
    

        public static NullDisplayable getInstance()
        {
        return NullDisplayable.SINGLETON;
        }
    

        public this()
        {
        }
    

        public override void paint(Graphics graphics)
        {
        }
    }
}

