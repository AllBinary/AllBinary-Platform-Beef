// Generated Code Do Not Modify
namespace AllBinary
{

    public class ScreenInfo
    {
        public int32 SMALL_WIDTH;
        public int32 SMALL_HEIGHT;
        public int32 MEDIUM_WIDTH;
        public int32 MEDIUM_HEIGHT;
        public static ScreenInfo instance;

        static this()
        {
            ScreenInfo.instance = new ScreenInfo();
        }

        public this()
        {
            this.jfields_ScreenInfo();
        }

        public void jfields_ScreenInfo()
        {
            this.SMALL_WIDTH = 320;
            this.SMALL_HEIGHT = 240;
            this.MEDIUM_WIDTH = 800;
            this.MEDIUM_HEIGHT = 600;
        }
    

        public static ScreenInfo getInstance()
        {
        return ScreenInfo.instance;
        }
    }
}

